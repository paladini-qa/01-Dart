// Mini-desafio: Transformar uma lista de mapas em modelos de usuários 
// e filtrar apenas os usuários ativos com idade superior a 18 anos.

// Dados de entrada
List<Map<String, dynamic>> usersData = [
  {'name': 'Ana', 'age': 25, 'active': true},
  {'name': 'João', 'age': 17, 'active': true},
  {'name': 'Maria', 'age': 30, 'active': false},
  {'name': 'Pedro', 'age': 22, 'active': true},
];

// 1. Definir a classe User
class User {
  final String name;
  final int age;
  final bool active;

  User({required this.name, required this.age, required this.active});

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      name: map['name'] ?? "",
      age: map['age'] ?? 0,
      active: map['active'] ?? false,
    );
  }

  @override
  String toString() {
    return 'User(name: $name, age: $age, active: $active)';
  }
}

// 2. Processar e filtrar dados
void main() {
  print('=== MINI-DESAFIO: FILTRAGEM DE USUÁRIOS ===\n');
  
  // Exibir dados originais
  print('Dados originais:');
  for (var userData in usersData) {
    print('  $userData');
  }
  
  print('\n--- PROCESSAMENTO ---');
  
  // Converter mapas em objetos User
  List<User> users = usersData.map((data) => User.fromMap(data)).toList();
  print('Usuários convertidos:');
  for (var user in users) {
    print('  $user');
  }

  // Filtrar usuários ativos e maiores de 18
  List<User> filteredUsers = users.where((user) => user.active && user.age > 18).toList();
  print('\nUsuários filtrados (ativos e > 18 anos):');
  for (var user in filteredUsers) {
    print('  $user');
  }

  // Exibir apenas os nomes
  List<String> names = filteredUsers.map((user) => user.name).toList();
  print('\nNomes dos usuários válidos: $names');
  
  // Resultado esperado: [Ana, Pedro]
  print('\nResultado esperado: [Ana, Pedro]');
  print('Ana: 25 anos, ativa ✓');
  print('João: 17 anos, ativo ✗ (menor de 18)');
  print('Maria: 30 anos, inativa ✗ (inativa)');
  print('Pedro: 22 anos, ativo ✓');
}
