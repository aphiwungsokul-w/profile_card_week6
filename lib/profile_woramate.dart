import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ProfileCard extends StatelessWidget {
  final String name;
  final String position;
  final String email;
  final String phoneNumber;
  final String? imageUrl;

  const ProfileCard({
    super.key,
    required this.name,
    required this.position,
    required this.email,
    required this.phoneNumber,
    this.imageUrl,
  });

  void _copy(BuildContext context, String label, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    final theme = Theme.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('คัดลอก$labelแล้ว'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: theme.colorScheme.surfaceContainerHighest,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            
            CircleAvatar(
              radius: 38,
              backgroundColor: theme.colorScheme.primaryContainer,
              backgroundImage: (imageUrl != null && imageUrl!.isNotEmpty)
                  ? NetworkImage(imageUrl!)
                  : null,
              child: (imageUrl == null || imageUrl!.isEmpty)
                  ? Icon(Icons.person_rounded,
                      size: 40, color: theme.colorScheme.onPrimaryContainer)
                  : null,
            ),
            const SizedBox(height: 12),

            
            Text(
              name,
              style:
                  theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              position,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),
            Divider(color: theme.dividerColor.withOpacity(0.7)),
            const SizedBox(height: 8),

            
            _InfoRow(
              icon: Icons.email_rounded,
              text: email,
              hint: 'อีเมล',
              iconColor: const Color(0xFF1D7BF0),
              onTap: () => _copy(context, 'อีเมล', email),
              onCopy: () => _copy(context, 'อีเมล', email),
            ),
            const SizedBox(height: 6),

            
            _InfoRow(
              icon: Icons.phone_rounded,
              text: phoneNumber,
              hint: 'เบอร์โทร',
              iconColor: const Color(0xFF1DB954),
              onTap: () => _copy(context, 'เบอร์โทร', phoneNumber),
              onCopy: () => _copy(context, 'เบอร์โทร', phoneNumber),
            ),

            const SizedBox(height: 12),

            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share_rounded),
                  label: const Text('Share'),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit_rounded),
                  label: const Text('Edit'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final String hint;
  final Color iconColor;
  final VoidCallback onTap;
  final VoidCallback onCopy;

  const _InfoRow({
    required this.icon,
    required this.text,
    required this.hint,
    required this.iconColor,
    required this.onTap,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap, 
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(icon, size: 16, color: iconColor),
            ),
            const SizedBox(width: 10),

            
            Flexible(
              child: Text(
                text,
                style: theme.textTheme.bodyMedium,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 6),

            
            IconButton(
              tooltip: 'คัดลอก$hint',
              onPressed: onCopy,
              icon: const Icon(Icons.copy_rounded, size: 18),
              style: IconButton.styleFrom(
                padding: const EdgeInsets.all(8),
                minimumSize: const Size.square(36),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
