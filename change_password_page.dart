import 'package:flutter/material.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _showCurrent = false;
  bool _showNew = false;
  bool _showConfirm = false;
  bool _submitted = false;

  bool get _hasLen => _newController.text.length >= 8;
  bool get _hasUpper => _newController.text.contains(RegExp(r'[A-Z]'));
  bool get _hasNum => _newController.text.contains(RegExp(r'[0-9]'));
  bool get _hasSym => _newController.text.contains(RegExp(r'[^A-Za-z0-9]'));

  int get _strengthScore => [_hasLen, _hasUpper, _hasNum, _hasSym].where((e) => e).length;

  Color get _strengthColor {
    switch (_strengthScore) {
      case 1: return const Color(0xFFE24B4A);
      case 2: return const Color(0xFFEF9F27);
      case 3: return const Color(0xFFBA7517);
      case 4: return const Color(0xFF3B6D11);
      default: return const Color(0xFFE0E0E0);
    }
  }

  String get _strengthLabel {
    switch (_strengthScore) {
      case 1: return 'Weak';
      case 2: return 'Fair';
      case 3: return 'Good';
      case 4: return 'Strong';
      default: return '';
    }
  }

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      setState(() => _submitted = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          color: Colors.black87,
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Change Password',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: Colors.black87),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(color: const Color(0xFFE0E0E0), height: 0.5),
        ),
      ),
      body: _submitted ? _buildSuccess() : _buildForm(),
    );
  }

  Widget _buildForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero
            Center(
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F1FB),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(Icons.lock_outline_rounded, color: Color(0xFF185FA5), size: 28),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Create a new password',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Your new password must be different\nfrom your previous password.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Color(0xFF888888), height: 1.5),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),

            // Current password
            _buildLabel('Current password'),
            const SizedBox(height: 6),
            TextFormField(
              controller: _currentController,
              obscureText: !_showCurrent,
              decoration: _inputDecoration(
                'Enter current password',
                suffixIcon: IconButton(
                  icon: Icon(
                    _showCurrent ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    size: 20,
                    color: const Color(0xFF888888),
                  ),
                  onPressed: () => setState(() => _showCurrent = !_showCurrent),
                ),
              ),
              validator: (v) => v == null || v.trim().isEmpty ? 'Please enter your current password' : null,
            ),
            const SizedBox(height: 16),

            // New password
            _buildLabel('New password'),
            const SizedBox(height: 6),
            TextFormField(
              controller: _newController,
              obscureText: !_showNew,
              onChanged: (_) => setState(() {}),
              decoration: _inputDecoration(
                'Enter new password',
                suffixIcon: IconButton(
                  icon: Icon(
                    _showNew ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    size: 20,
                    color: const Color(0xFF888888),
                  ),
                  onPressed: () => setState(() => _showNew = !_showNew),
                ),
              ),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Please enter a new password';
                if (v.length < 8) return 'Password must be at least 8 characters';
                return null;
              },
            ),

            // Strength bar
            if (_newController.text.isNotEmpty) ...[
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: _strengthScore / 4,
                  minHeight: 4,
                  backgroundColor: const Color(0xFFE0E0E0),
                  valueColor: AlwaysStoppedAnimation<Color>(_strengthColor),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                _strengthLabel,
                style: TextStyle(fontSize: 11, color: _strengthColor, fontWeight: FontWeight.w500),
              ),
            ],

            // Rules
            const SizedBox(height: 10),
            _buildRule('At least 8 characters', _hasLen),
            const SizedBox(height: 5),
            _buildRule('One uppercase letter', _hasUpper),
            const SizedBox(height: 5),
            _buildRule('One number', _hasNum),
            const SizedBox(height: 5),
            _buildRule('One special character', _hasSym),
            const SizedBox(height: 16),

            // Confirm password
            _buildLabel('Confirm new password'),
            const SizedBox(height: 6),
            TextFormField(
              controller: _confirmController,
              obscureText: !_showConfirm,
              onChanged: (_) => setState(() {}),
              decoration: _inputDecoration(
                'Re-enter new password',
                suffixIcon: IconButton(
                  icon: Icon(
                    _showConfirm ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    size: 20,
                    color: const Color(0xFF888888),
                  ),
                  onPressed: () => setState(() => _showConfirm = !_showConfirm),
                ),
              ),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Please confirm your new password';
                if (v != _newController.text) return 'Passwords do not match';
                return null;
              },
            ),
            const SizedBox(height: 24),

            // Submit button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.lock_rounded, size: 18),
                label: const Text(
                  'Update Password',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF185FA5),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccess() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: Color(0xFFEAF3DE),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle_outline_rounded, color: Color(0xFF3B6D11), size: 36),
            ),
            const SizedBox(height: 20),
            const Text(
              'Password updated!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.black87),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your password has been changed successfully. Use your new password next time you log in.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Color(0xFF888888), height: 1.6),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  side: const BorderSide(color: Color(0xFFE0E0E0), width: 0.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Back to Settings', style: TextStyle(fontSize: 15, color: Colors.black87)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF666666), letterSpacing: 0.2),
    );
  }

  Widget _buildRule(String label, bool passed) {
    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: passed ? const Color(0xFFEAF3DE) : Colors.transparent,
            border: Border.all(
              color: passed ? const Color(0xFF3B6D11) : const Color(0xFFCCCCCC),
              width: 1,
            ),
          ),
          child: passed
              ? const Icon(Icons.check_rounded, size: 10, color: Color(0xFF3B6D11))
              : null,
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: passed ? Colors.black87 : const Color(0xFF888888),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String hint, {Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      filled: true,
      fillColor: Colors.white,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF185FA5), width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE24B4A), width: 0.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE24B4A), width: 1),
      ),
    );
  }
}
