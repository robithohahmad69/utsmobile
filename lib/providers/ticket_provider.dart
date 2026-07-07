import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart';
import '../models/ticket_model.dart';
import '../models/user_model.dart';
import '../core/supabase_config.dart';

class TicketProvider extends ChangeNotifier {
  List<TicketModel> _tickets = [];
  List<TicketModel> _filteredTickets = [];
  TicketModel? _selectedTicket;
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String _selectedStatus = 'All';
  String _selectedPriority = 'All';
  String _selectedCategory = 'All';

  // Realtime subscription
  RealtimeChannel? _ticketsChannel;

  // Current user info for role-based filtering
  UserModel? _currentUser;
  String? _currentUserId;
  String _currentUserRole = 'user'; // Default to user

  List<TicketModel> get tickets => _filteredTickets;
  List<TicketModel> get allTickets => _tickets;
  TicketModel? get selectedTicket => _selectedTicket;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UserModel? get currentUser => _currentUser;
  String? get currentUserId => _currentUserId;
  String get currentUserRole => _currentUserRole;

  // Role checks
  bool get isHelpdesk => _currentUserRole.toLowerCase() == 'helpdesk';
  bool get isAdmin => _currentUserRole.toLowerCase() == 'admin';
  bool get isUser => _currentUserRole.toLowerCase() == 'user';
  bool get canViewAllTickets => isHelpdesk || isAdmin;

  // Statistics
  int get totalTickets => _tickets.length;
  int get openTickets => _tickets.where((t) => t.isOpen).length;
  int get assignedTickets => _tickets.where((t) => t.isAssigned).length;
  int get onProgressTickets => _tickets.where((t) => t.isOnProgress).length;
  int get closedTickets => _tickets.where((t) => t.isClosed).length;

  TicketProvider() {
    _loadTickets();
    _subscribeToTickets();
  }

  @override
  void dispose() {
    _ticketsChannel?.unsubscribe();
    super.dispose();
  }

  // Load tickets dari Supabase dengan role-based filtering
  Future<void> _loadTickets() async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = SupabaseConfig.client.auth.currentUser;
      if (user == null) {
        _tickets = [];
        _applyFilters();
        return;
      }

      _currentUserId = user.id;

      // Fetch user role from users table
      try {
        final userData = await SupabaseConfig.client
            .from('users')
            .select('role, full_name, email, phone, department, position, avatar, is_active, created_at')
            .eq('id', user.id)
            .single();

        _currentUser = UserModel.fromJson(userData);
        _currentUserRole = userData['role'] ?? 'user';
      } catch (e) {
        // If fetch fails, default to user role
        _currentUserRole = 'user';
      }

      // Build query based on role
      var query = SupabaseConfig.client
          .from('tickets')
          .select('''
            *,
            comments:ticket_comments(*)
          ''');

      // Apply role-based filter in query for better performance
      if (isAdmin) {
        // Admin sees ALL tickets - no filter
      } else if (isHelpdesk) {
        // Helpdesk sees tickets assigned to them
        query = query.eq('assigned_to', user.id);
      } else {
        // Users see their own created tickets OR tickets assigned to them
        query = query.or('created_by.eq.$_currentUserId,assigned_to.eq.$_currentUserId');
      }

      final response = await query.order('updated_at', ascending: false) as List;

      _tickets = response
          .map((json) => TicketModel.fromJson(json))
          .toList();
      _applyFilters();
    } catch (e) {
      _errorMessage = 'Failed to load tickets: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Subscribe ke realtime changes
  void _subscribeToTickets() {
    _ticketsChannel = SupabaseConfig.client
        .channel('public:tickets')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'tickets',
          callback: (payload) {
            _loadTickets(); // Refresh saat ada perubahan
          },
        )
        .subscribe();
  }

  // Apply filters
  void _applyFilters() {
    _filteredTickets = _tickets.where((ticket) {
      bool matchesSearch = true;
      if (_searchQuery.isNotEmpty) {
        matchesSearch = ticket.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            ticket.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            ticket.id.toLowerCase().contains(_searchQuery.toLowerCase());
      }

      bool matchesStatus = true;
      if (_selectedStatus != 'All') {
        matchesStatus = ticket.status.toLowerCase() == _selectedStatus.toLowerCase();
      }

      bool matchesPriority = true;
      if (_selectedPriority != 'All') {
        matchesPriority = ticket.priority.toLowerCase() == _selectedPriority.toLowerCase();
      }

      bool matchesCategory = true;
      if (_selectedCategory != 'All') {
        matchesCategory = ticket.category.toLowerCase() == _selectedCategory.toLowerCase();
      }

      return matchesSearch && matchesStatus && matchesPriority && matchesCategory;
    }).toList();

    _filteredTickets.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  // Search
  void searchTickets(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  // Filters
  void filterByStatus(String status) {
    _selectedStatus = status;
    _applyFilters();
    notifyListeners();
  }

  void filterByPriority(String priority) {
    _selectedPriority = priority;
    _applyFilters();
    notifyListeners();
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedStatus = 'All';
    _selectedPriority = 'All';
    _selectedCategory = 'All';
    _applyFilters();
    notifyListeners();
  }

  // Select ticket
  void selectTicket(String ticketId) {
    _selectedTicket = _tickets.firstWhere((t) => t.id == ticketId);
    notifyListeners();
  }

  void clearSelectedTicket() {
    _selectedTicket = null;
    notifyListeners();
  }

  // Create ticket
  Future<bool> createTicket({
    required String title,
    required String description,
    required String category,
    required String priority,
    String? attachment,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = SupabaseConfig.client.auth.currentUser;
      if (user == null) {
        _errorMessage = 'User not authenticated';
        return false;
      }

      // Get current user name from users table
      final userData = await SupabaseConfig.client
          .from('users')
          .select('full_name')
          .eq('id', user.id)
          .single();

      final userName = userData['full_name'] ?? 'Unknown';

      final response = await SupabaseConfig.client.from('tickets').insert({
        'title': title,
        'description': description,
        'category': category,
        'priority': priority,
        'status': 'Open',
        'created_by': user.id,
        'created_by_name': userName,
      }).select() as List;

      if (response.isNotEmpty) {
        await _loadTickets();
        return true;
      }

      _errorMessage = 'Gagal membuat tiket';
      return false;
    } catch (e) {
      _errorMessage = 'Gagal membuat tiket: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update ticket status
  Future<bool> updateTicketStatus(String ticketId, String newStatus) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updateData = <String, dynamic>{
        'status': newStatus,
        'updated_at': DateTime.now().toIso8601String(),
      };

      if (newStatus.toLowerCase() == 'closed') {
        updateData['closed_at'] = DateTime.now().toIso8601String();
      } else if (newStatus.toLowerCase() == 'on progress') {
        updateData['on_progress_at'] = DateTime.now().toIso8601String();
      } else if (newStatus.toLowerCase() == 'assigned') {
        updateData['assigned_at'] = DateTime.now().toIso8601String();
      }

      await SupabaseConfig.client
          .from('tickets')
          .update(updateData)
          .eq('id', ticketId);

      await _loadTickets();

      if (_selectedTicket?.id == ticketId) {
        selectTicket(ticketId);
      }

      return true;
    } catch (e) {
      _errorMessage = 'Gagal mengupdate status: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add comment
  Future<bool> addComment(String ticketId, String comment, {bool isInternal = false}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = SupabaseConfig.client.auth.currentUser;
      if (user == null) {
        _errorMessage = 'User not authenticated';
        return false;
      }

      // Get user name
      final userData = await SupabaseConfig.client
          .from('users')
          .select('full_name, avatar')
          .eq('id', user.id)
          .single();

      final userName = userData['full_name'] ?? 'Unknown';
      final userAvatar = userData['avatar'];

      // Insert comment
      await SupabaseConfig.client.from('ticket_comments').insert({
        'ticket_id': ticketId,
        'user_id': user.id,
        'user_name': userName,
        'user_avatar': userAvatar,
        'comment': comment,
        'is_internal': isInternal,
      });

      // Update ticket updated_at
      await SupabaseConfig.client
          .from('tickets')
          .update({'updated_at': DateTime.now().toIso8601String()})
          .eq('id', ticketId);

      await _loadTickets();

      if (_selectedTicket?.id == ticketId) {
        selectTicket(ticketId);
      }

      return true;
    } catch (e) {
      _errorMessage = 'Gagal menambahkan komentar: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Accept ticket (admin views incoming ticket) - Auto: Open → Assigned
  Future<bool> acceptTicket(String ticketId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await SupabaseConfig.client
          .from('tickets')
          .update({
            'status': 'Assigned',
            'assigned_at': DateTime.now().toIso8601String(),
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('id', ticketId);

      await _loadTickets();

      if (_selectedTicket?.id == ticketId) {
        selectTicket(ticketId);
      }

      return true;
    } catch (e) {
      _errorMessage = 'Gagal menerima tiket: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Assign ticket to helpdesk - Auto: Assigned → On Progress
  Future<bool> assignTicket(String ticketId, String assigneeId, String assigneeName) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await SupabaseConfig.client
          .from('tickets')
          .update({
            'assigned_to': assigneeId,
            'assigned_to_name': assigneeName,
            'status': 'On Progress',
            'on_progress_at': DateTime.now().toIso8601String(),
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('id', ticketId);

      await _loadTickets();

      if (_selectedTicket?.id == ticketId) {
        selectTicket(ticketId);
      }

      return true;
    } catch (e) {
      _errorMessage = 'Gagal menugaskan tiket: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Close ticket (helpdesk finishes work) - Auto: On Progress → Closed
  Future<bool> closeTicket(String ticketId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await SupabaseConfig.client
          .from('tickets')
          .update({
            'status': 'Closed',
            'closed_at': DateTime.now().toIso8601String(),
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('id', ticketId);

      await _loadTickets();

      if (_selectedTicket?.id == ticketId) {
        selectTicket(ticketId);
      }

      return true;
    } catch (e) {
      _errorMessage = 'Gagal menutup tiket: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update ticket
  Future<bool> updateTicket({
    required String ticketId,
    String? title,
    String? description,
    String? category,
    String? priority,
    String? resolution,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updateData = <String, dynamic>{
        'updated_at': DateTime.now().toIso8601String(),
      };

      if (title != null) updateData['title'] = title;
      if (description != null) updateData['description'] = description;
      if (category != null) updateData['category'] = category;
      if (priority != null) updateData['priority'] = priority;
      if (resolution != null) updateData['resolution'] = resolution;

      await SupabaseConfig.client
          .from('tickets')
          .update(updateData)
          .eq('id', ticketId);

      await _loadTickets();

      if (_selectedTicket?.id == ticketId) {
        selectTicket(ticketId);
      }

      return true;
    } catch (e) {
      _errorMessage = 'Gagal mengupdate tiket: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Refresh
  Future<void> refreshTickets() async {
    await _loadTickets();
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Image picker
  final ImagePicker _imagePicker = ImagePicker();

  // Pick image from camera or gallery
  Future<File?> pickImage({ImageSource source = ImageSource.gallery}) async {
    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
      );
      if (pickedFile != null) {
        return File(pickedFile.path);
      }
    } catch (e) {
      _errorMessage = 'Gagal memilih gambar: ${e.toString()}';
      notifyListeners();
    }
    return null;
  }

  // Upload file to Supabase storage
  Future<String?> uploadFile(File file, String userId) async {
    try {
      final fileExt = file.path.split('.').last.toLowerCase();
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.$fileExt';
      final filePath = '$userId/$fileName';

      await SupabaseConfig.client.storage.from('ticket-attachments').upload(filePath, file);

      // Return storage path (not full URL)
      return filePath;
    } catch (e) {
      _errorMessage = 'Gagal mengupload file: ${e.toString()}';
      notifyListeners();
      return null;
    }
  }

  // Upload bytes to Supabase storage (cross-platform)
  Future<String?> uploadBytes({
    required Uint8List bytes,
    required String fileName,
    required String userId,
  }) async {
    try {
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final storagePath = '$userId/${timestamp}_$fileName';

      // Use dynamic type to work with both File and Uint8List
      await SupabaseConfig.client.storage.from('ticket-attachments').upload(
        storagePath,
        bytes as dynamic,
        fileOptions: const FileOptions(upsert: true),
      );

      return storagePath;
    } catch (e) {
      _errorMessage = 'Gagal mengupload file: ${e.toString()}';
      notifyListeners();
      return null;
    }
  }

  // Get public URL from storage path
  String getAttachmentUrl(String filePath) {
    return SupabaseConfig.client.storage.from('ticket-attachments').getPublicUrl(filePath);
  }

  // Save attachment to database
  Future<String?> saveAttachment({
    required String ticketId,
    required String fileName,
    required String filePath,
    required String fileType,
    required int fileSize,
  }) async {
    try {
      final user = SupabaseConfig.client.auth.currentUser;
      if (user == null) return null;

      final response = await SupabaseConfig.client.from('ticket_attachments').insert({
        'ticket_id': ticketId,
        'file_name': fileName,
        'file_path': filePath,
        'file_type': fileType,
        'file_size': fileSize,
        'uploaded_by': user.id,
      }).select('id').single();

      return response['id'] as String;
    } catch (e) {
      _errorMessage = 'Gagal menyimpan attachment: ${e.toString()}';
      notifyListeners();
      return null;
    }
  }

  // Load ticket attachments
  Future<List<Map<String, dynamic>>> loadTicketAttachments(String ticketId) async {
    try {
      final response = await SupabaseConfig.client
          .from('ticket_attachments')
          .select('*')
          .eq('ticket_id', ticketId)
          .order('created_at', ascending: false);

      return (response as List).cast<Map<String, dynamic>>();
    } catch (e) {
      return [];
    }
  }

  // Delete attachment
  Future<bool> deleteAttachment(String attachmentId, String filePath) async {
    try {
      // Delete from storage
      await SupabaseConfig.client.storage.from('ticket-attachments').remove([filePath]);

      // Delete from database
      await SupabaseConfig.client.from('ticket_attachments').delete().eq('id', attachmentId);

      return true;
    } catch (e) {
      _errorMessage = 'Gagal menghapus attachment: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }
}