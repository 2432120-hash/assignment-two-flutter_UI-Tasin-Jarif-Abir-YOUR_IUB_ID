import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const Color primaryColor = Color(0xFF554DE0);
  static const Color darkText = Color(0xFF252B3A);
  static const Color secondaryText = Color(0xFF727887);

  // ----------------------------------------------------------
  // CHANGE THESE VALUES TO YOUR INFORMATION
  // ----------------------------------------------------------

  static const String studentName = 'STUDENT NAME';
  static const String studentId = 'S12345';
  static const String studentEmail = 'student.name@iub.edu.bd';

  static const String bio =
      "I'm currently focusing on my final year, balancing studies "
      "with building side projects. I believe financial health is key "
      "to academic success. I love hiking on weekends and planning "
      "my next big travel adventure!";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const _ProfileHeader(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 28, 18, 100),
                child: Column(
                  children: [
                    const Text(
                      'User Profile',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: darkText,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Profile avatar
                    Container(
                      width: 116,
                      height: 116,
                      decoration: BoxDecoration(
                        color: primaryColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFD7DCFF),
                          width: 6,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.12),
                            blurRadius: 12,
                            offset: const Offset(0, 7),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'SN',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 42,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    _ProfileInformationCard(
                      label: 'Name',
                      value: studentName,
                    ),

                    const SizedBox(height: 14),

                    _ProfileInformationCard(
                      label: 'Student ID',
                      value: studentId,
                    ),

                    const SizedBox(height: 14),

                    _ProfileInformationCard(
                      label: 'Email',
                      value: studentEmail,
                    ),

                    const SizedBox(height: 30),

                    _BioCard(
                      bio: bio,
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

// ------------------------------------------------------------
// HEADER
// ------------------------------------------------------------

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade200,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              color: Color(0xFF554DE0),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              'S',
              style: TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(width: 14),

          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back,',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF727887),
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'STUDENT NAME',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF252B3A),
                  ),
                ),
              ],
            ),
          ),

          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: const BoxDecoration(
                  color: Color(0xFFF5F6F8),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.notifications_none_rounded,
                  size: 29,
                  color: Color(0xFF606775),
                ),
              ),

              Positioned(
                right: 2,
                top: 0,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE98989),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
// INFORMATION CARD
// ------------------------------------------------------------

class _ProfileInformationCard extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileInformationCard({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(
        minHeight: 98,
      ),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.10),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Name',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF727887),
            ),
          ),

          const SizedBox(height: 5),

          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Color(0xFF303644),
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
// BIO CARD
// ------------------------------------------------------------

class _BioCard extends StatelessWidget {
  final String bio;

  const _BioCard({
    required this.bio,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.10),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Bio / Story',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Color(0xFF252B3A),
            ),
          ),

          const SizedBox(height: 12),

          Text(
            bio,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
              fontStyle: FontStyle.italic,
              color: Color(0xFF626875),
            ),
          ),
        ],
      ),
    );
  }
}