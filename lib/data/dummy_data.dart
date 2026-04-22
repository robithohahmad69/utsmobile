import '../models/user_model.dart';
import '../models/ticket_model.dart';
import '../models/notification_model.dart';

class DummyData {
  // Dummy Users
  static final List<UserModel> users = [
    UserModel(
      id: 'USR001',
      fullName: 'Budi Santoso',
      email: 'budi@company.com',
      phone: '081234567890',
      role: 'user',
      department: 'IT',
      position: 'Software Engineer',
      createdAt: DateTime.parse('2024-01-15T08:00:00Z'),
    ),
    UserModel(
      id: 'USR002',
      fullName: 'Siti Rahayu',
      email: 'siti@company.com',
      phone: '081234567891',
      role: 'user',
      department: 'HR',
      position: 'HR Manager',
      createdAt: DateTime.parse('2024-02-20T08:00:00Z'),
    ),
    UserModel(
      id: 'USR003',
      fullName: 'Ahmad Wijaya',
      email: 'ahmad@company.com',
      phone: '081234567892',
      role: 'helpdesk',
      department: 'IT Support',
      position: 'Helpdesk Staff',
      createdAt: DateTime.parse('2024-01-10T08:00:00Z'),
    ),
    UserModel(
      id: 'USR004',
      fullName: 'Diana Putri',
      email: 'diana@company.com',
      phone: '081234567893',
      role: 'admin',
      department: 'IT',
      position: 'IT Manager',
      createdAt: DateTime.parse('2024-01-05T08:00:00Z'),
    ),
  ];

  // Dummy Tickets
  static final List<TicketModel> tickets = [
    TicketModel(
      id: 'TKT001',
      title: 'Laptop tidak bisa connect ke WiFi',
      description:
          'Laptop saya tidak bisa terkoneksi ke WiFi kantor. Sudah coba restart dan forget network tapi masih tidak bisa. Koneksi WiFi di device lain berfungsi normal. Mohon bantuannya segera karena ada deadline kerja.',
      category: 'Hardware',
      priority: 'High',
      status: 'Open',
      createdBy: 'USR001',
      createdByName: 'Budi Santoso',
      assignedTo: 'USR003',
      assignedToName: 'Ahmad Wijaya',
      createdAt: DateTime.parse('2025-04-20T09:15:00Z'),
      updatedAt: DateTime.parse('2025-04-20T09:15:00Z'),
      comments: [
        TicketComment(
          id: 'CMT001',
          ticketId: 'TKT001',
          userId: 'USR001',
          userName: 'Budi Santoso',
          comment: 'Mohon segera diproses, butuh untuk meeting client jam 2 siang ini.',
          createdAt: DateTime.parse('2025-04-20T09:20:00Z'),
        ),
      ],
    ),
    TicketModel(
      id: 'TKT002',
      title: 'Aplikasi ERP sering crash saat login',
      description:
          'Setiap kali saya mencoba login ke aplikasi ERP, aplikasi sering crash dan force close. Ini sudah terjadi sejak 2 hari yang lalu. Saya sudah coba uninstall dan reinstall tapi masalah tetap sama.',
      category: 'Software',
      priority: 'Medium',
      status: 'In Progress',
      createdBy: 'USR002',
      createdByName: 'Siti Rahayu',
      assignedTo: 'USR003',
      assignedToName: 'Ahmad Wijaya',
      createdAt: DateTime.parse('2025-04-19T14:30:00Z'),
      updatedAt: DateTime.parse('2025-04-20T10:00:00Z'),
      comments: [
        TicketComment(
          id: 'CMT002',
          ticketId: 'TKT002',
          userId: 'USR003',
          userName: 'Ahmad Wijaya',
          comment: 'Mohon info versi aplikasi dan screenshot errornya.',
          createdAt: DateTime.parse('2025-04-19T15:00:00Z'),
        ),
        TicketComment(
          id: 'CMT003',
          ticketId: 'TKT002',
          userId: 'USR002',
          userName: 'Siti Rahayu',
          comment: 'Versi 2.3.1, saya lampirkan screenshot errornya.',
          createdAt: DateTime.parse('2025-04-19T15:30:00Z'),
        ),
      ],
    ),
    TicketModel(
      id: 'TKT003',
      title: 'Request akses ke folder shared department',
      description:
          'Saya meminta akses ke folder shared department HR karena baru pindah divisi. Mohon diberikan akses read/write ke folder \\Server\HR\Documents. Terima kasih.',
      category: 'Network',
      priority: 'Low',
      status: 'Resolved',
      createdBy: 'USR001',
      createdByName: 'Budi Santoso',
      assignedTo: 'USR004',
      assignedToName: 'Diana Putri',
      createdAt: DateTime.parse('2025-04-18T10:00:00Z'),
      updatedAt: DateTime.parse('2025-04-19T16:30:00Z'),
      resolvedAt: DateTime.parse('2025-04-19T16:30:00Z'),
      resolution: 'Akses sudah diberikan. Silakan coba login ulang untuk refresh permission.',
      comments: [
        TicketComment(
          id: 'CMT004',
          ticketId: 'TKT003',
          userId: 'USR004',
          userName: 'Diana Putri',
          comment: 'Akses sudah diberikan. Silakan dicek kembali.',
          createdAt: DateTime.parse('2025-04-19T16:30:00Z'),
        ),
      ],
    ),
    TicketModel(
      id: 'TKT004',
      title: 'Monitor kedua tidak mendeteksi sinyal',
      description:
          'Monitor kedua setup dual monitor saya tidak mendeteksi sinyal. Kabel sudah dicoba ganti dan port di laptop juga sudah dicek. Monitor utama berfungsi normal. Mohon bantuan teknisi untuk cek hardware.',
      category: 'Hardware',
      priority: 'Medium',
      status: 'Open',
      createdBy: 'USR002',
      createdByName: 'Siti Rahayu',
      createdAt: DateTime.parse('2025-04-21T08:45:00Z'),
      updatedAt: DateTime.parse('2025-04-21T08:45:00Z'),
      comments: [],
    ),
    TicketModel(
      id: 'TKT005',
      title: 'Password email tidak bisa diganti',
      description:
          'Saya ingin mengganti password email kantor tapi saat submit selalu muncul error "Current password is incorrect" padahal password yang saya masukkan sudah benar. Saya juga sudah coba reset password lewat link forgot password tapi tidak ada email yang masuk.',
      category: 'Software',
      priority: 'Urgent',
      status: 'In Progress',
      createdBy: 'USR001',
      createdByName: 'Budi Santoso',
      assignedTo: 'USR003',
      assignedToName: 'Ahmad Wijaya',
      createdAt: DateTime.parse('2025-04-21T07:30:00Z'),
      updatedAt: DateTime.parse('2025-04-21T09:00:00Z'),
      comments: [
        TicketComment(
          id: 'CMT005',
          ticketId: 'TKT005',
          userId: 'USR003',
          userName: 'Ahmad Wijaya',
          comment: 'Sedang saya cek di sistem email server. Mohon ditunggu sebentar.',
          createdAt: DateTime.parse('2025-04-21T09:00:00Z'),
        ),
      ],
    ),
    TicketModel(
      id: 'TKT006',
      title: 'Internet sangat lambat di lantai 2',
      description:
          'Internet di lantai 2 kantor sangat lambat sejak pagi ini. Speedtest hanya menunjukkan 2 Mbps untuk download dan 0.5 Mbps untuk upload. Biasanya bisa mencapai 50 Mbps. Mohon dicek jaringan di lantai 2.',
      category: 'Network',
      priority: 'High',
      status: 'Closed',
      createdBy: 'USR001',
      createdByName: 'Budi Santoso',
      assignedTo: 'USR004',
      assignedToName: 'Diana Putri',
      createdAt: DateTime.parse('2025-04-17T13:00:00Z'),
      updatedAt: DateTime.parse('2025-04-18T10:00:00Z'),
      resolvedAt: DateTime.parse('2025-04-18T09:30:00Z'),
      closedAt: DateTime.parse('2025-04-18T10:00:00Z'),
      resolution:
          'Masalah sudah diselesaikan. Ada switch di lantai 2 yang perlu di-restart. Koneksi sudah kembali normal.',
      comments: [
        TicketComment(
          id: 'CMT006',
          ticketId: 'TKT006',
          userId: 'USR004',
          userName: 'Diana Putri',
          comment: 'Tim network sedang mengecek switch di lantai 2.',
          createdAt: DateTime.parse('2025-04-17T14:00:00Z'),
        ),
        TicketComment(
          id: 'CMT007',
          ticketId: 'TKT006',
          userId: 'USR004',
          userName: 'Diana Putri',
          comment: 'Switch sudah di-restart, koneksi sudah normal.',
          createdAt: DateTime.parse('2025-04-18T09:30:00Z'),
        ),
      ],
    ),
  ];

  // Dummy Notifications
  static final List<NotificationModel> notifications = [
    NotificationModel(
      id: 'NOT001',
      userId: 'USR001',
      title: 'Tiket Baru Ditugaskan',
      message: 'Tiket TKT001 telah ditugaskan kepada Anda',
      type: 'ticket_assigned',
      ticketId: 'TKT001',
      ticketTitle: 'Laptop tidak bisa connect ke WiFi',
      isRead: false,
      createdAt: DateTime.parse('2025-04-20T09:16:00Z'),
    ),
    NotificationModel(
      id: 'NOT002',
      userId: 'USR001',
      title: 'Komentar Baru pada Tiket',
      message: 'Ahmad Wijaya berkomentar pada tiket TKT002',
      type: 'ticket_comment',
      ticketId: 'TKT002',
      ticketTitle: 'Aplikasi ERP sering crash saat login',
      isRead: false,
      createdAt: DateTime.parse('2025-04-19T15:00:00Z'),
    ),
    NotificationModel(
      id: 'NOT003',
      userId: 'USR001',
      title: 'Tiket Resolved',
      message: 'Tiket TKT003 telah berhasil diselesaikan',
      type: 'ticket_resolved',
      ticketId: 'TKT003',
      ticketTitle: 'Request akses ke folder shared department',
      isRead: true,
      createdAt: DateTime.parse('2025-04-19T16:30:00Z'),
    ),
    NotificationModel(
      id: 'NOT004',
      userId: 'USR001',
      title: 'Sistem Maintenance',
      message:
          'Sistem akan melakukan maintenance pada tanggal 25 April 2025 pukul 22:00 - 23:00 WIB',
      type: 'maintenance',
      isRead: false,
      createdAt: DateTime.parse('2025-04-20T10:00:00Z'),
    ),
    NotificationModel(
      id: 'NOT005',
      userId: 'USR002',
      title: 'Tiket Baru Ditugaskan',
      message: 'Tiket TKT002 telah ditugaskan kepada Anda',
      type: 'ticket_assigned',
      ticketId: 'TKT002',
      ticketTitle: 'Aplikasi ERP sering crash saat login',
      isRead: true,
      createdAt: DateTime.parse('2025-04-19T14:31:00Z'),
    ),
    NotificationModel(
      id: 'NOT006',
      userId: 'USR002',
      title: 'Update Tiket',
      message: 'Status tiket TKT002 berubah menjadi In Progress',
      type: 'ticket_updated',
      ticketId: 'TKT002',
      ticketTitle: 'Aplikasi ERP sering crash saat login',
      isRead: false,
      createdAt: DateTime.parse('2025-04-20T10:00:00Z'),
    ),
    NotificationModel(
      id: 'NOT007',
      userId: 'USR001',
      title: 'Tiket Closed',
      message: 'Tiket TKT006 telah ditutup',
      type: 'ticket_closed',
      ticketId: 'TKT006',
      ticketTitle: 'Internet sangat lambat di lantai 2',
      isRead: true,
      createdAt: DateTime.parse('2025-04-18T10:00:00Z'),
    ),
    NotificationModel(
      id: 'NOT008',
      userId: 'USR001',
      title: 'Pengumuman',
      message:
          'Mohon untuk selalu logout dan shutdown komputer sebelum pulang kerja untuk hemat energi.',
      type: 'announcement',
      isRead: false,
      createdAt: DateTime.parse('2025-04-15T09:00:00Z'),
    ),
  ];

  // Helper methods
  static UserModel? getUserById(String id) {
    try {
      return users.firstWhere((user) => user.id == id);
    } catch (e) {
      return null;
    }
  }

  static UserModel? getUserByEmail(String email) {
    try {
      return users.firstWhere((user) => user.email == email);
    } catch (e) {
      return null;
    }
  }

  static TicketModel? getTicketById(String id) {
    try {
      return tickets.firstWhere((ticket) => ticket.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<TicketModel> getTicketsByUserId(String userId) {
    return tickets.where((ticket) => ticket.createdBy == userId).toList();
  }

  static List<TicketModel> getTicketsByAssignee(String assigneeId) {
    return tickets
        .where((ticket) => ticket.assignedTo == assigneeId)
        .toList();
  }

  static List<TicketModel> getTicketsByStatus(String status) {
    return tickets.where((ticket) =>
        ticket.status.toLowerCase() == status.toLowerCase()).toList();
  }

  static List<NotificationModel> getNotificationsByUserId(String userId) {
    return notifications.where((notif) => notif.userId == userId).toList();
  }

  static List<NotificationModel> getUnreadNotificationsByUserId(
      String userId) {
    return notifications
        .where((notif) => notif.userId == userId && !notif.isRead)
        .toList();
  }

  // Get demo users for login
  static List<Map<String, String>> getDemoUsers() {
    return users.map((user) => {
      'email': user.email,
      'password': user.role.toLowerCase() == 'helpdesk'
          ? 'helpdesk123'
          : user.role.toLowerCase() == 'admin'
              ? 'admin123'
              : 'password123',
      'role': user.role,
    }).toList();
  }
}
