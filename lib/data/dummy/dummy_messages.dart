import '../models/message_model.dart';
import 'dummy_users.dart';

class DummyMessages {
  DummyMessages._();

  static final conversations = <ConversationModel>[
    ConversationModel(
      id: 'c1',
      participant: DummyUsers.users[0],
      lastMessage: "That's a great catch on the code-distance scaling — mind sharing your raw data?",
      time: '2m',
      unread: 2,
      online: true,
      messages: [
        ChatMessage(id: 'm1', text: 'Hi Aditi! Saw your comment on the error-correction thread.', fromMe: false, time: '10:02 AM'),
        ChatMessage(id: 'm2', text: 'Yes! I ran a similar simulation last month, got a comparable slope.', fromMe: true, time: '10:05 AM', read: true),
        ChatMessage(id: 'm3', text: "That's a great catch on the code-distance scaling — mind sharing your raw data?", fromMe: false, time: '10:07 AM'),
      ],
    ),
    ConversationModel(
      id: 'c2',
      participant: DummyUsers.users[3],
      lastMessage: 'Sent you the Isaac Gym config, let me know if it reproduces',
      time: '1h',
      unread: 0,
      online: false,
      messages: [
        ChatMessage(id: 'm1', text: 'Hey, tried your bipedal policy on our hardware.', fromMe: true, time: 'Yesterday', read: true),
        ChatMessage(id: 'm2', text: 'Nice! How did the sim-to-real gap look?', fromMe: false, time: 'Yesterday'),
        ChatMessage(id: 'm3', text: 'Sent you the Isaac Gym config, let me know if it reproduces', fromMe: false, time: '9:14 AM'),
      ],
    ),
    ConversationModel(
      id: 'c3',
      participant: DummyUsers.users[2],
      lastMessage: 'Congrats on the preprint 🎉',
      time: '1d',
      unread: 0,
      online: true,
      messages: [
        ChatMessage(id: 'm1', text: 'Congrats on the preprint 🎉', fromMe: false, time: 'Yesterday'),
      ],
    ),
    ConversationModel(
      id: 'c4',
      participant: DummyUsers.users[5],
      lastMessage: 'You: Sounds good, see you at NeurIPS!',
      time: '3d',
      unread: 0,
      online: false,
      messages: [
        ChatMessage(id: 'm1', text: 'Sounds good, see you at NeurIPS!', fromMe: true, time: '3d ago', read: true),
      ],
    ),
  ];
}
