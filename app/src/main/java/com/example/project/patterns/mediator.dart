abstract class ChatMediator {
  void sendMessage(String message, User sender);
}

//? *************************************************************************
class ChatRoom implements ChatMediator {
  final List<User> users = [];

  void addUser(User user) {
    users.add(user);
  }

  @override
  void sendMessage(String message, User sender) {
    for (var user in users) {
      if (user != sender) {
        user.receive(message, sender.name);
      }
    }
  }
}

//? *************************************************************************
class User {
  final String name;
  final ChatMediator mediator;

  User(this.name, this.mediator);

  void send(String message) {
    print("📤 $name: $message");
    mediator.sendMessage(message, this);
  }

  void receive(String message, String from) {
    print("📥 $name received from $from: $message");
  }
}

//? *************************************************************************
void main() {
  final chat = ChatRoom();

  final user1 = User("Iftikhor", chat);
  final user2 = User("Michael Jackson", chat);

  chat.addUser(user1);
  chat.addUser(user2);

  user1.send("Hi there!!!");
}
