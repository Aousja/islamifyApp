import 'package:flutter/material.dart';
import '../../core/app_themes.dart';
import 'naat_screen.dart';
import 'hamd_screen.dart';
import 'nohay_screen.dart';
import 'qawwali_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../auth/login_screen.dart'; // Adjust path if needed
import '../../core/audio_player_manager.dart';






class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FocusNode _searchFocus = FocusNode();
  bool _showCursor = false;

  
  // ✅ Search-related state
  String _searchQuery = "";
  final TextEditingController _searchController = TextEditingController();
  


  ThemeData _themeFor(int i) => [
        AppThemes.naatTheme,
        AppThemes.hamdTheme,
        AppThemes.nohayTheme,
        AppThemes.qawwaliTheme,
      ][i];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);

    _searchFocus.addListener(() {
      setState(() {
        _showCursor = _searchFocus.hasFocus;
      });
    });

    _tabController.addListener(() => setState(() {}));

    
  }
  

  @override
  void dispose() {
    _tabController.dispose();
    _searchFocus.dispose();
    _searchController.dispose(); // ✅ Dispose controller
    super.dispose();
  }

  
@override
Widget build(BuildContext context) {
  final theme = _themeFor(_tabController.index);
  final cs = theme.colorScheme;

  // ✅ Fix background white issue by overriding scaffold/appbar colors
  final themed = theme.copyWith(
    scaffoldBackgroundColor: cs.surface,
    appBarTheme: theme.appBarTheme.copyWith(
      backgroundColor: cs.surface,
      elevation: 0,
    ),
  );
    return Theme(
     data: themed, // 👈 use themed instead of theme
    child: GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: cs.surface, // this now matches your theme
        appBar: AppBar(
          toolbarHeight: 160,
          automaticallyImplyLeading: false,
          title: Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Single Row for Profile + Search
                  Row(
                    children: [
                      // Profile icon
               GestureDetector(
  onTap: () {
    final cs = _themeFor(_tabController.index).colorScheme; // current tab theme
    showProfileSidebar(context, cs); // pass theme
    FocusScope.of(context).unfocus(); // 🔹 dismiss keyboard
  },
  child: CircleAvatar(
    radius: 20,
    backgroundColor: cs.primary,
    child: Icon(Icons.person_rounded, color: cs.onPrimary, size: 28),
  ),
),





                      const SizedBox(width: 12),

                    
                       // ✅ Search bar
                Expanded(
  child: Container(
    height: 40,
    padding: const EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(
      color: cs.secondary.withOpacity(0.15),
      borderRadius: BorderRadius.circular(30),
      border: Border.all(
        color: cs.secondary.withOpacity(0.3),
        width: 1,
      ),
    ),
    child: Row(
      children: [
        Icon(
          Icons.search,
          color: cs.onSurface.withOpacity(0.7),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Focus(
            canRequestFocus: true,
            child: TextField(
              controller: _searchController,
              focusNode: _searchFocus,
              autofocus: false,
              showCursor: _showCursor,
              cursorColor: cs.onSurface,
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                hintText: "Search",
                hintStyle: TextStyle(
                  fontFamily: "Poppins",
                  color: cs.onSurface.withOpacity(0.6),
                  fontSize: 14,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                suffixIcon: (_showCursor) // ✅ show X if tapped, even empty
                    ? IconButton(
                        icon: Icon(Icons.close,
                            color: cs.onSurface, size: 20),
                        splashRadius: 20,
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = "";
                            _showCursor = false;
                          });
                          _searchFocus.unfocus();
                        },
                      )
                    : null,
              ),
              style: TextStyle(
                color: cs.onSurface,
                fontFamily: "Poppins",
                fontSize: 14,
              ),
              onTap: () {
                setState(() {
                  _showCursor = true; // ✅ activates X immediately
                });
              },
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
        ),
      ],
    ),
  ),
)



                    ],
                  ),

                  const SizedBox(height: 15),

                  // Logo Block
                  Container(
                    margin: const EdgeInsets.only(left: 1, right: 1),
                    height: 80,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: cs.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/IslamifyLogo.png",
                          height: 80,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 25),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "ISLAMIFY",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                  fontFamily: "ElMessiri",
                                  fontSize: 34,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                "App by Syed Aousja Haidar", //\nWebsite by Zaka Ullah Satti",
                                style: TextStyle(
                                  fontFamily: "Poppins",
                                  fontSize: 10,
                                  color: Colors.white70,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(50),
              child: TabBar(
                controller: _tabController,
                physics: const BouncingScrollPhysics(),
                isScrollable: false,
                indicator: RoundedUnderlineTabIndicator(
                  color: cs.secondary,
                  radius: 10,
                  width: 30,
                  height: 6,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelPadding: const EdgeInsets.symmetric(horizontal: 16),
                overlayColor: WidgetStateProperty.all(Colors.transparent),
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent,
                tabs: [
                  _buildTab("NAAT", 0, cs),
                  _buildTab("HAMD", 1, cs),
                  _buildTab("NOHA", 2, cs),
                  _buildTab("QAWALI", 3, cs),
                ],
              ),
            ),
          ),
          body: TabBarView(
            controller: _tabController,
            physics: const BouncingScrollPhysics(),
            children:  [
              NaatScreen(searchQuery: _searchQuery),
              HamdScreen(searchQuery: _searchQuery),
              NohayScreen(searchQuery: _searchQuery),
              QawwaliScreen(searchQuery: _searchQuery),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String text, int index, ColorScheme cs) {
    return Tab(
      child: AnimatedBuilder(
        animation: _tabController,
        builder: (context, _) {
          final selected = _tabController.index == index;
          return AnimatedScale(
            scale: selected ? 1.15 : 1.0,
            duration: const Duration(milliseconds: 200),
            child: Text(
              text,
              style: TextStyle(
                fontFamily: "Poppins",
                fontSize: selected ? 16 : 14,
                fontWeight: FontWeight.w700,
                color: cs.onSurface,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Custom Rounded Underline Indicator
class RoundedUnderlineTabIndicator extends Decoration {
  final Color color;
  final double radius;
  final double width;
  final double height;

  const RoundedUnderlineTabIndicator({
    required this.color,
    this.radius = 8,
    this.width = 36,
    this.height = 4,
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _RoundedUnderlinePainter(this, onChanged);
  }
}

class _RoundedUnderlinePainter extends BoxPainter {
  final RoundedUnderlineTabIndicator indicator;

  _RoundedUnderlinePainter(this.indicator, VoidCallback? onChanged)
      : super(onChanged);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration config) {
    final Paint paint = Paint()
      ..color = indicator.color
      ..style = PaintingStyle.fill;

    final double xCenter = offset.dx + config.size!.width / 2;
    final double y = offset.dy + config.size!.height - indicator.height / 2;

    final Rect rect = Rect.fromCenter(
      center: Offset(xCenter, y),
      width: indicator.width,
      height: indicator.height,
    );

    final RRect rrect = RRect.fromRectAndRadius(
      rect,
      Radius.circular(indicator.radius),
    );

    canvas.drawRRect(rrect, paint);
  }
}




void showProfileSidebar(BuildContext context, ColorScheme cs) {
  final user = FirebaseAuth.instance.currentUser;
  String username;
if (user == null) {
  username = "Guest";
} else if (user.isAnonymous) {
  username = "Guest";
} else {
  username = user.displayName ?? user.email ?? "User";
}

  showGeneralDialog(
    context: context,
    barrierLabel: "Profile Sidebar",
    barrierDismissible: true,
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (_, __, ___) {
      return Align(
        alignment: Alignment.centerLeft,
        child: Theme(
          data: Theme.of(context).copyWith(
            colorScheme: cs,
            textSelectionTheme: const TextSelectionThemeData(
              cursorColor: Colors.transparent,
              selectionColor: Colors.transparent,
              selectionHandleColor: Colors.transparent,
            ),
          ),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.8,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              color: cs.primary, // match current theme
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
            child: DefaultTextStyle(
              style: TextStyle(
                color: cs.onPrimary,
                decoration: TextDecoration.none, // removes yellow underline
                fontFamily: "Poppins",
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Profile icon
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: cs.secondary.withOpacity(0.3),
                    child: Icon(Icons.person, color: cs.onPrimary, size: 45),
                  ),
                  const SizedBox(height: 12),

                  // Username
                  Text(
                    username,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: cs.onPrimary,
                    ),
                  ),

                  const SizedBox(height: 30),

                // Logout row
GestureDetector(
  onTap: () async {
    try {

       // Stop audio playback before logout
    await AudioPlayerManager().stop();

      // Sign out user
      await FirebaseAuth.instance.signOut();

      // Close drawer if open
      Navigator.of(context).pop();

      // Navigate to login and clear stack
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false,
      );
    } catch (e) {
      debugPrint("Logout error: $e");
    }
  },
  child: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.logout, color: cs.onPrimary),
      const SizedBox(width: 10),
      Text(
        "Logout",
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: cs.onPrimary,
        ),
      ),
    ],
  ),
),


                  const SizedBox(height: 20),
                  Divider(color: cs.onPrimary.withOpacity(0.5), thickness: 1),
                  const SizedBox(height: 20),

                  // Website section
                  /* Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Check out Islamify website by \nZaka Ullah Satti",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: cs.onPrimary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          // TODO: Add website link
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: cs.secondary,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 28, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          "VISIT NOW",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: cs.onPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),*/

                  const Spacer(),

                  // Bottom credits
                  Text(
                    "App by Syed Aousja Haidar", // \nWebsite by Zaka Ullah Satti",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: cs.onPrimary.withOpacity(0.7),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (_, anim, __, child) {
      return SlideTransition(
        position:
            Tween<Offset>(begin: const Offset(-1, 0), end: Offset.zero)
                .animate(anim),
        child: child,
      );
    },
  );
}
