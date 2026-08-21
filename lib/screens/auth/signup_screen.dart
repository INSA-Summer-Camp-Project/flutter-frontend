import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/auth_card.dart';
import '../../widgets/role_selector.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  int _step = 1;
  bool _isLoading = false;
  
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  String? _gender;
  DateTime? _dob;
  String? _role;

  void _handleTelegramStep1() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _isLoading = false;
      _step = 2;
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _dob = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text('Join ServiceHub'),
        leading: _step == 2 
          ? IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => setState(() => _step = 1))
          : null,
      ),
      body: SafeArea(
        child: _step == 1 ? _buildStep1() : _buildStep2(),
      ),
    );
  }

  Widget _buildStep1() {
    return AuthCard(
      title: 'Join ServiceHub',
      subtitle: 'Professional & trustworthy service marketplace. Get started with Telegram.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton.icon(
            onPressed: _isLoading ? null : _handleTelegramStep1,
            icon: const Icon(Icons.telegram, size: 24),
            label: Text(_isLoading ? 'Connecting to Telegram...' : 'Sign up with Telegram'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF229ED9),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'We use Telegram for instant, passwordless authentication.',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          const Divider(),
          TextButton(
            onPressed: () => context.go('/login'),
            child: const Text('Already have an account? Log In'),
          ),
        ],
      ),
    );
  }

  Widget _buildStep2() {
    return AuthCard(
      title: 'Complete your profile',
      subtitle: 'Tell us a bit about yourself to personalize your experience.',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _firstNameController,
              decoration: const InputDecoration(labelText: 'First Name', border: OutlineInputBorder()),
              validator: (v) => (v == null || v.trim().length < 2) ? 'First name must be at least 2 characters long' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _lastNameController,
              decoration: const InputDecoration(labelText: 'Last Name', border: OutlineInputBorder()),
              validator: (v) => (v == null || v.trim().length < 2) ? 'Last name must be at least 2 characters long' : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _gender,
              decoration: const InputDecoration(labelText: 'Gender', border: OutlineInputBorder()),
              items: const [
                DropdownMenuItem(value: 'MALE', child: Text('Male')),
                DropdownMenuItem(value: 'FEMALE', child: Text('Female')),
              ],
              onChanged: (v) => setState(() => _gender = v),
              validator: (v) => v == null ? 'Please select a gender' : null,
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: _pickDate,
              child: InputDecorator(
                decoration: const InputDecoration(labelText: 'Date of Birth', border: OutlineInputBorder(), suffixIcon: Icon(Icons.calendar_today)),
                child: Text(
                  _dob == null ? 'Select your birth date' : '${_dob!.year}-${_dob!.month.toString().padLeft(2, '0')}-${_dob!.day.toString().padLeft(2, '0')}',
                  style: TextStyle(color: _dob == null ? Colors.grey[600] : Colors.black87),
                ),
              ),
            ),
            if (_dob == null)
              const Padding(
                padding: EdgeInsets.only(left: 12, top: 6),
                child: Text('Date of birth is required', style: TextStyle(color: Colors.red, fontSize: 12)),
              ),
            const SizedBox(height: 20),
            RoleSelector(
              selectedRole: _role,
              onRoleSelected: (r) => setState(() => _role = r),
            ),
            if (_role == null)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text('Please choose either Customer or Worker', style: TextStyle(color: Colors.red, fontSize: 12), textAlign: TextAlign.center),
              ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate() && _dob != null && _role != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Profile validation successful for ${_firstNameController.text}! Ready for backend registration.')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF229ED9),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Complete Profile', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
