import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/attendance_model.dart';

class SectorMonitoring extends StatelessWidget {
  const SectorMonitoring({super.key});

  @override
  Widget build(BuildContext context) {
    final sectors = DummyData.getAllSectors();
    
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Monitoring Sektor (7 Sektor)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111827),
                letterSpacing: -0.3,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'LIHAT SEMUA',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFDC2626),
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Tampilkan 2 sektor pertama dengan detail
        ...sectors.take(2).map((sector) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: SectorCard(sector: sector),
        )),
        // Tampilkan 5 sektor sisanya dengan compact card
        ...sectors.skip(2).map((sector) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: _buildCompactSectorCard(sector),
        )),
      ],
    );
  }

  Widget _buildCompactSectorCard(SectorData sector) {
    final IconData iconData = _getIconData(sector.icon);
    final Color statusColor = sector.izin + sector.sakit == 0 
        ? const Color(0xFF059669) 
        : const Color(0xFFF97316);
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(iconData, color: const Color(0xFF4B5563), size: 20),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sector.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111827),
                    ),
                  ),
                  Text(
                    '${sector.hadir}/${sector.totalPersonel} hadir',
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF4B5563),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor == const Color(0xFF059669)
                  ? const Color(0xFFF0FDF4)
                  : const Color(0xFFFFF7ED),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: statusColor == const Color(0xFF059669)
                    ? const Color(0xFFBBF7D0)
                    : const Color(0xFFFED7AA),
              ),
            ),
            child: Text(
              sector.status.toUpperCase(),
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: statusColor,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'local_fire_department':
        return Icons.local_fire_department;
      case 'apartment':
        return Icons.apartment;
      case 'location_on':
        return Icons.location_on;
      case 'explore':
        return Icons.explore;
      case 'near_me':
        return Icons.near_me;
      case 'sailing':
        return Icons.sailing;
      case 'flight':
        return Icons.flight;
      default:
        return Icons.location_city;
    }
  }
}

class SectorCard extends StatelessWidget {
  final SectorData sector;

  const SectorCard({
    super.key,
    required this.sector,
  });

  @override
  Widget build(BuildContext context) {
    final IconData iconData = _getIconData(sector.icon);
    final Color statusColor = sector.izin + sector.sakit == 0 
        ? const Color(0xFF059669) 
        : const Color(0xFFF97316);
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: Icon(
                      iconData,
                      color: const Color(0xFFDC2626),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sector.name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF111827),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        sector.location,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF4B5563),
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${sector.percentage.toStringAsFixed(0)}%',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: statusColor,
                    ),
                  ),
                  Text(
                    sector.status,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildReguBadge(sector.reguA),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildReguBadge(sector.reguB),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildReguBadge(sector.reguC),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReguBadge(ReguStatus regu) {
    final bool isActive = regu.status == 'On-Duty';
    final bool isOff = regu.status == 'Off';

    Color bgColor;
    Color textColor;
    Color? borderColor;

    if (isActive) {
      bgColor = const Color(0xFFF0FDF4);
      textColor = const Color(0xFF15803D);
      borderColor = const Color(0xFFBBF7D0);
    } else if (isOff) {
      bgColor = const Color(0xFFF3F4F6).withValues(alpha: 0.5);
      textColor = const Color(0xFF9CA3AF);
      borderColor = null;
    } else {
      bgColor = const Color(0xFFF9FAFB);
      textColor = const Color(0xFF4B5563);
      borderColor = const Color(0xFFE5E7EB);
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: borderColor != null ? Border.all(color: borderColor) : null,
      ),
      child: Column(
        children: [
          Text(
            'Regu ${regu.name}',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: textColor,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            regu.status,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${regu.hadir}/${regu.totalPersonel}',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'local_fire_department':
        return Icons.local_fire_department;
      case 'apartment':
        return Icons.apartment;
      case 'location_on':
        return Icons.location_on;
      case 'explore':
        return Icons.explore;
      case 'near_me':
        return Icons.near_me;
      case 'sailing':
        return Icons.sailing;
      case 'flight':
        return Icons.flight;
      default:
        return Icons.location_city;
    }
  }
}
