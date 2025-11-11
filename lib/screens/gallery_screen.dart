import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_card.dart';
import '../widgets/custom_avatar.dart';
import '../widgets/custom_badge.dart';
import '../widgets/custom_chip.dart';
import '../widgets/custom_alert.dart';
import '../widgets/custom_input.dart';
import '../widgets/custom_progress.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          'Galería de Componentes',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              title: '1. Botones',
              icon: Icons.touch_app,
              description: 'CustomButton con diferentes variantes',
              children: [
                const SizedBox(height: 12),
                CustomButton(
                  text: 'Primary Button',
                  variant: ButtonVariant.primary,
                  width: double.infinity,
                  onPressed: () {}, // Botón habilitado
                ),
                const SizedBox(height: 12),
                CustomButton(
                  text: 'Secondary Button',
                  variant: ButtonVariant.secondary,
                  width: double.infinity,
                  onPressed: () {}, // Botón habilitado
                ),
                const SizedBox(height: 12),
                CustomButton(
                  text: 'Outlined Button',
                  variant: ButtonVariant.outlined,
                  width: double.infinity,
                  onPressed: () {}, // Botón habilitado
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSection(
              title: '2. Tarjetas',
              icon: Icons.credit_card,
              description: 'CustomCard con diferentes estilos',
              children: [
                const SizedBox(height: 12),
                const CustomCard(
                  variant: CardVariant.elevated,
                  width: double.infinity,
                  child: Text(
                    'Elevated Card\nTarjeta con sombra elevada para destacar contenido importante.',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
                const SizedBox(height: 12),
                const CustomCard(
                  variant: CardVariant.outlined,
                  width: double.infinity,
                  child: Text(
                    'Outlined Card\nTarjeta con borde definido, sin sombra, estilo minimalista.',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
                const SizedBox(height: 12),
                const CustomCard(
                  variant: CardVariant.filled,
                  width: double.infinity,
                  child: Text(
                    'Filled Card\nTarjeta con color de fondo, ideal para separar secciones.',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSection(
              title: '3. Avatares',
              icon: Icons.person,
              description: 'CustomAvatar con diferentes formas',
              children: [
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    Column(
                      children: [
                        CustomAvatar(
                          initials: 'JD',
                          variant: AvatarVariant.circular,
                          size: 60,
                        ),
                        SizedBox(height: 8),
                        Text('Circular', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    Column(
                      children: [
                        CustomAvatar(
                          initials: 'MR',
                          variant: AvatarVariant.rounded,
                          size: 60,
                        ),
                        SizedBox(height: 8),
                        Text('Rounded', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    Column(
                      children: [
                        CustomAvatar(
                          initials: 'AB',
                          variant: AvatarVariant.square,
                          size: 60,
                        ),
                        SizedBox(height: 8),
                        Text('Square', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSection(
              title: '4. Etiquetas',
              icon: Icons.label,
              description: 'CustomBadge para indicadores de estado',
              children: [
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: const [
                    CustomBadge(text: 'Info', variant: BadgeVariant.info),
                    CustomBadge(text: 'Success', variant: BadgeVariant.success),
                    CustomBadge(text: 'Warning', variant: BadgeVariant.warning),
                    CustomBadge(text: 'Error', variant: BadgeVariant.error),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSection(
              title: '5. Chips',
              icon: Icons.style,
              description: 'CustomChip para selección y filtros',
              children: [
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    const CustomChip(
                      label: 'Default',
                      variant: ChipVariant.defaultChip,
                    ),
                    const CustomChip(
                      label: 'Selected',
                      variant: ChipVariant.defaultChip,
                      selected: true,
                    ),
                    const CustomChip(
                      label: 'Outlined',
                      variant: ChipVariant.outlined,
                    ),
                    const CustomChip(
                      label: 'Colored',
                      variant: ChipVariant.colored,
                    ),
                    CustomChip(
                      label: 'With Delete',
                      variant: ChipVariant.defaultChip,
                      onDeleted: () {},
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSection(
              title: '6. Alertas',
              icon: Icons.notification_important,
              description: 'CustomAlert para mensajes informativos',
              children: [
                const SizedBox(height: 12),
                const CustomAlert(
                  message: 'Esta es una alerta informativa.',
                  variant: AlertVariant.info,
                  onClose: null,
                ),
                const SizedBox(height: 12),
                const CustomAlert(
                  message: 'Operación completada exitosamente.',
                  variant: AlertVariant.success,
                  onClose: null,
                ),
                const SizedBox(height: 12),
                const CustomAlert(
                  message: 'Advertencia: Revisa la información.',
                  variant: AlertVariant.warning,
                  onClose: null,
                ),
                const SizedBox(height: 12),
                const CustomAlert(
                  message: 'Error: Algo salió mal.',
                  variant: AlertVariant.error,
                  onClose: null,
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSection(
              title: '7. Campos de Entrada',
              icon: Icons.text_fields,
              description: 'CustomInput con diferentes estilos',
              children: [
                const SizedBox(height: 12),
                const CustomInput(
                  hintText: 'Standard Input',
                  variant: InputVariant.standard,
                  prefixIcon: Icons.email,
                ),
                const SizedBox(height: 16),
                const CustomInput(
                  hintText: 'Outlined Input',
                  variant: InputVariant.outlined,
                  prefixIcon: Icons.search,
                ),
                const SizedBox(height: 16),
                const CustomInput(
                  hintText: 'Filled Input',
                  variant: InputVariant.filled,
                  prefixIcon: Icons.lock,
                  obscureText: true,
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSection(
              title: '8. Indicadores de Progreso',
              icon: Icons.trending_up,
              description: 'CustomProgress con diferentes estilos',
              children: [
                const SizedBox(height: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Linear Progress (75%)',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    CustomProgress(
                      value: 0.75,
                      variant: ProgressVariant.linear,
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Circular Progress (60%)',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    Center(
                      child: CustomProgress(
                        value: 0.6,
                        variant: ProgressVariant.circular,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Custom Progress (85%)',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    Center(
                      child: CustomProgress(
                        value: 0.85,
                        variant: ProgressVariant.custom,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required String description,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF2196F3), size: 24),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF212121),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(fontSize: 14, color: Color(0xFF757575)),
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}
