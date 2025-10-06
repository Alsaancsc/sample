import 'package:flutter/material.dart';
import '../ui/shadows.dart';
import '../ui/widgets.dart';

class SimpleJobDetailPage extends StatelessWidget {
  static const String route = '/simple';
  const SimpleJobDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios_new_rounded),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const Spacer(),
                        const Icon(Icons.signal_cellular_alt_rounded, size: 18),
                        const SizedBox(width: 8),
                        const Icon(Icons.wifi, size: 18),
                        const SizedBox(width: 8),
                        const Icon(Icons.battery_full, size: 18),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Colors.black,
                          radius: 14,
                          child: Icon(Icons.check, color: Colors.white, size: 16),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Google Developers Group',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.verified, color: Colors.blue, size: 18),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'CodeSprint 2024',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Coimbatore, Tamil Nadu, India · 3 weeks ago · Over 100 people clicked apply',
                      style: TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: const [
                        TickChip(label: 'Online'),
                        SizedBox(width: 12),
                        TickChip(label: 'Full Time'),
                        Spacer(),
                        _HeartButton(),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: PillButton(
                            label: 'Apply Now',
                            onPressed: () {},
                            color: const Color(0xFFE7F8C6),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: borderRadiusPill(),
                            boxShadow: AppShadows.pill,
                          ),
                          padding: const EdgeInsets.all(12),
                          child: const Icon(Icons.chat_bubble_outline, size: 22),
                        )
                      ],
                    ),
                    const SectionTitle('About the job'),
                    ShadowCard(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: const [
                          _InfoGrid(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Description:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                    ),
                    ShadowCard(
                      child: const Text(
                        'Durante seu estágio, você pode aprimorar seu conhecimento e ganhar experiência profissional trabalhando em projetos de clientes. Esta função oferece uma oportunidade excepcional para construir um portfólio atraente, adquirir novas habilidades, obter insights sobre diversos setores e abraçar novos desafios para sua futura carreira.',
                        style: TextStyle(height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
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

class _InfoGrid extends StatelessWidget {
  const _InfoGrid();

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.9,
      ),
      children: const [
        InfoPill(title: 'Mode', value: 'Online'),
        InfoPill(title: 'Start Date', value: '2024-02-15'),
        InfoPill(title: 'End Date', value: '2024-02-17'),
        InfoPill(title: 'Prize', value: '20k/month'),
      ],
    );
  }
}
