import '../models/notification_model.dart';
import 'dummy_users.dart';

class DummyNotifications {
  DummyNotifications._();

  static final items = <NotificationModel>[
    NotificationModel(
      id: 'n1',
      type: NotificationType.citation,
      actor: DummyUsers.users[2],
      message: 'cited your paper in a new publication',
      contextTitle: 'Efficient Sparse Attention for Long-Context Transformers',
      timeAgo: '10m',
      read: false,
    ),
    NotificationModel(
      id: 'n2',
      type: NotificationType.aiDigest,
      message: 'Your weekly AI digest is ready — 12 papers matched your interests in Quantum Computing.',
      timeAgo: '1h',
      read: false,
    ),
    NotificationModel(
      id: 'n3',
      type: NotificationType.like,
      actor: DummyUsers.users[3],
      message: 'and 214 others liked your project',
      contextTitle: 'Kestrel: 12-DoF bipedal robot RL policy',
      timeAgo: '2h',
      read: false,
    ),
    NotificationModel(
      id: 'n4',
      type: NotificationType.follow,
      actor: DummyUsers.users[4],
      message: 'started following you',
      timeAgo: '3h',
      read: true,
    ),
    NotificationModel(
      id: 'n5',
      type: NotificationType.comment,
      actor: DummyUsers.users[1],
      message: 'commented: "Have you tried expert-choice routing instead of top-k?"',
      contextTitle: 'MoE fine-tuning question',
      timeAgo: '5h',
      read: true,
    ),
    NotificationModel(
      id: 'n6',
      type: NotificationType.publication,
      actor: DummyUsers.users[0],
      message: 'published a new paper in your field',
      contextTitle: 'Surface-code error correction below threshold at 105 qubits',
      timeAgo: '1d',
      read: true,
    ),
    NotificationModel(
      id: 'n7',
      type: NotificationType.funding,
      message: 'A new grant matching your research area just opened: "Quantum Frontiers Fellowship"',
      timeAgo: '2d',
      read: true,
    ),
  ];
}
