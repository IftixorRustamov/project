class AccountMemento {
  final double balance;

  AccountMemento(this.balance);
}

//? *************************************************************************
class BankAccount {
  double _balance = 0;

  void deposit(double amount) {
    _balance += amount;
    print("💰 Deposited: $amount, Balance: $_balance");
  }

  void withdraw(double amount) {
    _balance -= amount;
    print("💸 Withdrawn: $amount, Balance: $_balance");
  }

  AccountMemento save() => AccountMemento(_balance);

  void restore(AccountMemento memento) {
    _balance = memento.balance;
    print("Restored Balance: $_balance");
  }
}

//? *************************************************************************
void main() {
  final history = <AccountMemento>[];
  final account = BankAccount();

  account.deposit(100);
  history.add(account.save());

  account.withdraw(50);
  history.add(account.save());

  account.withdraw(30);
  print("Current Balance: ${account._balance}");

  account.restore(history.removeLast());
  account.restore(history.removeLast());
}
