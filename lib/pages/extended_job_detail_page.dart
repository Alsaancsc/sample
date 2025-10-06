import 'package:flutter/material.dart';
import '../ui/shadows.dart';
import '../ui/widgets.dart';

class ExtendedJobDetailPage extends StatelessWidget {
  static const String route = '/extended';
  const ExtendedJobDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  onPressed: () => Navigator.pop(context),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE8A6),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: AppShadows.smallCard,
                  ),
                  child: const Text(
                    'In House',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: const [
                CircleAvatar(radius: 14, backgroundColor: Colors.black),
                SizedBox(width: 8),
                Text('Lumel Technologies', style: TextStyle(fontWeight: FontWeight.w700)),
                SizedBox(width: 4),
                Icon(Icons.verified, color: Colors.blue, size: 18),
              ],
            ),
            const SizedBox(height: 6),
            const Text('UI/UX Designer', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            const Text('Coimbatore, Tamil Nadu, India · 3 weeks ago · Over 100 people clicked apply', style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 12),
            Row(
              children: const [
                TickChip(label: 'On-site'),
                SizedBox(width: 8),
                TickChip(label: 'Full Time'),
                SizedBox(width: 8),
                _HeartButton(),
                SizedBox(width: 8),
                _ChatButton(),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: PillButton(
                    label: 'Apply Now',
                    onPressed: () {},
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: borderRadiusPill(),
                    boxShadow: AppShadows.pill,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text('No. of', style: TextStyle(fontSize: 12)),
                      SizedBox(height: 2),
                      Text('Openings', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                      SizedBox(height: 4),
                      Text('20', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
              ],
            ),
            const SectionTitle('About the job'),
            ShadowCard(
              padding: const EdgeInsets.all(16),
              child: GridView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.8,
                ),
                children: const [
                  InfoPill(title: 'Job Type', value: 'Full Time'),
                  InfoPill(title: 'Duration', value: '2month'),
                  InfoPill(title: 'Mode', value: 'Online'),
                  InfoPill(title: 'Stipend', value: '20k/month'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const _SkillsSection(),
            const SizedBox(height: 16),
            const SectionTitle('Roles and Responsibility:'),
            const _LongTextCard(),
            const SizedBox(height: 16),
            const SectionTitle('Perks:'),
            const _PerksSection(),
            const SizedBox(height: 16),
            const SectionTitle('Details :'),
            const _LongTextCard(),
            const SizedBox(height: 16),
            const SectionTitle('About Lumel Technologies :'),
            const _LongTextCard(),
          ],
        ),
      ),
    );
  }
}

class _HeartButton extends StatelessWidget {
  const _HeartButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFD4E6),
        borderRadius: BorderRadius.circular(12),
        boxShadow: AppShadows.smallCard,
      ),
      padding: const EdgeInsets.all(10),
      child: const Icon(Icons.favorite, color: Colors.pink, size: 22),
    );
  }
}

class _ChatButton extends StatelessWidget {
  const _ChatButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: AppShadows.smallCard,
      ),
      padding: const EdgeInsets.all(10),
      child: const Icon(Icons.chat_bubble_outline, size: 22),
    );
  }
}

class _SkillsSection extends StatelessWidget {
  const _SkillsSection();

  @override
  Widget build(BuildContext context) {
    Widget chip(String text) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: borderRadiusPill(),
            boxShadow: AppShadows.smallCard,
          ),
          child: Text(text, style: const TextStyle(color: Color(0xFF2E68FF), fontWeight: FontWeight.w800)),
        );

    return ShadowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Skills:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              chip('ADOBE'),
              chip('FIGMA'),
              chip('CANVA'),
              chip('ADOBE'),
              chip('FIGMA'),
              chip('CANVA'),
              chip('ADOBE'),
              chip('FIGMA'),
            ],
          ),
        ],
      ),
    );
  }
}

class _LongTextCard extends StatelessWidget {
  const _LongTextCard();

  @override
  Widget build(BuildContext context) {
    return ShadowCard(
      child: const Text(
        'Durante seu estágio, você pode aprimorar seu conhecimento e ganhar experiência profissional trabalhando em projetos de clientes. Esta função oferece uma oportunidade excepcional para construir um portfólio atraente, adquirir novas habilidades, obter insights sobre diversos setores e abraçar novos desafios para sua futura carreira.',
        style: TextStyle(height: 1.5),
      ),
    );
  }
}
