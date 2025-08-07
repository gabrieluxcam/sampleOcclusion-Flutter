import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_uxcam/flutter_uxcam.dart';
import '../utils/uxcam_debug_logger.dart';

class PassphraseScreen extends StatefulWidget {
  const PassphraseScreen({super.key});

  @override
  State<PassphraseScreen> createState() => _PassphraseScreenState();
}

class _PassphraseScreenState extends State<PassphraseScreen>
    with SingleTickerProviderStateMixin {
  bool _isPassphraseVisible = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final String _passphrase =
      'abandon ability able about above absent absorb abstract absurd abuse access accident';

  @override
  void initState() {
    super.initState();
    
    UXCamDebugLogger.logSecurityEvent(
      'Passphrase screen initialized',
      details: 'Ultra-sensitive crypto wallet seed phrase screen loaded',
    );
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // Apply screen-level security - blur handled by UXCam configuration
    WidgetsBinding.instance.addPostFrameCallback((_) {
      UXCamDebugLogger.logOcclusion('Screen Blur', 'Security Tab (Passphrase Screen)');
    });
  }

  @override
  void dispose() {
    UXCamDebugLogger.logSecurityEvent(
      'Passphrase screen disposed', 
      details: 'User exited ultra-sensitive crypto wallet seed phrase screen'
    );
    _animationController.dispose();
    super.dispose();
  }

  void _togglePassphrase() {
    setState(() {
      _isPassphraseVisible = !_isPassphraseVisible;
    });

    if (_isPassphraseVisible) {
      _animationController.forward();
      // Cancel current session when passphrase is revealed for security
      FlutterUxcam.cancelCurrentSession();
      UXCamDebugLogger.logSecurityEvent(
        'PASSPHRASE REVEALED', 
        details: 'Session canceled for security - ultra-sensitive seed phrase exposed'
      );
      UXCamDebugLogger.logSessionEvent(
        'Session Canceled', 
        reason: 'Passphrase visibility triggered security protocol'
      );
    } else {
      _animationController.reverse();
      UXCamDebugLogger.logSecurityEvent('PASSPHRASE HIDDEN');
    }
  }

  void _copyPassphrase() {
    Clipboard.setData(ClipboardData(text: _passphrase));
    UXCamDebugLogger.logSecurityEvent(
      'PASSPHRASE COPIED', 
      details: 'Ultra-sensitive seed phrase copied to system clipboard'
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Passphrase copied to clipboard!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Security'),
        backgroundColor: const Color(0xFF1A1A2E),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Security Status Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.green.withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.security,
                            color: Colors.green,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Wallet Secured',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              'Your wallet is protected',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Passphrase Section
              const Text(
                'Recovery Passphrase',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Your 12-word recovery passphrase is the master key to your wallet. Keep it safe and never share it with anyone.',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 16),

              // Warning Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange.withOpacity(0.3)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning, color: Colors.orange, size: 20),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Never share your passphrase. Anyone with access to it can control your wallet.',
                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Show Passphrase Button
              Center(
                child: ElevatedButton.icon(
                  onPressed: _togglePassphrase,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        _isPassphraseVisible
                            ? Colors.red
                            : const Color(0xFF00D4FF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: Icon(
                    _isPassphraseVisible
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  label: Text(
                    _isPassphraseVisible
                        ? 'Hide Passphrase'
                        : 'Show Passphrase',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Passphrase Display Widget
              AnimatedBuilder(
                animation: _fadeAnimation,
                builder: (context, child) {
                  return Opacity(
                    opacity: _fadeAnimation.value,
                    child: Visibility(
                      visible: _isPassphraseVisible,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A2E),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(0xFF00D4FF).withOpacity(0.3),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF00D4FF).withOpacity(0.1),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            const Row(
                              children: [
                                Icon(
                                  Icons.key,
                                  color: Color(0xFF00D4FF),
                                  size: 20,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Your Recovery Passphrase',
                                  style: TextStyle(
                                    color: Color(0xFF00D4FF),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Passphrase Display
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0F3460),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.1),
                                ),
                              ),
                              child: Column(
                                children: [
                                  const Icon(
                                    Icons.vpn_key,
                                    color: Color(0xFF00D4FF),
                                    size: 32,
                                  ),
                                  const SizedBox(height: 16),
                                  SelectableText(
                                    _passphrase,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1.2,
                                      height: 1.5,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Copy Button
                            OutlinedButton.icon(
                              onPressed: _copyPassphrase,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFF00D4FF),
                                side: const BorderSide(
                                  color: Color(0xFF00D4FF),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              icon: const Icon(Icons.copy, size: 16),
                              label: const Text(
                                'Copy to Clipboard',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),

              if (_isPassphraseVisible) ...[
                const SizedBox(height: 24),
                // Additional Security Tips
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A2E),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Security Tips',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 12),
                      _SecurityTip(
                        icon: Icons.edit_note,
                        text: 'Write down your passphrase on paper',
                      ),
                      SizedBox(height: 8),
                      _SecurityTip(
                        icon: Icons.lock,
                        text: 'Store it in a secure location',
                      ),
                      SizedBox(height: 8),
                      _SecurityTip(
                        icon: Icons.phone_disabled,
                        text: 'Never store it digitally or online',
                      ),
                      SizedBox(height: 8),
                      _SecurityTip(
                        icon: Icons.visibility_off,
                        text: 'Hide your screen from others when viewing',
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SecurityTip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _SecurityTip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF00D4FF), size: 16),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ),
      ],
    );
  }
}
