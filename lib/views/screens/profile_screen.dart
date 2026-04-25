import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_routes.dart';
import '../../constants/app_text_styles.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../../viewmodels/profile_viewmodel.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/custom_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController    = TextEditingController();
  final _phoneController   = TextEditingController();
  final _addressController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final authVm = context.read<AuthViewModel>();
    final profileVm = context.read<ProfileViewModel>();
    if (authVm.currentUser != null && _nameController.text.isEmpty) {
      profileVm.loadUser(authVm.currentUser!);
      _nameController.text    = authVm.currentUser!.name;
      _phoneController.text   = authVm.currentUser!.phone ?? '';
      _addressController.text = authVm.currentUser!.address ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authVm    = context.watch<AuthViewModel>();
    final profileVm = context.watch<ProfileViewModel>();

    if (!authVm.isLoggedIn) {
      return _buildGuestView(context);
    }

    final user = profileVm.user ?? authVm.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Profile', style: AppTextStyles.heading3),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios, size: 18),
                onPressed: () => Navigator.pop(context),
              )
            : const SizedBox(),
        actions: [
          TextButton(
            onPressed: profileVm.toggleEdit,
            child: Text(
              profileVm.isEditing ? 'Cancel' : 'Edit',
              style: AppTextStyles.bodySmall
                  .copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // ── Avatar ──
            CircleAvatar(
              radius: 48,
              backgroundColor: AppColors.accentLight,
              child: Text(
                user != null && user.name.isNotEmpty
                    ? user.name[0].toUpperCase()
                    : 'U',
                style: AppTextStyles.heading1.copyWith(color: AppColors.accent),
              ),
            ),
            const SizedBox(height: 12),
            Text(user?.name ?? '', style: AppTextStyles.heading3),
            Text(user?.email ?? '', style: AppTextStyles.bodySmall),
            const SizedBox(height: 32),

            // ── Profile Fields ──
            _profileField(
              label: 'Full Name',
              value: user?.name ?? '',
              controller: _nameController,
              isEditing: profileVm.isEditing,
            ),
            const SizedBox(height: 16),
            _profileField(
              label: 'Email',
              value: user?.email ?? '',
              isEditing: false,
            ),
            const SizedBox(height: 16),
            _profileField(
              label: 'Phone',
              value: user?.phone ?? 'Not set',
              controller: _phoneController,
              isEditing: profileVm.isEditing,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            _profileField(
              label: 'Address',
              value: user?.address ?? 'Not set',
              controller: _addressController,
              isEditing: profileVm.isEditing,
              maxLines: 2,
            ),

            if (profileVm.isEditing) ...[
              const SizedBox(height: 28),
              CustomButton(
                label: 'Save Changes',
                isLoading: profileVm.isLoading,
                onPressed: () async {
                  await profileVm.updateProfile(
                    name: _nameController.text.trim(),
                    phone: _phoneController.text.trim(),
                    address: _addressController.text.trim(),
                  );
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Profile updated successfully'),
                        backgroundColor: AppColors.success,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                    );
                  }
                },
              ),
            ],

            const SizedBox(height: 40),

            // ── Menu Items ──
            _menuItem(
              icon: Icons.shopping_bag_outlined,
              label: 'My Orders',
              onTap: () {},
            ),
            _menuItem(
              icon: Icons.favorite_border,
              label: 'Wishlist',
              onTap: () {},
            ),
            _menuItem(
              icon: Icons.location_on_outlined,
              label: 'Saved Addresses',
              onTap: () {},
            ),
            _menuItem(
              icon: Icons.help_outline,
              label: 'Help & Support',
              onTap: () {},
            ),

            const SizedBox(height: 24),

            // ── Logout ──
            CustomButton(
              label: 'Logout',
              isOutlined: true,
              onPressed: () {
                _nameController.clear();
                _phoneController.clear();
                _addressController.clear();
                authVm.logout();
                profileVm.clear();
              },
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 3),
    );
  }

  Widget _buildGuestView(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Profile', style: AppTextStyles.heading3),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios, size: 18),
                onPressed: () => Navigator.pop(context),
              )
            : const SizedBox(),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 52,
              backgroundColor: AppColors.accentLight,
              child: Icon(Icons.person_outline,
                  size: 52, color: AppColors.accent),
            ),
            const SizedBox(height: 24),
            Text(
              'You\'re browsing as a guest',
              style: AppTextStyles.heading3,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              'Sign in to access your profile, orders, and more.',
              style: AppTextStyles.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            CustomButton(
              label: 'Sign In',
              onPressed: () => Navigator.pushNamed(context, AppRoutes.login),
            ),
            const SizedBox(height: 12),
            CustomButton(
              label: 'Create Account',
              isOutlined: true,
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.register),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 3),
    );
  }

  Widget _profileField({
    required String label,
    required String value,
    TextEditingController? controller,
    bool isEditing = false,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.label),
        const SizedBox(height: 8),
        isEditing && controller != null
            ? TextField(
                controller: controller,
                keyboardType: keyboardType,
                maxLines: maxLines,
                style: AppTextStyles.inputText,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.surface,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                        color: AppColors.primary, width: 1.5),
                  ),
                ),
              )
            : Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(10),
                  border:
                      Border.all(color: AppColors.border, width: 0.5),
                ),
                child: Text(value, style: AppTextStyles.body),
              ),
      ],
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border, width: 0.5),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppColors.textPrimary),
            const SizedBox(width: 14),
            Expanded(
                child: Text(label, style: AppTextStyles.body)),
            const Icon(Icons.arrow_forward_ios,
                size: 14, color: AppColors.textHint),
          ],
        ),
      ),
    );
  }
}
