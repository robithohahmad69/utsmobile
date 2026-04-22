import 'package:flutter/material.dart';
import '../models/ticket_model.dart';
import '../data/dummy_data.dart';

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

  List<TicketModel> get tickets => _filteredTickets;
  List<TicketModel> get allTickets => _tickets;
  TicketModel? get selectedTicket => _selectedTicket;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Get tickets statistics
  int get totalTickets => _tickets.length;
  int get openTickets => _tickets.where((t) => t.isOpen).length;
  int get inProgressTickets => _tickets.where((t) => t.isInProgress).length;
  int get resolvedTickets => _tickets.where((t) => t.isResolved).length;

  TicketProvider() {
    _loadTickets();
  }

  // Load tickets
  Future<void> _loadTickets() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 500));

      _tickets = List.from(DummyData.tickets);
      _applyFilters();
    } catch (e) {
      _errorMessage = 'Failed to load tickets';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Apply filters and search
  void _applyFilters() {
    _filteredTickets = _tickets.where((ticket) {
      // Search filter
      bool matchesSearch = true;
      if (_searchQuery.isNotEmpty) {
        matchesSearch = ticket.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            ticket.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            ticket.id.toLowerCase().contains(_searchQuery.toLowerCase());
      }

      // Status filter
      bool matchesStatus = true;
      if (_selectedStatus != 'All') {
        matchesStatus = ticket.status.toLowerCase() == _selectedStatus.toLowerCase();
      }

      // Priority filter
      bool matchesPriority = true;
      if (_selectedPriority != 'All') {
        matchesPriority = ticket.priority.toLowerCase() == _selectedPriority.toLowerCase();
      }

      // Category filter
      bool matchesCategory = true;
      if (_selectedCategory != 'All') {
        matchesCategory = ticket.category.toLowerCase() == _selectedCategory.toLowerCase();
      }

      return matchesSearch && matchesStatus && matchesPriority && matchesCategory;
    }).toList();

    // Sort by updated date (newest first)
    _filteredTickets.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  // Search tickets
  void searchTickets(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  // Filter by status
  void filterByStatus(String status) {
    _selectedStatus = status;
    _applyFilters();
    notifyListeners();
  }

  // Filter by priority
  void filterByPriority(String priority) {
    _selectedPriority = priority;
    _applyFilters();
    notifyListeners();
  }

  // Filter by category
  void filterByCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  // Clear all filters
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
    _selectedTicket = DummyData.getTicketById(ticketId);
    notifyListeners();
  }

  // Clear selected ticket
  void clearSelectedTicket() {
    _selectedTicket = null;
    notifyListeners();
  }

  // Create new ticket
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
      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1));

      // Create new ticket
      final newTicket = TicketModel(
        id: 'TKT${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        description: description,
        category: category,
        priority: priority,
        status: 'Open',
        createdBy: 'USR001', // In real app, get from auth provider
        createdByName: 'Budi Santoso',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        comments: [],
        attachments: attachment != null ? [attachment] : null,
      );

      _tickets.insert(0, newTicket);
      _applyFilters();

      return true;
    } catch (e) {
      _errorMessage = 'Gagal membuat tiket';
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
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 500));

      final index = _tickets.indexWhere((t) => t.id == ticketId);
      if (index != -1) {
        final ticket = _tickets[index];
        DateTime? resolvedAt;
        DateTime? closedAt;

        if (newStatus.toLowerCase() == 'resolved') {
          resolvedAt = DateTime.now();
        } else if (newStatus.toLowerCase() == 'closed') {
          closedAt = DateTime.now();
        }

        _tickets[index] = ticket.copyWith(
          status: newStatus,
          updatedAt: DateTime.now(),
          resolvedAt: resolvedAt,
          closedAt: closedAt,
        );

        _applyFilters();

        if (_selectedTicket?.id == ticketId) {
          _selectedTicket = _tickets[index];
        }

        return true;
      }

      _errorMessage = 'Tiket tidak ditemukan';
      return false;
    } catch (e) {
      _errorMessage = 'Gagal mengupdate status tiket';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add comment to ticket
  Future<bool> addComment(String ticketId, String comment, {bool isInternal = false}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 500));

      final index = _tickets.indexWhere((t) => t.id == ticketId);
      if (index != -1) {
        final ticket = _tickets[index];
        final newComment = TicketComment(
          id: 'CMT${DateTime.now().millisecondsSinceEpoch}',
          ticketId: ticketId,
          userId: 'USR001', // In real app, get from auth provider
          userName: 'Budi Santoso',
          comment: comment,
          isInternal: isInternal,
          createdAt: DateTime.now(),
        );

        final updatedComments = List<TicketComment>.from(ticket.comments);
        updatedComments.add(newComment);

        _tickets[index] = ticket.copyWith(
          comments: updatedComments,
          updatedAt: DateTime.now(),
        );

        _applyFilters();

        if (_selectedTicket?.id == ticketId) {
          _selectedTicket = _tickets[index];
        }

        return true;
      }

      _errorMessage = 'Tiket tidak ditemukan';
      return false;
    } catch (e) {
      _errorMessage = 'Gagal menambahkan komentar';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Assign ticket to user
  Future<bool> assignTicket(String ticketId, String assigneeId, String assigneeName) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 500));

      final index = _tickets.indexWhere((t) => t.id == ticketId);
      if (index != -1) {
        final ticket = _tickets[index];
        _tickets[index] = ticket.copyWith(
          assignedTo: assigneeId,
          assignedToName: assigneeName,
          updatedAt: DateTime.now(),
        );

        _applyFilters();

        if (_selectedTicket?.id == ticketId) {
          _selectedTicket = _tickets[index];
        }

        return true;
      }

      _errorMessage = 'Tiket tidak ditemukan';
      return false;
    } catch (e) {
      _errorMessage = 'Gagal menugaskan tiket';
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
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 500));

      final index = _tickets.indexWhere((t) => t.id == ticketId);
      if (index != -1) {
        final ticket = _tickets[index];
        _tickets[index] = ticket.copyWith(
          title: title ?? ticket.title,
          description: description ?? ticket.description,
          category: category ?? ticket.category,
          priority: priority ?? ticket.priority,
          resolution: resolution ?? ticket.resolution,
          updatedAt: DateTime.now(),
        );

        _applyFilters();

        if (_selectedTicket?.id == ticketId) {
          _selectedTicket = _tickets[index];
        }

        return true;
      }

      _errorMessage = 'Tiket tidak ditemukan';
      return false;
    } catch (e) {
      _errorMessage = 'Gagal mengupdate tiket';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Refresh tickets
  Future<void> refreshTickets() async {
    await _loadTickets();
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
