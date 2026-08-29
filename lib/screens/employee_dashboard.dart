import 'dart:ui';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../storage/token_storage.dart';
import 'signin.dart';

class EmployeeDashboard extends StatefulWidget {
  final String employeeName;
  final String employeeEmail;

  const EmployeeDashboard({
    super.key,
    required this.employeeName,
    required this.employeeEmail,
  });

  @override
  State<EmployeeDashboard> createState() => _EmployeeDashboardState();
}

class _EmployeeDashboardState extends State<EmployeeDashboard> {
  // ============================================================
  // COLORS
  // ============================================================

  static const Color backgroundColor = Color.fromARGB(255, 11, 11, 18);

  static const Color cardColor = Color.fromARGB(255, 16, 16, 26);

  static const Color neonColor = Color.fromARGB(255, 0, 210, 255);

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // ========================================================
      // APP BAR
      // ========================================================
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,

        title: const Text(
          'Employee Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {
              _showMessage('Notifications coming soon.');
            },
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: neonColor,
            ),
          ),

          // ====================================================
          // SIGN OUT BUTTON
          // ====================================================
          IconButton(
            onPressed: _showSignOutDialog,
            icon: const Icon(Icons.logout_rounded, color: neonColor),
          ),

          const SizedBox(width: 8),
        ],
      ),

      // ========================================================
      // BODY
      // ========================================================
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // ==================================================
              // WELCOME CARD
              // ==================================================
              _buildWelcomeCard(),

              const SizedBox(height: 25),

              // ==================================================
              // OVERVIEW
              // ==================================================
              _buildSectionTitle('Overview'),

              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      icon: Icons.task_alt_rounded,
                      title: 'Tasks',
                      value: '12',
                      subtitle: 'Assigned',
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: _buildStatCard(
                      icon: Icons.pending_actions_rounded,
                      title: 'Pending',
                      value: '4',
                      subtitle: 'Tasks',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      icon: Icons.check_circle_outline_rounded,
                      title: 'Completed',
                      value: '8',
                      subtitle: 'Tasks',
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: _buildStatCard(
                      icon: Icons.calendar_month_rounded,
                      title: 'Attendance',
                      value: '96%',
                      subtitle: 'This Month',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ==================================================
              // QUICK ACTIONS
              // ==================================================
              _buildSectionTitle('Quick Actions'),

              const SizedBox(height: 15),

              _buildQuickAction(
                icon: Icons.add_task_rounded,
                title: 'My Tasks',
                subtitle: 'View and manage your tasks',
                onTap: () {
                  _showMessage('My Tasks section coming soon.');
                },
              ),

              const SizedBox(height: 14),

              _buildQuickAction(
                icon: Icons.calendar_today_rounded,
                title: 'Attendance',
                subtitle: 'Check your attendance',
                onTap: () {
                  _showMessage('Attendance section coming soon.');
                },
              ),

              const SizedBox(height: 14),

              _buildQuickAction(
                icon: Icons.event_available_rounded,
                title: 'Leave Request',
                subtitle: 'Apply for leave',
                onTap: () {
                  _showMessage('Leave request section coming soon.');
                },
              ),

              const SizedBox(height: 14),

              _buildQuickAction(
                icon: Icons.person_outline_rounded,
                title: 'My Profile',
                subtitle: 'View your employee profile',
                onTap: () {
                  _showMessage('Profile section coming soon.');
                },
              ),

              const SizedBox(height: 30),

              // ==================================================
              // TODAY'S TASKS
              // ==================================================
              _buildSectionTitle("Today's Tasks"),

              const SizedBox(height: 15),

              _buildTaskCard(
                title: 'Complete monthly report',
                subtitle: 'Due today',
                status: 'In Progress',
                progress: 0.65,
              ),

              const SizedBox(height: 14),

              _buildTaskCard(
                title: 'Update project documentation',
                subtitle: 'Due tomorrow',
                status: 'Pending',
                progress: 0.25,
              ),

              const SizedBox(height: 14),

              _buildTaskCard(
                title: 'Team meeting preparation',
                subtitle: 'Completed',
                status: 'Completed',
                progress: 1.0,
              ),
            ],
          ),
        ),
      ),

      // ========================================================
      // BOTTOM NAVIGATION
      // ========================================================
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  // ============================================================
  // SIGN OUT
  // ============================================================

  Future<void> _signOut() async {
    final token = await TokenStorage.getToken();

    // ==========================================================
    // LOGOUT FROM LARAVEL
    // ==========================================================

    if (token != null && token.isNotEmpty) {
      try {
        await AuthService.logout(token: token);
      } catch (e) {
        debugPrint('Logout error: $e');
      }
    }

    // ==========================================================
    // DELETE LOCAL TOKEN
    // ==========================================================

    await TokenStorage.deleteToken();

    if (!mounted) return;

    // ==========================================================
    // RETURN TO SIGN IN
    // ==========================================================

    Navigator.pushAndRemoveUntil(
      context,

      MaterialPageRoute(builder: (context) => const SignInPage()),

      (route) => false,
    );
  }

  // ============================================================
  // SIGN OUT CONFIRMATION
  // ============================================================

  void _showSignOutDialog() {
    showDialog(
      context: context,

      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: cardColor,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),

            side: BorderSide(color: neonColor.withOpacity(0.25)),
          ),

          title: const Text(
            'Sign Out',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),

          content: Text(
            'Are you sure you want to sign out?',
            style: TextStyle(color: Colors.white.withOpacity(0.6)),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },

              child: Text(
                'CANCEL',
                style: TextStyle(color: Colors.white.withOpacity(0.5)),
              ),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                _signOut();
              },

              child: const Text(
                'SIGN OUT',
                style: TextStyle(color: neonColor, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // WELCOME CARD
  // ============================================================

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        color: cardColor,

        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          const BoxShadow(
            color: Color.fromARGB(255, 3, 3, 6),
            offset: Offset(8, 8),
            blurRadius: 16,
          ),

          BoxShadow(
            color: neonColor.withOpacity(0.18),
            offset: const Offset(-5, -5),
            blurRadius: 18,
          ),
        ],
      ),

      child: Row(
        children: [
          // ======================================================
          // AVATAR
          // ======================================================
          Container(
            width: 62,
            height: 62,

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              border: Border.all(color: neonColor.withOpacity(0.5), width: 1.5),

              boxShadow: [
                BoxShadow(color: neonColor.withOpacity(0.25), blurRadius: 15),
              ],
            ),

            child: const Icon(Icons.person_rounded, color: neonColor, size: 34),
          ),

          const SizedBox(width: 16),

          // ======================================================
          // USER INFORMATION
          // ======================================================
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  'Welcome back,',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.55),
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  widget.employeeName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  widget.employeeEmail,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    color: neonColor.withOpacity(0.8),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SECTION TITLE
  // ============================================================

  Widget _buildSectionTitle(String title) {
    return Text(
      title,

      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // ============================================================
  // STAT CARD
  // ============================================================

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: cardColor,

        borderRadius: BorderRadius.circular(18),

        boxShadow: [
          const BoxShadow(
            color: Color.fromARGB(255, 3, 3, 6),
            offset: Offset(6, 6),
            blurRadius: 12,
          ),

          const BoxShadow(
            color: Color.fromARGB(255, 32, 32, 45),
            offset: Offset(-4, -4),
            blurRadius: 10,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            width: 40,
            height: 40,

            decoration: BoxDecoration(
              color: neonColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(icon, color: neonColor, size: 22),
          ),

          const SizedBox(height: 15),

          Text(
            value,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            title,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            subtitle,

            style: TextStyle(
              color: Colors.white.withOpacity(0.4),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // QUICK ACTION
  // ============================================================

  Widget _buildQuickAction({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(17),

        decoration: BoxDecoration(
          color: cardColor,

          borderRadius: BorderRadius.circular(17),

          boxShadow: [
            const BoxShadow(
              color: Color.fromARGB(255, 3, 3, 6),
              offset: Offset(6, 6),
              blurRadius: 12,
            ),

            const BoxShadow(
              color: Color.fromARGB(255, 32, 32, 45),
              offset: Offset(-4, -4),
              blurRadius: 10,
            ),
          ],
        ),

        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,

              decoration: BoxDecoration(
                color: neonColor.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
              ),

              child: Icon(icon, color: neonColor, size: 23),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,

                    style: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.arrow_forward_ios_rounded,
              color: neonColor.withOpacity(0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // TASK CARD
  // ============================================================

  Widget _buildTaskCard({
    required String title,
    required String subtitle,
    required String status,
    required double progress,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: cardColor,

        borderRadius: BorderRadius.circular(17),

        boxShadow: [
          const BoxShadow(
            color: Color.fromARGB(255, 3, 3, 6),
            offset: Offset(6, 6),
            blurRadius: 12,
          ),

          const BoxShadow(
            color: Color.fromARGB(255, 32, 32, 45),
            offset: Offset(-4, -4),
            blurRadius: 10,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              Text(
                status,

                style: TextStyle(
                  color: neonColor.withOpacity(0.8),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 7),

          Text(
            subtitle,

            style: TextStyle(
              color: Colors.white.withOpacity(0.4),
              fontSize: 11,
            ),
          ),

          const SizedBox(height: 15),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),

            child: LinearProgressIndicator(
              value: progress,

              minHeight: 5,

              backgroundColor: Colors.white.withOpacity(0.06),

              valueColor: const AlwaysStoppedAnimation<Color>(neonColor),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            '${(progress * 100).round()}% completed',

            style: TextStyle(
              color: Colors.white.withOpacity(0.35),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BOTTOM NAVIGATION
  // ============================================================

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,

        boxShadow: [
          BoxShadow(color: neonColor.withOpacity(0.08), blurRadius: 15),

          const BoxShadow(
            color: Color.fromARGB(255, 3, 3, 6),
            offset: Offset(0, -5),
            blurRadius: 12,
          ),
        ],
      ),

      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),

          border: Border.all(color: neonColor.withOpacity(0.35), width: 1),

          boxShadow: [
            BoxShadow(
              color: neonColor.withOpacity(0.18),
              blurRadius: 25,
              spreadRadius: 2,
            ),
          ],
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),

          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),

            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.07),

                borderRadius: BorderRadius.circular(28),
              ),

              child: BottomNavigationBar(
                backgroundColor: Colors.transparent,

                elevation: 0,

                type: BottomNavigationBarType.fixed,

                selectedItemColor: neonColor,

                unselectedItemColor: Colors.white.withOpacity(0.35),

                currentIndex: 0,

                showUnselectedLabels: true,

                selectedFontSize: 10,

                unselectedFontSize: 10,

                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.dashboard_rounded),
                    label: 'Home',
                  ),

                  BottomNavigationBarItem(
                    icon: Icon(Icons.task_alt_rounded),
                    label: 'Tasks',
                  ),

                  BottomNavigationBarItem(
                    icon: Icon(Icons.calendar_month_rounded),
                    label: 'Attendance',
                  ),

                  BottomNavigationBarItem(
                    icon: Icon(Icons.person_outline_rounded),
                    label: 'Profile',
                  ),
                ],

                onTap: (index) {
                  _showMessage('This section will be available soon.');
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // MESSAGE
  // ============================================================

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),

        backgroundColor: const Color.fromARGB(255, 20, 20, 30),

        behavior: SnackBarBehavior.floating,

        margin: const EdgeInsets.all(16),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),

        duration: const Duration(seconds: 2),
      ),
    );
  }
}
