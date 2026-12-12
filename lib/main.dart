import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const TecnoAtivosApp());
}

class AppColors {
  static const Color primaryBlue = Color(0xFF2F7ED8);
  static const Color darkBlue = Color(0xFF14478F);
  static const Color primaryOrange = Color(0xFFF77B25);
  static const Color snailCaramel = Color(0xFFD68952);
  static const Color background = Color(0xFFF2F4F8);
  static const Color cardSurface = Color(0xFFE6ECF3);
  static const Color textDark = Color(0xFF1E293B);
}

Color withAlphaRatio(Color color, double opacity) {
  return color.withAlpha((opacity.clamp(0.0, 1.0) * 255).round());
}

class TutorialQuestion {
  final String question;
  final String answer;

  const TutorialQuestion({required this.question, required this.answer});
}

class AppGuide {
  final String id;
  final String shortName;
  final String fullTitle;
  final Color badgeColor;
  final IconData icon;
  final String badgeText;
  final List<TutorialQuestion> questions;

  const AppGuide({
    required this.id,
    required this.shortName,
    required this.fullTitle,
    required this.badgeColor,
    required this.icon,
    required this.badgeText,
    required this.questions,
  });
}

const List<AppGuide> appGuidesData = [
  AppGuide(
    id: 'gov',
    shortName: 'GOV',
    fullTitle: 'APLICATIVO DO GOV:',
    badgeColor: Color(0xFF1351B4),
    icon: Icons.account_balance,
    badgeText: 'gov.br',
    questions: [
      TutorialQuestion(
        question: 'COMO CRIAR UMA CONTA NO GOV?',
        answer:
            '1. Baixe o aplicativo "gov.br" na loja do seu celular.\n'
            '2. Toque em "Entrar com gov.br".\n'
            '3. Digite o número do seu CPF e toque em "Continuar".\n'
            '4. Siga as instruções na tela para confirmar seus dados e criar uma senha segura.',
      ),
      TutorialQuestion(
        question: 'COMO AUMENTAR O NÍVEL DA MINHA CONTA?',
        answer:
            '1. Abra o app gov.br e entre com seu CPF e senha.\n'
            '2. Toque em "Aumentar nível" na tela inicial.\n'
            '3. Você pode subir para Prata ou Ouro fazendo o reconhecimento facial pelo celular ou validando pelos bancos credenciados.',
      ),
      TutorialQuestion(
        question: 'COMO ASSINAR DOCUMENTOS?',
        answer:
            '1. Acesse o portal assinador.iti.br ou a opção de assinatura no app.\n'
            '2. Envie o arquivo PDF que deseja assinar.\n'
            '3. Escolha o local da assinatura e confirme usando o código enviado ao seu celular (requer conta Prata ou Ouro).',
      ),
      TutorialQuestion(
        question: 'QUAIS SERVIÇOS O GOV OFERECE?',
        answer:
            'Com a conta gov.br você acessa o Meu INSS, Meu SUS Digital, Carteira de Trabalho Digital, CNH Digital, Prova de Vida e diversos serviços públicos em um só lugar.',
      ),
      TutorialQuestion(
        question: 'COMO RECUPERAR SENHA ESQUECIDA?',
        answer:
            '1. Na tela de login, digite seu CPF e toque em "Continuar".\n'
            '2. Toque em "Esqueci minha senha".\n'
            '3. Escolha receber um código por e-mail, SMS ou fazer reconhecimento facial para cadastrar uma nova senha.',
      ),
    ],
  ),
  AppGuide(
    id: 'sus',
    shortName: 'MEU SUS DIGITAL',
    fullTitle: 'APLICATIVO DO MEU SUS DIGITAL:',
    badgeColor: Color(0xFF005CA9),
    icon: Icons.local_hospital,
    badgeText: 'SUS',
    questions: [
      TutorialQuestion(
        question: 'O QUE É? O QUE OFERECE?',
        answer:
            'É o aplicativo oficial do Ministério da Saúde. Nele você acompanha seu histórico de vacinas, resultados de exames, medicamentos gratuitos e o Cartão Nacional de Saúde.',
      ),
      TutorialQuestion(
        question: 'COMO CRIAR UMA CONTA?',
        answer:
            'O acesso é feito diretamente usando o mesmo CPF e senha da sua conta gov.br. Basta tocar em "Entrar com gov.br" ao abrir o aplicativo.',
      ),
      TutorialQuestion(
        question: 'COMO CONSULTAR MAIS INFORMAÇÕES SOBRE MINHAS VACINAS?',
        answer:
            '1. Entre no Meu SUS Digital.\n'
            '2. Na tela inicial, toque no ícone "Vacinas".\n'
            '3. Lá aparecerão todas as doses registradas e você poderá baixar seu certificado de vacinação.',
      ),
      TutorialQuestion(
        question: 'COMO VISUALIZAR RESULTADOS DE EXAMES?',
        answer:
            '1. Acesse o aplicativo e toque na opção "Exames".\n'
            '2. Selecione o exame realizado na rede integrada para visualizar ou salvar o documento no celular.',
      ),
    ],
  ),
  AppGuide(
    id: 'inss',
    shortName: 'MEU INSS',
    fullTitle: 'APLICATIVO DO MEU INSS:',
    badgeColor: Color(0xFF1B5E20),
    icon: Icons.verified_user,
    badgeText: 'INSS',
    questions: [
      TutorialQuestion(
        question: 'VANTAGENS? O QUE OFERECE?',
        answer:
            'Permite consultar extrato de pagamento de aposentadoria ou pensão, agendar perícias, fazer prova de vida e pedir benefícios sem precisar sair de casa.',
      ),
      TutorialQuestion(
        question: 'COMO ACESSAR O APLICATIVO?',
        answer:
            '1. Abra o app "Meu INSS".\n'
            '2. Toque no botão azul "Entrar com gov.br".\n'
            '3. Digite seu CPF e sua senha do gov.br.',
      ),
      TutorialQuestion(
        question: 'COMO USAR OS RECURSOS?',
        answer:
            'Na tela principal, use a barra de pesquisa no topo (lupa) e escreva o que precisa, como "Extrato de Pagamento" ou "Agendar Perícia", e toque na opção desejada.',
      ),
      TutorialQuestion(
        question: 'COMO DAR ENTRADA NA APOSENTADORIA?',
        answer:
            '1. Entre no Meu INSS e toque em "Novo Pedido".\n'
            '2. Digite "Aposentadoria" na busca e escolha a modalidade adequada.\n'
            '3. Atualize seus dados de contato e anexe fotos legíveis dos documentos solicitados.',
      ),
      TutorialQuestion(
        question: 'QUERO ACOMPANHAR O ANDAMENTO DOS MEUS PEDIDOS',
        answer:
            '1. Na tela inicial do Meu INSS, toque em "Consultar Pedidos".\n'
            '2. Toque sobre o protocolo desejado para ver se está "Em análise", "Concluído" ou se precisa enviar algum documento.',
      ),
    ],
  ),
  AppGuide(
    id: 'ctps',
    shortName: 'CARTEIRA DE TRABALHO',
    fullTitle: 'APLICATIVO DA CARTEIRA DE TRABALHO DIGITAL:',
    badgeColor: Color(0xFF0D3B66),
    icon: Icons.badge,
    badgeText: 'CTPS',
    questions: [
      TutorialQuestion(
        question: 'INFORMAÇÕES SOBRE O APP',
        answer:
            'Substitui a antiga carteira de trabalho em papel. Mostra todos os seus contratos de trabalho registrados, salários e benefícios trabalhistas.',
      ),
      TutorialQuestion(
        question: 'COMO FAZER MINHA CARTEIRA DE TRABALHO DIGITAL?',
        answer:
            'Ela já é gerada automaticamente! Basta baixar o app "Carteira de Trabalho Digital" e entrar com o CPF e senha da sua conta gov.br.',
      ),
      TutorialQuestion(
        question: 'COMO CONSULTAR INFORMAÇÕES DO SEU SEGURO-DESEMPREGO?',
        answer:
            '1. Entre no aplicativo com sua conta gov.br.\n'
            '2. No menu inferior ou na tela inicial, toque em "Benefícios".\n'
            '3. Selecione "Seguro-Desemprego" para consultar parcelas, datas de pagamento ou fazer a solicitação.',
      ),
    ],
  ),
  AppGuide(
    id: 'youtube',
    shortName: 'YOUTUBE',
    fullTitle: 'APLICATIVO DO YOUTUBE:',
    badgeColor: Color(0xFFE52D27),
    icon: Icons.play_circle_fill,
    badgeText: 'YouTube',
    questions: [
      TutorialQuestion(
        question: 'O QUE É? O QUE OFERECE?',
        answer:
            'É uma plataforma gratuita de vídeos onde você pode assistir receitas, músicas, notícias, exercícios físicos, aulas e conteúdos educativos.',
      ),
      TutorialQuestion(
        question: 'COMO PESQUISAR VÍDEOS DO MEU INTERESSE?',
        answer:
            '1. Abra o YouTube e toque no ícone da lupa no canto superior direito.\n'
            '2. Digite o assunto desejado (ou toque no microfone para falar).\n'
            '3. Toque no vídeo escolhido para começar a assistir.',
      ),
      TutorialQuestion(
        question: 'COMO SALVAR VÍDEOS PARA ASSISTIR DEPOIS?',
        answer:
            'Abaixo do vídeo que está tocando, deslize os botões para o lado, toque em "Salvar" e marque a opção "Assistir mais tarde".',
      ),
      TutorialQuestion(
        question: 'COMO VER OS VÍDEOS QUE JÁ ASSISTI?',
        answer:
            '1. Toque na aba "Você" (canto inferior direito da tela).\n'
            '2. Na parte superior aparecerá a seção "Histórico" com todos os vídeos assistidos recentemente.',
      ),
    ],
  ),
  AppGuide(
    id: 'gmail',
    shortName: 'GMAIL',
    fullTitle: 'APLICATIVO DO GMAIL:',
    badgeColor: Color(0xFFD93025),
    icon: Icons.mail,
    badgeText: 'Gmail',
    questions: [
      TutorialQuestion(
        question: 'PARA QUE SERVE O GMAIL?',
        answer:
            'É um serviço gratuito de correio eletrônico (e-mail) usado para enviar e receber mensagens, comprovantes, fotos e documentos pela internet.',
      ),
      TutorialQuestion(
        question: 'COMO CRIAR UM NOVO EMAIL?',
        answer:
            '1. Abra o app Gmail e toque no botão "Escrever" (com ícone de lápis) no canto inferior direito.\n'
            '2. Em "Para", digite o e-mail de quem vai receber.\n'
            '3. Escreva o assunto, a mensagem e toque na seta azul no topo para enviar.',
      ),
      TutorialQuestion(
        question: 'COMO ENVIAR UM EMAIL COM DOCUMENTO ANEXADO?',
        answer:
            '1. Ao escrever um e-mail, toque no ícone de clipe de papel no topo da tela.\n'
            '2. Escolha "Anexar arquivo" e selecione a foto ou documento no seu celular.\n'
            '3. Depois toque em enviar.',
      ),
      TutorialQuestion(
        question: 'COMO RESPONDER A UM EMAIL RECEBIDO?',
        answer:
            '1. Abra a mensagem recebida tocando sobre ela.\n'
            '2. Role até o final da mensagem e toque no botão "Responder".\n'
            '3. Escreva sua resposta e toque na seta de envio.',
      ),
    ],
  ),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const TecnoAtivosApp();
  }
}

class TecnoAtivosApp extends StatefulWidget {
  const TecnoAtivosApp({super.key});

  @override
  State<TecnoAtivosApp> createState() => _TecnoAtivosAppState();
}

class _TecnoAtivosAppState extends State<TecnoAtivosApp> {
  double _fontScale = 1.0;

  void _changeFontScale(double delta) {
    setState(() {
      _fontScale = (_fontScale + delta).clamp(0.9, 1.35);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TecnoAtivos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryBlue,
          primary: AppColors.primaryBlue,
          secondary: AppColors.primaryOrange,
        ),
      ),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(_fontScale),
          ),
          child: child!,
        );
      },
      home: SplashScreen(
        onIncreaseFont: () => _changeFontScale(0.1),
        onDecreaseFont: () => _changeFontScale(-0.1),
      ),
    );
  }
}

class TecnoAtivosLogo extends StatelessWidget {
  final double size;

  const TecnoAtivosLogo({super.key, this.size = 180});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        'assets/logo.png',
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: AppColors.primaryBlue, width: 3),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Tecno',
                  style: TextStyle(
                    fontSize: size * 0.18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryOrange,
                    height: 1.0,
                  ),
                ),
                Text(
                  'ATIVOS',
                  style: TextStyle(
                    fontSize: size * 0.17,
                    fontWeight: FontWeight.w900,
                    color: AppColors.darkBlue,
                    height: 1.0,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  final VoidCallback onIncreaseFont;
  final VoidCallback onDecreaseFont;

  const SplashScreen({
    super.key,
    required this.onIncreaseFont,
    required this.onDecreaseFont,
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _progress = 0.0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 60), (timer) {
      setState(() {
        _progress += 0.04;
        if (_progress >= 1.0) {
          _progress = 1.0;
          timer.cancel();
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => LoginScreen(
                onIncreaseFont: widget.onIncreaseFont,
                onDecreaseFont: widget.onDecreaseFont,
              ),
            ),
          );
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const TecnoAtivosLogo(size: 250),
                const SizedBox(height: 56),
                Container(
                  width: 240,
                  height: 22,
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.darkBlue, width: 2),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: LinearProgressIndicator(
                      value: _progress,
                      backgroundColor: Colors.white,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.darkBlue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  final VoidCallback onIncreaseFont;
  final VoidCallback onDecreaseFont;

  const LoginScreen({
    super.key,
    required this.onIncreaseFont,
    required this.onDecreaseFont,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  void _goToHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => HomeScreen(
          userEmail: _emailController.text.trim().isEmpty
              ? 'Participante TecnoAtivos'
              : _emailController.text.trim(),
          onIncreaseFont: widget.onIncreaseFont,
          onDecreaseFont: widget.onDecreaseFont,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              const TecnoAtivosLogo(size: 130),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: withAlphaRatio(Colors.black, 0.1),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: withAlphaRatio(AppColors.darkBlue, 0.55),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'LOGIN',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: 84,
                      height: 84,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryOrange,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 56,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: const BoxDecoration(
                              color: Color(0xFFE2E8F0),
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(8),
                              ),
                            ),
                            child: const Icon(
                              Icons.mail,
                              color: AppColors.primaryOrange,
                            ),
                          ),
                          Expanded(
                            child: TextField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                hintText: 'e-mail',
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            child: Container(
                              width: 48,
                              height: 48,
                              decoration: const BoxDecoration(
                                color: Color(0xFFE2E8F0),
                                borderRadius: BorderRadius.horizontal(
                                  left: Radius.circular(8),
                                ),
                              ),
                              child: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: AppColors.primaryOrange,
                              ),
                            ),
                          ),
                          Expanded(
                            child: TextField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              decoration: const InputDecoration(
                                hintText: 'senha',
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: 170,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _goToHome,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryOrange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        child: const Text(
                          'ENTRAR',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Enviamos um link de recuperação para o seu e-mail!',
                            ),
                          ),
                        );
                      },
                      child: const Text.rich(
                        TextSpan(
                          text: 'Esqueceu ',
                          style: TextStyle(color: Colors.white, fontSize: 13),
                          children: [
                            TextSpan(
                              text: 'a senha?',
                              style: TextStyle(
                                color: Color(0xFFFFD1A9),
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'OUTRAS FORMAS DE ENTRAR',
                style: TextStyle(
                  color: AppColors.darkBlue,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: _goToHome,
                    icon: const Text(
                      'G',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                        color: Colors.red,
                      ),
                    ),
                    label: const Text(
                      'Google',
                      style: TextStyle(color: AppColors.textDark),
                    ),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton.icon(
                    onPressed: _goToHome,
                    icon: const Icon(Icons.facebook, color: Color(0xFF1877F2)),
                    label: const Text(
                      'Facebook',
                      style: TextStyle(color: AppColors.textDark),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TecnoTopBar extends StatelessWidget implements PreferredSizeWidget {
  final TextEditingController? searchController;
  final ValueChanged<String>? onSearchChanged;
  final VoidCallback? onMenuTap;
  final bool showBackButton;

  const TecnoTopBar({
    super.key,
    this.searchController,
    this.onSearchChanged,
    this.onMenuTap,
    this.showBackButton = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(68);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primaryBlue,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 6,
        bottom: 6,
        left: 12,
        right: 0,
      ),
      child: Row(
        children: [
          if (showBackButton)
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
            )
          else
            InkWell(
              onTap: onMenuTap,
              borderRadius: BorderRadius.circular(30),
              child: Container(
                width: 46,
                height: 46,
                decoration: const BoxDecoration(
                  color: AppColors.primaryOrange,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.list, color: Colors.white, size: 28),
              ),
            ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
              ),
              child: TextField(
                controller: searchController,
                onChanged: onSearchChanged,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  hintText: 'Pesquisar aplicativo ou dúvida...',
                  hintStyle: TextStyle(fontSize: 13),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 66,
            height: 56,
            color: Colors.white,
            padding: const EdgeInsets.all(4),
            child: const TecnoAtivosLogo(size: 48),
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final String userEmail;
  final VoidCallback onIncreaseFont;
  final VoidCallback onDecreaseFont;

  const HomeScreen({
    super.key,
    required this.userEmail,
    required this.onIncreaseFont,
    required this.onDecreaseFont,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();
  final PageController _carouselController = PageController();
  int _carouselIndex = 0;
  String _searchQuery = '';

var _wellnessReminders = [
  {
    'title': 'Já se exercitou',
    'highlight': 'hoje?',
    'icon': Icons.directions_walk,
    'color': AppColors.primaryBlue,
    'done': false,
  },
  {
    'title': 'Já bebeu água',
    'highlight': 'hoje?',
    'icon': Icons.water_drop,
    'color': const Color(0xFF0284C7),
    'done': false,
  },
  {
    'title': 'Já tomou os remédios',
    'highlight': 'hoje?',
    'icon': Icons.medication,
    'color': const Color(0xFF0D9488),
    'done': false,
  },
];

  @override
  Widget build(BuildContext context) {
    final filteredApps = appGuidesData.where((app) {
      if (_searchQuery.isEmpty) return true;
      final q = _searchQuery.toLowerCase();
      final matchesApp = app.shortName.toLowerCase().contains(q) ||
          app.fullTitle.toLowerCase().contains(q);
      final matchesQuestion = app.questions.any(
        (item) => item.question.toLowerCase().contains(q),
      );
      return matchesApp || matchesQuestion;
    }).toList();

    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildDrawer(context),
      appBar: TecnoTopBar(
        searchController: _searchController,
        onSearchChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
        onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
              decoration: BoxDecoration(
                color: AppColors.cardSurface,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  const Text(
                    'ESCOLHA E DESCUBRA MAIS:',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.darkBlue,
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (filteredApps.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'Nenhum aplicativo encontrado para essa busca.',
                        textAlign: TextAlign.center,
                      ),
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredApps.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 14,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.78,
                      ),
                      itemBuilder: (context, index) {
                        final app = filteredApps[index];
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => AppTutorialScreen(guide: app),
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 68,
                                height: 68,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: withAlphaRatio(Colors.black, 0.08),
                                      blurRadius: 6,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      app.icon,
                                      color: app.badgeColor,
                                      size: 28,
                                    ),
                                    Text(
                                      app.badgeText,
                                      style: TextStyle(
                                        color: app.badgeColor,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                app.shortName,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 225,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: withAlphaRatio(Colors.black, 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: _carouselController,
                      itemCount: _wellnessReminders.length,
                      onPageChanged: (index) {
                        setState(() {
                          _carouselIndex = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        final item = _wellnessReminders[index];
                        final bool isDone = item['done'] as bool;
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                item['title'] as String,
                                style: const TextStyle(
                                  fontSize: 21,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textDark,
                                ),
                              ),
                              Text(
                                item['highlight'] as String,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900,
                                  fontStyle: FontStyle.italic,
                                  color: AppColors.primaryBlue,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 26,
                                    backgroundColor: withAlphaRatio(
                                      item['color'] as Color,
                                      0.14,
                                    ),
                                    child: Icon(
                                      item['icon'] as IconData,
                                      size: 30,
                                      color: item['color'] as Color,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  ElevatedButton.icon(
                                    onPressed: () {
                                      setState(() {
                                        item['done'] = !isDone;
                                      });
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: isDone
                                          ? Colors.green
                                          : AppColors.primaryOrange,
                                      foregroundColor: Colors.white,
                                    ),
                                    icon: Icon(
                                      isDone
                                          ? Icons.check_circle
                                          : Icons.radio_button_unchecked,
                                    ),
                                    label: Text(
                                      isDone ? 'Feito hoje!' : 'Marcar feito',
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_wellnessReminders.length, (i) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _carouselIndex == i
                                ? AppColors.darkBlue
                                : withAlphaRatio(AppColors.darkBlue, 0.3),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  Icon(Icons.arrow_forward, color: AppColors.darkBlue),
                  SizedBox(width: 6),
                  Text(
                    'VOCÊ PODE SE INTERESSAR TAMBÉM',
                    style: TextStyle(
                      color: AppColors.darkBlue,
                      fontWeight: FontWeight.w800,
                      fontSize: 13.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'CLIQUE NO QUE GOSTAR:',
                style: TextStyle(
                  color: Colors.black54,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 10),
            InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const HealthWellnessScreen(),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(18),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardSurface,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.primaryBlue,
                      child: Icon(Icons.help_outline, color: Colors.white),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'COMO MANTER O INTESTINO SAUDÁVEL?',
                        style: TextStyle(
                          color: AppColors.darkBlue,
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Icon(Icons.chevron_right, color: AppColors.darkBlue),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.primaryBlue,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            const CircleAvatar(
              radius: 36,
              backgroundColor: AppColors.primaryOrange,
              child: Icon(Icons.person, size: 46, color: Colors.white),
            ),
            const SizedBox(height: 10),
            const Text(
              'MINHA CONTA',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              widget.userEmail,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
            const Divider(color: Colors.white30, height: 28),
            ExpansionTile(
              leading: const Icon(Icons.apps, color: Colors.white),
              title: const Text(
                'APLICATIVOS',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              iconColor: Colors.white,
              collapsedIconColor: Colors.white,
              children: appGuidesData.map((app) {
                return ListTile(
                  contentPadding: const EdgeInsets.only(left: 36, right: 16),
                  leading: Icon(app.icon, color: Colors.white, size: 20),
                  title: Text(
                    app.shortName,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => AppTutorialScreen(guide: app),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.white),
              title: const Text(
                'SAÚDE E BEM-ESTAR',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const HealthWellnessScreen(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.info, color: Colors.white),
              title: const Text(
                'SOBRE',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AboutScreen()),
                );
              },
            ),
            const Divider(color: Colors.white30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                children: [
                  const Icon(Icons.format_size, color: Colors.white),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'TAMANHO DA LETRA',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: widget.onDecreaseFont,
                    icon: const Icon(Icons.remove_circle, color: Colors.white),
                  ),
                  IconButton(
                    onPressed: widget.onIncreaseFont,
                    icon: const Icon(Icons.add_circle, color: Colors.white),
                  ),
                ],
              ),
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.white),
              title: const Text(
                'SAIR',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (_) => LoginScreen(
                      onIncreaseFont: widget.onIncreaseFont,
                      onDecreaseFont: widget.onDecreaseFont,
                    ),
                  ),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class AppTutorialScreen extends StatelessWidget {
  final AppGuide guide;

  const AppTutorialScreen({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TecnoTopBar(showBackButton: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
          decoration: BoxDecoration(
            color: AppColors.cardSurface,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              Text(
                guide.fullTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.darkBlue,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'O QUE QUER SABER HOJE?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.darkBlue,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: 76,
                height: 76,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(guide.icon, color: guide.badgeColor, size: 32),
                    Text(
                      guide.badgeText,
                      style: TextStyle(
                        color: guide.badgeColor,
                        fontWeight: FontWeight.w900,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ...guide.questions.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Theme(
                    data: Theme.of(context)
                        .copyWith(dividerColor: Colors.transparent),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue,
                        borderRadius: BorderRadius.circular(26),
                      ),
                      child: ExpansionTile(
                        leading: const Icon(
                          Icons.add_circle_outline,
                          color: AppColors.primaryOrange,
                          size: 28,
                        ),
                        title: Text(
                          item.question,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13.5,
                          ),
                        ),
                        iconColor: Colors.white,
                        collapsedIconColor: Colors.white,
                        children: [
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              item.answer,
                              style: const TextStyle(
                                color: AppColors.textDark,
                                fontSize: 14.5,
                                height: 1.45,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.primaryBlue,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                icon: const Icon(Icons.home_outlined),
                label: const Text(
                  'VOLTAR',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HealthWellnessScreen extends StatelessWidget {
  const HealthWellnessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final benefits = [
      'Fortalecimento do coração e melhora da circulação sanguínea.',
      'Controle da pressão arterial, do colesterol e do diabetes.',
      'Prevenção da obesidade e de doenças cardiovasculares.',
      'Melhora do funcionamento do sistema digestório e do intestino.',
      'Fortalecimento dos músculos e dos ossos.',
      'Melhora do equilíbrio, da mobilidade e da disposição.',
      'Redução do estresse e da ansiedade.',
      'Melhora do sono, do humor e da autoestima.',
    ];

    return Scaffold(
      appBar: const TecnoTopBar(showBackButton: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.cardSurface,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'SAÚDE E BEM-ESTAR',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.darkBlue,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Manter o corpo em movimento é essencial para ter mais saúde e qualidade de vida, independentemente da idade. A prática de atividades físicas ajuda a prevenir doenças, melhora o funcionamento do organismo e contribui para o bem-estar físico e mental.',
                style: TextStyle(fontSize: 15, height: 1.5),
              ),
              const SizedBox(height: 14),
              const Text(
                'Entre seus principais benefícios estão:',
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBlue,
                ),
              ),
              const SizedBox(height: 10),
              ...benefits.map(
                (b) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '• ',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryOrange,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          b,
                          style: const TextStyle(fontSize: 14.5, height: 1.4),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(height: 28),
              const Text(
                'Nunca é tarde para começar!',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryBlue,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Caminhar, dançar, andar de bicicleta, nadar ou fazer alongamentos são algumas maneiras simples de manter o corpo ativo. O importante é escolher uma atividade prazerosa e respeitar os próprios limites.\n\n'
                'Na terceira idade, movimentar-se é ainda mais importante, pois ajuda a preservar a autonomia, evitar quedas e facilitar as atividades do dia a dia.\n\n'
                'Além dos exercícios, manter uma alimentação equilibrada e beber água são cuidados fundamentais para a saúde.\n\n'
                'Movimentar-se é cuidar de si! Não importa a idade, o importante é continuar em movimento para viver com mais saúde, disposição e qualidade de vida.',
                style: TextStyle(fontSize: 15, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final teamMembers = ['RUTE S.S', 'ADRIANO', 'KAUANE W.', 'JOÃO ANTÔNIO'];

    return Scaffold(
      appBar: const TecnoTopBar(showBackButton: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.cardSurface,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'SOBRE O\nAPLICATIVO',
                      style: TextStyle(
                        color: AppColors.darkBlue,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  TecnoAtivosLogo(size: 85),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'O aplicativo foi desenvolvido como parte do projeto TecnoAtivos, em associação com a instituição Mãos Solidárias, com o objetivo de promover a inclusão digital e a autonomia tecnológica dos participantes. Para isso, reúne tutoriais e conteúdos explicativos sobre o uso de diferentes recursos dos smartphones, com destaque para aplicativos de serviços públicos, como Gov.br, Meu SUS Digital e Meu INSS, oferecendo orientações simples em um ambiente organizado e de fácil navegação.',
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 15, height: 1.5),
              ),
              const SizedBox(height: 22),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Equipe responsável:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBlue,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: teamMembers.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1.1,
                ),
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          backgroundColor: AppColors.primaryBlue,
                          child: Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 34,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          teamMembers[index],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: AppColors.textDark,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}