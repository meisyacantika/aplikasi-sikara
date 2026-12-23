import 'package:flutter/material.dart';

import '../../../core/theme/sikara_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/sikara_ui.dart';
import '../../models/admin_models.dart';

/// Halaman daftar Krama aktif pada tab Warga di Admin Desa.
class WargaBanjarPage extends StatefulWidget {
  final List<KramaData> kramaList;
  final ValueChanged<int> onRecordForKrama;

  const WargaBanjarPage({
    super.key,
    required this.kramaList,
    required this.onRecordForKrama,
  });

  @override
  State<WargaBanjarPage> createState() => _WargaBanjarPageState();
}

class _WargaBanjarPageState extends State<WargaBanjarPage> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = widget.kramaList.asMap().entries.where((entry) {
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      final k = entry.value;
      return k.name.toLowerCase().contains(q) ||
          k.code.toLowerCase().contains(q) ||
          k.banjar.toLowerCase().contains(q);
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: sikaraCardDecoration(),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: SikaraColors.pillHighlight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.groups_rounded,
                  color: SikaraColors.primary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Daftar Krama Penyetor',
                      style: TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${widget.kramaList.length} krama terdaftar • Banjar Taman',
                      style: const TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: SikaraColors.cardSurface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: SikaraColors.borderSubtle),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.search_rounded,
                color: SikaraColors.mutedText,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value.trim()),
                  style: const TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 12.5,
                  ),
                  decoration: const InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    hintText: 'Cari nama krama, kode (KRM-), atau banjar...',
                    hintStyle: TextStyle(
                      color: SikaraColors.mutedText,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              if (_query.isNotEmpty)
                IconButton(
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                  icon: const Icon(Icons.close_rounded, size: 18),
                  color: SikaraColors.mutedText,
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (filtered.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: sikaraCardDecoration(),
            child: const Column(
              children: [
                Icon(
                  Icons.person_search_outlined,
                  size: 38,
                  color: SikaraColors.mutedText,
                ),
                SizedBox(height: 8),
                Text(
                  'Krama tidak ditemukan',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          )
        else
          for (int i = 0; i < filtered.length; i++) ...[
            _WargaListCard(
              krama: filtered[i].value,
              onCatatTap: () => widget.onRecordForKrama(filtered[i].key),
            ),
            if (i != filtered.length - 1) const SizedBox(height: 10),
          ],
      ],
    );
  }
}

class _WargaListCard extends StatelessWidget {
  final KramaData krama;
  final VoidCallback onCatatTap;

  const _WargaListCard({
    required this.krama,
    required this.onCatatTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: sikaraCardDecoration(),
      child: Row(
        children: [
          CircleAvatar(
            radius: 23,
            backgroundColor: SikaraColors.pillHighlight,
            child: Text(
              krama.initials,
              style: const TextStyle(
                color: SikaraColors.primary,
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  krama.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${krama.code} • ${krama.banjar}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: SikaraColors.mutedText,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: SikaraColors.tertiary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${formatNumber(krama.currentPoints)} Poin',
                        style: const TextStyle(
                          color: SikaraColors.primary,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      krama.tier,
                      style: const TextStyle(
                        color: SikaraColors.secondary,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: onCatatTap,
            style: FilledButton.styleFrom(
              backgroundColor: SikaraColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              minimumSize: const Size(0, 34),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Catat',
              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
