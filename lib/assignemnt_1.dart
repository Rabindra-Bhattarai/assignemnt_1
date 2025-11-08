// Abstract base class
abstract class BankAccount {
  String _accountNumber;
  String _accountHolderName;
  double _balance;

  BankAccount(this._accountNumber, this._accountHolderName, this._balance);

  // Encapsulation
  String get accountNumber => _accountNumber;
  String get accountHolderName => _accountHolderName;
  double get balance => _balance;
  set balance(double val) => _balance = val;

  // Abstract methods
  void deposit(double amount);
  void withdraw(double amount);

  // Display info
  void showInfo() =>
      print('$_accountNumber | $_accountHolderName | \$$_balance');
}

// Interface for interest-bearing accounts
abstract class InterestBearing {
  void calculateInterest();
}

// Savings Account
class SavingsAccount extends BankAccount implements InterestBearing {
  static const double minBalance = 500;
  static const int maxWithdrawals = 3;
  int _withdrawCount = 0;

  SavingsAccount(String accNo, String name, double balance)
    : super(accNo, name, balance);

  @override
  void deposit(double amount) => _balance += amount;

  @override
  void withdraw(double amount) {
    if (_withdrawCount >= maxWithdrawals) {
      print('Withdrawal limit reached.');
    } else if (_balance - amount < minBalance) {
      print('Cannot withdraw. Min balance \$${minBalance} required.');
    } else {
      _balance -= amount;
      _withdrawCount++;
    }
  }

  @override
  void calculateInterest() => _balance += _balance * 0.02;
}

// Checking Account
class CheckingAccount extends BankAccount {
  static const double overdraftFee = 35;

  CheckingAccount(String accNo, String name, double balance)
    : super(accNo, name, balance);

  @override
  void deposit(double amount) => _balance += amount;

  @override
  void withdraw(double amount) {
    _balance -= amount;
    if (_balance < 0) _balance -= overdraftFee;
  }
}

// Premium Account
class PremiumAccount extends BankAccount implements InterestBearing {
  static const double minBalance = 10000;

  PremiumAccount(String accNo, String name, double balance)
    : super(accNo, name, balance);

  @override
  void deposit(double amount) => _balance += amount;

  @override
  void withdraw(double amount) {
    if (_balance - amount >= minBalance) _balance -= amount;
  }

  @override
  void calculateInterest() => _balance += _balance * 0.05;
}

// Student Account
class StudentAccount extends BankAccount {
  static const double maxBalance = 5000;

  StudentAccount(String accNo, String name, double balance)
    : super(accNo, name, balance);

  @override
  void deposit(double amount) {
    if (_balance + amount <= maxBalance) _balance += amount;
  }

  @override
  void withdraw(double amount) {
    if (_balance - amount >= 0) _balance -= amount;
  }
}

// Bank class
class Bank {
  List<BankAccount> accounts = [];

  void createAccount(BankAccount acc) => accounts.add(acc);

  // Null-safe findAccount
  BankAccount? findAccount(String accNo) {
    for (var a in accounts) {
      if (a.accountNumber == accNo) return a;
    }
    return null;
  }

  void transfer(String fromAcc, String toAcc, double amt) {
    var from = findAccount(fromAcc);
    var to = findAccount(toAcc);
    if (from != null && to != null) {
      from.withdraw(amt);
      to.deposit(amt);
    }
  }

  void showAll() => accounts.forEach((a) => a.showInfo());

  void applyInterest() => accounts.whereType<InterestBearing>().forEach(
    (a) => a.calculateInterest(),
  );
}

// Example usage
void main() {
  var bank = Bank();

  bank.createAccount(SavingsAccount('SA001', 'Rabi', 1000));
  bank.createAccount(CheckingAccount('CA001', 'Sita', 500));
  bank.createAccount(PremiumAccount('PA001', 'Hari', 20000));
  bank.createAccount(StudentAccount('ST001', 'Anita', 2000));

  bank.transfer('SA001', 'ST001', 200); // transfer money
  bank.applyInterest(); // apply monthly interest
  bank.showAll(); // show all accounts
}
