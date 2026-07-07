import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cross_file/cross_file.dart';
import '../../../core/app_router.dart';
import '../../../providers/ticket_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/ios/ios_card.dart';
import '../../../widgets/ios/ios_input.dart';
import '../../../widgets/ios/ios_button.dart';

/// iOS Minimalist Create Ticket Screen
class CreateTicketScreen extends StatefulWidget {
  const CreateTicketScreen({super.key});

  @override
  State<CreateTicketScreen> createState() => _CreateTicketScreenState();
}

class _CreateTicketScreenState extends State<CreateTicketScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedCategory = 'Software';
  String _selectedPriority = 'Medium';
  bool _isLoading = false;
  final List<_AttachmentData> _attachments = [];
  final ImagePicker _imagePicker = ImagePicker();

  final List<Map<String, dynamic>> _categories = [
    {'value': 'Hardware', 'label': 'Hardware', 'icon': CupertinoIcons.device_laptop},
    {'value': 'Software', 'label': 'Software', 'icon': CupertinoIcons.settings},
    {'value': 'Network', 'label': 'Network', 'icon': CupertinoIcons.wifi},
    {'value': 'Other', 'label': 'Other', 'icon': CupertinoIcons.doc_text},
  ];

  final List<Map<String, dynamic>> _priorities = [
    {'value': 'Low', 'label': 'Low', 'color': AppColors.statusClosed},
    {'value': 'Medium', 'label': 'Medium', 'color': AppColors.statusInProgress},
    {'value': 'High', 'label': 'High', 'color': AppColors.statusOpen},
    {'value': 'Urgent', 'label': 'Urgent', 'color': AppColors.statusClosed},
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
      );
      if (pickedFile != null) {
        final bytes = await pickedFile.readAsBytes();
        setState(() => _attachments.add(_AttachmentData(
          fileName: pickedFile.name,
          bytes: bytes,
          filePath: pickedFile.path,
        )));
      }
    } catch (e) {
      if (mounted) {
        _showErrorDialog('Gagal memilih gambar: ${e.toString()}');
      }
    }
  }

  void _showImageSourceSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showCupertinoModalPopup(
      context: context,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: AppSpacing.lgPadding,
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Pilih Sumber', style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight),
              AppSpacing.vlg,
              Row(
                children: [
                  Expanded(
                    child: IosButton(
                      text: 'Kamera',
                      icon: CupertinoIcons.camera,
                      onPressed: () {
                        Navigator.pop(context);
                        _pickImage(ImageSource.camera);
                      },
                    ),
                  ),
                  AppSpacing.hmd,
                  Expanded(
                    child: IosButton(
                      text: 'Galeri',
                      icon: CupertinoIcons.photo,
                      onPressed: () {
                        Navigator.pop(context);
                        _pickImage(ImageSource.gallery);
                      },
                    ),
                  ),
                ],
              ),
              AppSpacing.vmd,
              IosButton(
                text: 'Batal',
                type: IosButtonType.secondary,
                onPressed: () => Navigator.pop(context),
                fullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _removeAttachment(int index) {
    setState(() => _attachments.removeAt(index));
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final ticketProvider = context.read<TicketProvider>();

    // Create ticket first
    final success = await ticketProvider.createTicket(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      category: _selectedCategory,
      priority: _selectedPriority,
    );

    if (!success) {
      setState(() => _isLoading = false);
      if (mounted) _showErrorDialog(ticketProvider.errorMessage ?? 'Gagal membuat tiket');
      return;
    }

    // Upload attachments if any
    if (_attachments.isNotEmpty && mounted) {
      final ticketId = ticketProvider.tickets.first.id;
      final userId = ticketProvider.currentUserId;

      for (final attachment in _attachments) {
        final url = await ticketProvider.uploadBytes(
          bytes: attachment.bytes,
          fileName: attachment.fileName,
          userId: userId!,
        );
        if (url != null) {
          await ticketProvider.saveAttachment(
            ticketId: ticketId,
            fileName: attachment.fileName,
            filePath: url,
            fileType: 'image',
            fileSize: attachment.bytes.length,
          );
        }
      }
    }

    setState(() => _isLoading = false);

    if (mounted) _showSuccessDialog();
  }

  void _showSuccessDialog() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showCupertinoDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusDialog),
          side: BorderSide(
            color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
            width: AppSpacing.borderWidth,
          ),
        ),
        title: Icon(
          CupertinoIcons.checkmark_circle,
          color: AppColors.statusClosed,
          size: AppSpacing.iconLarge,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Tiket Berhasil Dibuat',
              style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
            ),
            AppSpacing.vsm,
            Text(
              'Tiket Anda telah berhasil dibuat',
              style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              AppRouter.navigateBack(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String message) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showCupertinoDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusDialog),
          side: BorderSide(
            color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
            width: AppSpacing.borderWidth,
          ),
        ),
        title: Icon(
          CupertinoIcons.xmark_circle,
          color: AppColors.statusClosed,
          size: AppSpacing.iconLarge,
        ),
        content: Text(
          message,
          style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        leading: IconButton(
          icon: Icon(CupertinoIcons.back, color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Buat Tiket Baru',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title Field
              IosInput(
                controller: _titleController,
                label: 'Judul Tiket',
                hint: 'Masukkan judul tiket',
                prefixIcon: CupertinoIcons.text_bubble,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul tiket wajib diisi';
                  }
                  if (value.trim().length < 5) {
                    return 'Judul minimal 5 karakter';
                  }
                  return null;
                },
              ),
              AppSpacing.vlg,

              // Category Selector
              _buildCategorySelector(isDark),
              AppSpacing.vlg,

              // Priority Selector
              _buildPrioritySelector(isDark),
              AppSpacing.vlg,

              // Description Field
              Text(
                'Deskripsi',
                style: isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light,
              ),
              AppSpacing.vsm,
              IosCard(
                child: Material(
                  color: Colors.transparent,
                  child: TextField(
                    controller: _descriptionController,
                    maxLines: 6,
                    minLines: 4,
                    style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
                    decoration: InputDecoration(
                      hintText: 'Jelaskan detail masalah Anda...',
                      hintStyle: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                        color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                      ),
                      border: InputBorder.none,
                      contentPadding: AppSpacing.mdPadding,
                    ),
                  ),
                ),
              ),
              AppSpacing.vlg,

              // Attachments Section
              Text(
                'Lampiran (Maks ${_attachments.length}/5)',
                style: isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light,
              ),
              AppSpacing.vsm,

              // Attachment Preview
              if (_attachments.isNotEmpty) ...[
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: List.generate(_attachments.length, (index) {
                    final attachment = _attachments[index];
                    return Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                          child: Image.memory(
                            attachment.bytes,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: 4,
                          right: 4,
                          child: GestureDetector(
                            onTap: () => _removeAttachment(index),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: AppColors.statusClosed,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(CupertinoIcons.xmark, size: 12, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
                AppSpacing.vsm,
              ],

              // Add Attachment Button
              IosButton(
                text: _attachments.isEmpty ? 'Tambah Lampiran' : 'Tambah Lagi',
                icon: CupertinoIcons.add,
                type: IosButtonType.secondary,
                onPressed: _attachments.length >= 5 ? null : _showImageSourceSheet,
                fullWidth: true,
              ),
              AppSpacing.vxl,

              // Submit Button
              IosButton(
                text: 'Buat Tiket',
                icon: CupertinoIcons.checkmark,
                isLoading: _isLoading,
                onPressed: _isLoading ? null : _handleSubmit,
                fullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategorySelector(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Kategori',
          style: isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light,
        ),
        AppSpacing.vsm,
        Row(
          children: _categories.map((category) {
            final isSelected = _selectedCategory == category['value'];
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedCategory = category['value'];
                  });
                },
                child: IosCard(
                  padding: AppSpacing.mdPadding,
                  margin: EdgeInsets.only(
                    right: category != _categories.last ? AppSpacing.sm : 0,
                  ),
                  child: Column(
                    children: [
                      Icon(
                        category['icon'],
                        color: isSelected
                            ? AppColors.primaryLight
                            : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                      ),
                      AppSpacing.vxs,
                      Text(
                        category['label'],
                        style: (isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light).copyWith(
                          color: isSelected
                              ? AppColors.primaryLight
                              : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPrioritySelector(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Prioritas',
          style: isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light,
        ),
        AppSpacing.vsm,
        Row(
          children: _priorities.map((priority) {
            final isSelected = _selectedPriority == priority['value'];
            final color = priority['color'];
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedPriority = priority['value'];
                  });
                },
                child: IosCard(
                  padding: AppSpacing.mdPadding,
                  margin: EdgeInsets.only(
                    right: priority != _priorities.last ? AppSpacing.sm : 0,
                  ),
                  child: Column(
                    children: [
                      Icon(
                        CupertinoIcons.flag_fill,
                        color: isSelected ? color : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                      ),
                      AppSpacing.vxs,
                      Text(
                        priority['label'],
                        style: (isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light).copyWith(
                          color: isSelected ? color : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _AttachmentData {
  final String fileName;
  final Uint8List bytes;
  final String? filePath; // For mobile upload

  _AttachmentData({required this.fileName, required this.bytes, this.filePath});
}
