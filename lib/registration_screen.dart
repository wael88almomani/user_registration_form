import 'package:flutter/material.dart';
import 'profile_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  
  String _selectedGender = 'ذكر'; 
  String? _selectedCountry; 
  int? _selectedAge;

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  final List<String> _countries = [
    'الأردن',
    'السعودية',
    'مصر',
    'الإمارات',
    'قطر',
    'الكويت',
    'البحرين',
    'عُمان',
    'لبنان',
    'سوريا',
    'العراق',
    'اليمن',
    'فلسطين',
    'ليبيا',
    'الجزائر',
    'المغرب',
    'تونس',
    'السودان',
    'الصومال',
    'جيبوتي',
    'موريتانيا',
    'جزر القمر'
  ];

  final List<int> _ages =
      List.generate(83, (index) => index + 18); 

  final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String _formatPhoneNumber(String phone, String country) {
    if (country == 'الأردن' && phone.startsWith('07')) {
      return '+962${phone.substring(1)}';
    } else if (country == 'السعودية' && phone.startsWith('05')) {
      return '+966${phone.substring(1)}';
    } else if (country == 'مصر' && phone.startsWith('01')) {
      return '+20${phone.substring(1)}';
    }
    return phone;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {

      String formattedPhone = _formatPhoneNumber(
          _phoneController.text, _selectedCountry ?? 'الأردن');

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileScreen(
            name: _nameController.text,
            email: _emailController.text,
            phone: formattedPhone,
            gender: _selectedGender,
            country: _selectedCountry ?? 'لم يتم الاختيار',
            age: _selectedAge?.toString() ?? 'لم يتم الاختيار',
          ),
        ),
      );
    }
  }

  String? _validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'حقل رقم الهاتف مطلوب';
    }

    String cleanPhone = value.replaceAll(RegExp(r'[\s\-]'), '');

    if (_selectedCountry == 'الأردن') {
      if (!RegExp(r'^(07[7-9][0-9]{7})$').hasMatch(cleanPhone)) {
        return 'الرجاء إدخال رقم هاتف أردني صحيح\nمثال: 0791234567';
      }
    } else if (_selectedCountry == 'السعودية') {
      if (!RegExp(r'^(05[0-9]{8})$').hasMatch(cleanPhone)) {
        return 'الرجاء إدخال رقم هاتف سعودي صحيح\nمثال: 0551234567';
      }
    } else if (_selectedCountry == 'مصر') {
      if (!RegExp(r'^(01[0-9]{9})$').hasMatch(cleanPhone)) {
        return 'الرجاء إدخال رقم هاتف مصري صحيح\nمثال: 01012345678';
      }
    } else {

      if (!RegExp(r'^[0-9]{10,15}$').hasMatch(cleanPhone)) {
        return 'الرجاء إدخال رقم هاتف صحيح';
      }
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تسجيل مستخدم جديد'),
        centerTitle: true,
        backgroundColor: Colors.blue.shade800,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.person_add_alt_1,
                      size: 80,
                      color: Colors.blue,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'إنشاء حساب جديد',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'املأ جميع الحقول المطلوبة',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              _buildLabel('الاسم الكامل'),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  hintText: 'أدخل اسمك الثلاثي',
                  prefixIcon: Icon(Icons.person_outline, color: Colors.blue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'حقل الاسم مطلوب';
                  }
                  if (value.trim().split(' ').length < 2) {
                    return 'الرجاء إدخال الاسم الثلاثي';
                  }
                  return null;
                },
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 20),

              _buildLabel('البريد الإلكتروني'),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  hintText: 'example@email.com',
                  prefixIcon: Icon(Icons.email_outlined, color: Colors.blue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'حقل البريد الإلكتروني مطلوب';
                  }
                  if (!_emailRegex.hasMatch(value)) {
                    return 'الرجاء إدخال بريد إلكتروني صالح';
                  }
                  return null;
                },
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 20),

              _buildLabel('الدولة'),
              DropdownButtonFormField<String>(
                initialValue: _selectedCountry,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.flag, color: Colors.blue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: 'اختر دولتك',
                ),
                items: _countries.map((country) {
                  return DropdownMenuItem<String>(
                    value: country,
                    child: Text(country),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCountry = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء اختيار الدولة';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              _buildLabel('رقم الهاتف'),
              TextFormField(
                controller: _phoneController,
                decoration: InputDecoration(
                  hintText: _getPhoneHint(),
                  prefixIcon:
                      const Icon(Icons.phone_android, color: Colors.blue),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
                keyboardType: TextInputType.phone,
                validator: _validatePhoneNumber,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 20),

              _buildLabel('الجنس'),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [

                      _buildGenderSelectionTile(
                        gender: 'ذكر',
                        icon: Icons.male,
                        color: Colors.blue,
                      ),
                      const SizedBox(height: 10),

                      _buildGenderSelectionTile(
                        gender: 'أنثى',
                        icon: Icons.female,
                        color: Colors.pink,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              _buildLabel('العمر'),
              DropdownButtonFormField<int>(
                initialValue: _selectedAge,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.cake, color: Colors.blue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: 'اختر عمرك',
                ),
                items: _ages.map((age) {
                  return DropdownMenuItem<int>(
                    value: age,
                    child: Text('$age سنة'),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedAge = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'الرجاء اختيار العمر';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              _buildLabel('كلمة المرور'),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  hintText: 'أدخل كلمة مرور قوية',
                  prefixIcon:
                      const Icon(Icons.lock_outline, color: Colors.blue),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: Colors.blue,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
                obscureText: !_isPasswordVisible,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'حقل كلمة المرور مطلوب';
                  }
                  if (value.length < 8) {
                    return 'يجب أن تكون كلمة المرور 8 أحرف على الأقل';
                  }
                  return null;
                },
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 20),

              _buildLabel('تأكيد كلمة المرور'),
              TextFormField(
                controller: _confirmPasswordController,
                decoration: InputDecoration(
                  hintText: 'أعد إدخال كلمة المرور',
                  prefixIcon: const Icon(Icons.lock_reset, color: Colors.blue),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isConfirmPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: Colors.blue,
                    ),
                    onPressed: () {
                      setState(() {
                        _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                      });
                    },
                  ),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
                obscureText: !_isConfirmPasswordVisible,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'حقل تأكيد كلمة المرور مطلوب';
                  }
                  if (value != _passwordController.text) {
                    return 'كلمات المرور غير متطابقة';
                  }
                  return null;
                },
                onFieldSubmitted: (_) => _submitForm(),
              ),
              const SizedBox(height: 30),

              Row(
                children: [
                  const Icon(Icons.info_outline, color: Colors.blue, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          const TextSpan(
                            text: 'بالتسجيل فإنك توافق على ',
                            style: TextStyle(color: Colors.grey),
                          ),
                          TextSpan(
                            text: 'الشروط والأحكام',
                            style: TextStyle(
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const TextSpan(
                            text: ' و ',
                            style: TextStyle(color: Colors.grey),
                          ),
                          TextSpan(
                            text: 'سياسة الخصوصية',
                            style: TextStyle(
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                  ),
                  child: const Text(
                    'إنشاء الحساب',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Center(
                child: TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('سيتم توجيهك لصفحة تسجيل الدخول'),
                      ),
                    );
                  },
                  child: const Text(
                    'هل لديك حساب بالفعل؟ سجل الدخول',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, right: 4),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Colors.blue,
        ),
      ),
    );
  }

  Widget _buildGenderSelectionTile({
    required String gender,
    required IconData icon,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedGender = gender;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _selectedGender == gender
              ? color.withAlpha(30) 
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: _selectedGender == gender ? color : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              _selectedGender == gender
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: color,
            ),
            const SizedBox(width: 12),
            Icon(icon, color: color),
            const SizedBox(width: 8),
            Text(
              gender,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getPhoneHint() {
    if (_selectedCountry == 'الأردن') {
      return '0791234567';
    } else if (_selectedCountry == 'السعودية') {
      return '0551234567';
    } else if (_selectedCountry == 'مصر') {
      return '01012345678';
    } else if (_selectedCountry == 'الإمارات') {
      return '0501234567';
    } else if (_selectedCountry == 'قطر') {
      return '33123456';
    } else if (_selectedCountry == 'الكويت') {
      return '51234567';
    } else if (_selectedCountry == 'البحرين') {
      return '32123456';
    } else if (_selectedCountry == 'عُمان') {
      return '91234567';
    }
    return 'أدخل رقم الهاتف';
  }
}
