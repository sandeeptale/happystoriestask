import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/logout_bottom_sheet.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth/auth_bloc.dart';

const String kHeaderLogoUrl = 'https://hebbkx1anhila5yf.public.blob.vercel-storage.com/image-75wRXNXpalXXbw6fl1rmIJfiQAVxRq.png'; // header screenshot placeholder — replace with your logo
const String kLogoutImageUrl = 'https://hebbkx1anhila5yf.public.blob.vercel-storage.com/image-75wRXNXpalXXbw6fl1rmIJfiQAVxRq.png'; // placeholder image for logout button

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final searchCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    const double maxContentWidth = 600;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        toolbarHeight: 70.0,
        // -----------------------------
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
        title: Image.asset(
          'assets/images/ClipCuts.png',
          height: 32,
          fit: BoxFit.contain,
        ),
        centerTitle: true,
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: CircleAvatar(
              backgroundImage: const AssetImage('assets/images/leftprofileimage.png'),
              backgroundColor: Colors.white,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () async {
                final result = await showLogoutSheet(context);
                if (result == true && mounted) {
                  context.read<AuthBloc>().add(const AuthLogoutRequested());
                  Navigator.pushReplacementNamed(context, '/login');
                }
              },
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white.withOpacity(0.2),
                child: Image.asset(
                  'assets/images/logout.png',
                  width: 24,
                  height: 24,
                ),
              ),
            ),
          ),
        ],
      ),      body: LayoutBuilder(
        builder: (context, constraints) {
          final contentWidth = constraints.maxWidth.clamp(0, maxContentWidth).toDouble() == constraints.maxWidth
              ? constraints.maxWidth
              : maxContentWidth;
          final horizontal = width >= 768 ? 24.0 : 16.0;

          final query = searchCtrl.text.trim().toLowerCase();
          final items = _mockPets
              .where((p) =>
          query.isEmpty ||
              p.name.toLowerCase().contains(query) ||
              p.id.toLowerCase().contains(query))
              .toList();

          return Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: maxContentWidth),
              child: ListView(
                padding: EdgeInsets.fromLTRB(horizontal, 16, horizontal, 16),
                children: [
                  _buildSearchBar(),
                  const SizedBox(height: 16),
                  ...List.generate(items.length, (i) {
                    final p = items[i];
                    return _PetCard(
                      name: p.name,
                      id: p.id,
                      date: p.matingDate,
                      partner: p.partner,
                      pregnancy: p.pregnancy,
                      avatarColor: p.avatarColor,
                      avatarImage: p.avatarImage,
                      gender: p.gender,
                    );
                  }),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: searchCtrl,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          hintText: 'Search by name or pet ID',
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 15),
          filled: true,
          fillColor: Colors.white,

          suffixIcon: Padding(
            padding: const EdgeInsets.all(12),
            child: Image.asset(
              'assets/images/selectedimg.png',
              width: 20,
              height: 20,
              color: Colors.grey[400],
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }}

class _PetCard extends StatelessWidget {
  final String name;
  final String id;
  final String date;
  final String partner;
  final String pregnancy;
  final Color avatarColor;
  final String avatarImage;
  final String gender;

  const _PetCard({
    required this.name,
    required this.id,
    required this.date,
    required this.partner,
    required this.pregnancy,
    required this.avatarColor,
    required this.avatarImage,
    required this.gender,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isNarrow = constraints.maxWidth < 360;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 56,
                      height: 56,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: avatarColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: avatarColor.withOpacity(0.9),
                            width: 2,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            avatarImage,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFDEE5FF), // bg
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  gender,
                                  style: const TextStyle(
                                    color: Color(0xFF6B8CFF), // text
                                    fontWeight: FontWeight.w600,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'ID:$id',
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Divider(
                    height: 1,
                    color: Colors.grey[200],
                  ),
                ),
                if (isNarrow) ...[
                  _InfoRow(title: 'Mating date', value: date),
                  const SizedBox(height: 8),
                  _InfoRow(title: 'Breeding Partner', value: partner),
                  const SizedBox(height: 8),
                  _InfoRow(title: 'Pregnancy', value: pregnancy),
                ] else ...[
                  Row(
                    children: [
                      _InfoCol(title: 'Mating date', value: date),
                      _InfoCol(title: 'Breeding Partner', value: partner),
                      _InfoCol(title: 'Pregnancy', value: pregnancy),
                    ],
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String title;
  final String value;
  const _InfoRow({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 13,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _InfoCol extends StatelessWidget {
  final String title;
  final String value;

  const _InfoCol({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _Pet {
  final String name;
  final String id;
  final String matingDate;
  final String partner;
  final String pregnancy;
  final Color avatarColor;
  final String avatarImage;
  final String gender;

  const _Pet({
    required this.name,
    required this.id,
    required this.matingDate,
    required this.partner,
    required this.pregnancy,
    required this.avatarColor,
    required this.avatarImage,
    required this.gender,
  });
}

final List<_Pet> _mockPets = <_Pet>[
  _Pet(
    name: 'Charlie',
    id: 'A0001',
    matingDate: '12/12/23',
    partner: 'Emmy',
    pregnancy: 'Y',
    gender: 'Male',
    avatarColor: const Color(0xFFFFF1C2),
    avatarImage: 'https://picsum.photos/seed/dog1/200',
  ),
  _Pet(
    name: 'Oliver',
    id: 'A0002',
    matingDate: '12/12/23',
    partner: 'Emmy',
    pregnancy: 'Y',
    gender: 'Male',
    avatarColor: const Color(0xFFDBE3FF),
    avatarImage: 'https://picsum.photos/seed/dog2/200',
  ),
  _Pet(
    name: 'Cooper',
    id: 'A0003',
    matingDate: '12/12/23',
    partner: 'Emmy',
    pregnancy: 'Y',
    gender: 'Male',
    avatarColor: const Color(0xFFFFE1D2),
    avatarImage: 'https://picsum.photos/seed/dog3/200',
  ),
  _Pet(
    name: 'Milo',
    id: 'A0004',
    matingDate: '12/12/23',
    partner: 'Emmy',
    pregnancy: 'Y',
    gender: 'Male',
    avatarColor: const Color(0xFFCCF5F1),
    avatarImage: 'https://picsum.photos/seed/dog4/200',
  ),
  _Pet(
    name: 'Rocky',
    id: 'A0005',
    matingDate: '12/12/23',
    partner: 'Emmy',
    pregnancy: 'Y',
    gender: 'Male',
    avatarColor: const Color(0xFFFAD1E0),
    avatarImage: 'https://picsum.photos/seed/dog5/200',
  ),
];
