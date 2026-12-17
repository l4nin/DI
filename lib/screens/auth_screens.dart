import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Pantalla de bienvenida con la identidad visual principal de GameZone.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.onContinue});
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const _BrandHeader(),
          const SizedBox(height: 28),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset('assets/images/controller.jpg', height: 220, fit: BoxFit.cover),
          ),
          const SizedBox(height: 28),
          const Text('Tu próximo juego\nfavorito te espera', textAlign: TextAlign.center,
            style: TextStyle(fontSize: 29, height: 1.08, fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          const Text('Descubre nuevos mundos. Guarda tus favoritos. Encuentra a tu equipo.',
            textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted, height: 1.5)),
          const SizedBox(height: 28),
          _PrimaryButton(text: 'Comenzar', onPressed: onContinue),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => Navigator.push(context, MaterialPageRoute(
              builder: (_) => RegisterScreen(onSuccess: onContinue))),
            icon: const Icon(Icons.mail_outline), label: const Text('Registrarse con correo electrónico'),
            style: OutlinedButton.styleFrom(foregroundColor: AppColors.text, side: const BorderSide(color: AppColors.surfaceLight), padding: const EdgeInsets.symmetric(vertical: 15)),
          ),
          const SizedBox(height: 22),
          Center(child: Wrap(alignment: WrapAlignment.center, children: [
            const Text('¿Ya tienes cuenta? ', style: TextStyle(color: AppColors.muted)),
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(
                builder: (_) => LoginScreen(onSuccess: onContinue))),
              child: const Text('Iniciar sesión', style: TextStyle(color: AppColors.primaryLight, fontWeight: FontWeight.bold)),
            ),
          ])),
          const SizedBox(height: 18),
          const Text('Al continuar, aceptas nuestros Términos de uso y la Política de privacidad.',
            textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted, fontSize: 10)),
        ]),
      )),
    );
  }
}

/// Formulario de acceso de demostración; no conecta con un servidor externo.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.onSuccess});
  final VoidCallback onSuccess;
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() { _email.dispose(); _password.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => _AuthScaffold(
    title: 'Vuelve a la partida', subtitle: 'Tus juegos, tu biblioteca y tu equipo. Todo te espera en GameZone.',
    children: [
      Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const _FieldLabel('Correo electrónico'),
        TextFormField(controller: _email, keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(hintText: 'tu@correo.com', prefixIcon: Icon(Icons.mail_outline)),
          validator: (value) => value == null || !value.contains('@') ? 'Introduce un correo válido' : null),
        const SizedBox(height: 16),
        const _FieldLabel('Contraseña'),
        TextFormField(controller: _password, obscureText: _hidePassword,
          decoration: InputDecoration(hintText: 'Introduce tu contraseña', prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(onPressed: () => setState(() => _hidePassword = !_hidePassword), icon: Icon(_hidePassword ? Icons.visibility_off : Icons.visibility))),
          validator: (value) => value == null || value.length < 6 ? 'Mínimo 6 caracteres' : null),
        const SizedBox(height: 22),
        _PrimaryButton(text: 'Iniciar sesión', onPressed: () {
          if (_formKey.currentState!.validate()) widget.onSuccess();
        }),
      ])),
    ],
  );
}

/// Formulario de alta con validación, selector de plataforma y aceptación legal.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, required this.onSuccess});
  final VoidCallback onSuccess;
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _alias = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  String _platform = 'PC';
  bool _acceptedTerms = false;

  @override
  void dispose() { _alias.dispose(); _email.dispose(); _password.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => _AuthScaffold(
    title: 'Crea tu cuenta', subtitle: 'Tu próximo nivel empieza aquí.',
    children: [Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const _FieldLabel('Alias'),
      TextFormField(controller: _alias, decoration: const InputDecoration(hintText: 'Tu nombre de jugador', prefixIcon: Icon(Icons.person_outline)), validator: _required),
      const SizedBox(height: 13),
      const _FieldLabel('Correo electrónico'),
      TextFormField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(hintText: 'tu@correo.com', prefixIcon: Icon(Icons.mail_outline)), validator: (v) => v == null || !v.contains('@') ? 'Correo no válido' : null),
      const SizedBox(height: 13),
      const _FieldLabel('Contraseña'),
      TextFormField(controller: _password, obscureText: true, decoration: const InputDecoration(hintText: 'Crea una contraseña', prefixIcon: Icon(Icons.lock_outline)), validator: (v) => v == null || v.length < 8 ? 'Utiliza al menos 8 caracteres' : null),
      const SizedBox(height: 13),
      const _FieldLabel('Plataforma principal'),
      DropdownButtonFormField<String>(value: _platform, decoration: const InputDecoration(prefixIcon: Icon(Icons.sports_esports)), items: ['PC', 'PlayStation', 'Xbox', 'Nintendo Switch', 'Varias', 'Sin preferencia'].map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(), onChanged: (v) => setState(() => _platform = v ?? 'PC')),
      const SizedBox(height: 8),
      CheckboxListTile(contentPadding: EdgeInsets.zero, value: _acceptedTerms, onChanged: (v) => setState(() => _acceptedTerms = v ?? false), controlAffinity: ListTileControlAffinity.leading, title: const Text('Acepto los Términos de uso y la Política de privacidad.', style: TextStyle(fontSize: 12))),
      const SizedBox(height: 12),
      _PrimaryButton(text: 'Crear cuenta', onPressed: () {
        if (_formKey.currentState!.validate() && _acceptedTerms) {
          widget.onSuccess();
        } else if (!_acceptedTerms) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Debes aceptar los términos para continuar.')));
        }
      }),
    ]))],
  );

  String? _required(String? value) => value == null || value.trim().isEmpty ? 'Este campo es obligatorio' : null;
}

class _AuthScaffold extends StatelessWidget {
  const _AuthScaffold({required this.title, required this.subtitle, required this.children});
  final String title; final String subtitle; final List<Widget> children;
  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Align(alignment: Alignment.centerLeft, child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back))),
      const _BrandHeader(), const SizedBox(height: 25),
      ClipRRect(borderRadius: BorderRadius.circular(20), child: Image.asset('assets/images/controller.jpg', height: 145, fit: BoxFit.cover)),
      const SizedBox(height: 24), Text(title, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
      const SizedBox(height: 7), Text(subtitle, style: const TextStyle(color: AppColors.muted)),
      const SizedBox(height: 24), ...children,
    ]),
  )));
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader();
  @override
  Widget build(BuildContext context) => const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
    DecoratedBox(decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.all(Radius.circular(9))), child: Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), child: Text('GZ', style: TextStyle(fontWeight: FontWeight.w900)))),
    SizedBox(width: 9), Text('GameZone', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, letterSpacing: 1)),
  ]);
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text); final String text;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 7), child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)));
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.text, required this.onPressed});
  final String text; final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => SizedBox(height: 50, child: FilledButton(
    onPressed: onPressed,
    style: FilledButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text(text, style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(width: 9), const Icon(Icons.arrow_forward)]),
  ));
}
