class BankAccount {
  double _balance = 0;
  final String _accountOwner;
  final int _accountId;

  BankAccount(this._accountId, this._accountOwner);

  String get accountOwner => _accountOwner;
  int get accountId => _accountId;
  double get balance => this._balance;

  double withdraw(double amount) {
    if (this._balance < amount) {
      throw Exception("Insufficient Fund cannot withdraw $amount");
    } else {
      return this._balance -= amount;
    }
  }

  double credit(double amount) {
    return this._balance += amount;
  }
}

class Bank {
  final String name;
  final List<BankAccount> _accounts = [];

  // String get name => _name;

  List<BankAccount> get accounts => _accounts;

  Bank({required this.name});

  BankAccount createAccount(int accountId, String accountOwner) {
    if (accounts.any((acc) => acc.accountId == accountId)) {
      throw Exception("Same user ID cannot create it");
    }

    BankAccount newBankAccount = BankAccount(accountId, accountOwner);
    accounts.add(newBankAccount);
    return newBankAccount;
  }

  // void show() {
  //   print(account.map((e) => e.accountOwner));
  // }
}

void main() {
  Bank myBank = Bank(name:"CADT Bank");
  BankAccount ronanAccount = myBank.createAccount(100, 'Ronan');

  // print(ronanAccount._name);
  // print(ronanAccount._amount);

  print(ronanAccount.balance); // Balance: $0
  ronanAccount.credit(100);
  print(ronanAccount.balance); // Balance: $100
  ronanAccount.withdraw(50);
  print(ronanAccount.balance); // Balance: $50

  try {
    ronanAccount.withdraw(75); // This will throw an exception
  } catch (e) {
    print(e); // Output: Insufficient balance for withdrawal!
  }

  try {
    myBank.createAccount(100, 'Honlgy'); // This will throw an exception
  } catch (e) {
    print(e); // Output: Account with ID 100 already exists!
  }

  // myBank.show();
}
