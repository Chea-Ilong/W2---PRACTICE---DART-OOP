enum Skill {
  FLUTTER(5000),
  DART(3000),
  OTHER(1000);

  final double bonus;
  const Skill(this.bonus);
}

class Employee {
  final String _name;
  final double _baseSalary;
  final List<Skill> _skills;
  final Address _address;
  final int _yearsOfExperience;

  Employee(this._name, this._baseSalary, this._skills, this._address,
      this._yearsOfExperience);

  Employee.mobileDeveloper(
      this._name, this._address, this._baseSalary, this._yearsOfExperience)
      : _skills = [Skill.DART, Skill.FLUTTER];
  Employee.otherDeveloper(
      this._name, this._address, this._baseSalary, this._yearsOfExperience)
      : _skills = [Skill.OTHER];

  String get name => _name;
  double get baseSalary => _baseSalary;
  List<Skill> get skills => _skills;
  Address get address => _address;
  int get yearsOfExperience => _yearsOfExperience;

  double computeSalary() {
    double skillsBonus = this.skills.fold(0, (sum, skill) => sum + skill.bonus);
    return _baseSalary + (_yearsOfExperience * 2000) + skillsBonus;
  }

  // double computeSalary() {
  //   double skillsBonus = 0;
  //   for (int i = 0; i < this._skills.length; i++) {
  //     if (this._skills[i] == Skill.FLUTTER) {
  //       skillsBonus += 5000;
  //     } else if (this._skills[i] == Skill.DART) {
  //       skillsBonus += 3000;
  //     } else if (this._skills[i] == Skill.OTHER) {
  //       skillsBonus += 1000;
  //     }
  //   }
  //   return this.baseSalary + (this.yearsOfExperience * 2000) + skillsBonus;
  // }

  void printDetails() {
    print(
        'Employee: $_name, Base Salary: \$${_baseSalary}, Skills: ${_skills.map((e) => e.name)}, Address: ${_address.street}, ${_address.city}, ${_address.zipCode}; Experience: $_yearsOfExperience ');
  }
}

class Address {
  final String _street;
  final String _city;
  final String _zipCode;

  Address(this._street, this._city, this._zipCode);

  String get street => _street;
  String get city => _city;
  String get zipCode => _zipCode;

  void printDetails() {
    print("Street: $_street , City: $_city , ZipCode: $_zipCode");
  }
}

void main() {
  Address location = Address("street", "city", "zipCode");

  Employee p1 = Employee.mobileDeveloper("jonh", location, 1000, 1);
  Employee p2 = Employee.otherDeveloper("sin", location, 1000, 1);

  p1.printDetails();
  p2.printDetails();

  print(p2.computeSalary());
  print(p1.computeSalary());

  // var emp1 = Employee('Sokea', 40000);
  // emp1.printDetails();

  // var emp2 = Employee('Ronan', 45000);
  // emp2.printDetails();
}
