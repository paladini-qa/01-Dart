// DEFINIÇÃO DE CLASSE COM PROPRIEDADES E MÉTODOS
class User {
  final String name;
  final int age;
  final bool active;
  
  // CONSTRUTOR PADRÃO COM PARÂMETROS NOMEADOS
  User({
    required this.name,
    required this.age,
    this.active = true,
  });
  
  // CONSTRUTOR NOMEADO
  User.guest() : name = 'Convidado', age = 18, active = false;
  
  // FACTORY CONSTRUCTOR PARA fromMap (DESSERIALIZAÇÃO)
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      name: map['name'] ?? '',
      age: map['age'] ?? 0,
      active: map['active'] ?? false,
    );
  }
  
  // MÉTODO PARA toMap (SERIALIZAÇÃO)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'age': age,
      'active': active,
    };
  }
  
  // MÉTODO DE INSTÂNCIA
  void displayInfo() {
    print('Usuário: $name, Idade: $age, Ativo: $active');
  }
}