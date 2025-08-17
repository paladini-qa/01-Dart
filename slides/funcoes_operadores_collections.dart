void main() {
  // === FUNÇÕES ===
  
  // 1. Função com parâmetros posicionais
  void printInfo(String nome, int idade) {
    print('$nome tem $idade anos');
  }
  
  // 2. Função com parâmetros nomeados
  void cadastrar({
    required String nome,
    int? idade,
    String? email
  }) {
    // código aqui
    print('Cadastrando: $nome');
  }
  
  // 3. Arrow functions
  int soma(int a, int b) => a + b;
  
  // === COLEÇÕES E OPERADORES ===
  
  // 1. Coleções
  List<String> nomes = ['Ana', 'João'];
  Map<String, dynamic> usuario = {
    'nome': 'Maria',
    'idade': 30
  };
  
  // 2. Operadores úteis
  String? nome = usuario['nome'];
  String nomeOuVazio = nome ?? ''; // Null coalescing
  
  String? texto;
  int tamanho = texto?.length ?? 0; // Null aware
  
  // 3. Spread operator
  List<int> lista1 = [1, 2];
  List<int> lista2 = [3, ...lista1]; // [3, 1, 2]
  
  // Testando os exemplos
  printInfo('João', 25);
  cadastrar(nome: 'Ana');
  print('Soma: ${soma(5, 3)}');
  print('Nomes: $nomes');
  print('Usuário: $usuario');
  print('Nome ou vazio: $nomeOuVazio');
  print('Tamanho: $tamanho');
  print('Lista 2: $lista2');
}
