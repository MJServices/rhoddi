import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DashboardPreview extends StatelessWidget {
  const DashboardPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Dashboard Background
        Positioned.fill(
          child: SvgPicture.asset(
            'assets/images/dashboard_bg.svg',
            fit: BoxFit.cover,
          ),
        ),
        
        // Content
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10), // Top spacing
              
              // Header Section (Today + Profile)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Today',
                        style: TextStyle(
                          fontFamily: 'TT Chocolates Trl',
                          fontWeight: FontWeight.w600,
                          fontSize: 24,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'October 20, 2024',
                        style: TextStyle(
                          fontFamily: 'TT Chocolates Trl',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  // Profile Image
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                    ),
                    child: SvgPicture.asset(
                      'assets/images/profile_bg.svg',
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Voice Toggle Section
              // Assuming voice_toggle.svg is a full width card or button
              Center(
                child: SvgPicture.asset(
                  'assets/images/voice_toggle.svg',
                  width: double.infinity, 
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 30),

              // Remote Control Section
              const Text(
                'REMOTE CONTROL',
                style: TextStyle(
                  fontFamily: 'TT Chocolates Trl',
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                  color: Colors.grey,
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildRemoteIcon('assets/images/remote_1.svg'),
                    _buildRemoteIcon('assets/images/remote_2.svg'),
                    _buildRemoteIcon('assets/images/remote_3.svg'),
                    _buildRemoteIcon('assets/images/remote_4.svg'),
                    _buildRemoteIcon('assets/images/remote_5.svg'),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Live Location Section
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    // If map_bg.svg is the background
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: SvgPicture.asset(
                            'assets/images/map_bg.svg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      // Pin
                      Center(
                        child: SvgPicture.asset(
                          'assets/images/live_location_pin.svg',
                          width: 40,
                          height: 40,
                        ),
                      ),
                      // Overlay Text or details if needed
                      Positioned(
                        bottom: 16,
                        left: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: const [
                              Icon(Icons.location_on, size: 16, color: Colors.black),
                              SizedBox(width: 4),
                              Text(
                                'Live Location',
                                style: TextStyle(
                                  fontFamily: 'TT Chocolates Trl',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),

              // Home Indicator
              Center(
                child: SvgPicture.asset(
                  'assets/images/home_indicator.svg',
                  width: 131,
                  height: 5, // Adjusted based on SVG
                  colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn), // Making it white for visibility on dark bg
                ),
              ),
              
              const SizedBox(height: 8),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRemoteIcon(String assetPath) {
    return Container(
      width: 44,
      height: 44,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(
        assetPath,
        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
      ),
    );
  }
}
