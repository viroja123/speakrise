import 'package:flutter/material.dart';
import 'package:speakrise/core/constants/app_colors.dart';
import 'package:speakrise/screen/categories_screen.dart';
import 'package:speakrise/screen/sub_category_screen.dart';
import 'package:speakrise/screen/sub_category_detail_screen.dart';
import 'package:speakrise/screen/speak_recording_tab.dart';
import 'package:speakrise/screen/reading_tab.dart';
import 'package:speakrise/screen/listening_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 4,
      vsync: this,
      initialIndex: 0,
    ); // Select 'Speaking' by default
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void switchToSpeakingTab() {
    _tabController.animateTo(1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: SafeArea(
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            labelColor: AppColors.black,
            unselectedLabelColor: AppColors.grey,
            indicatorColor: AppColors.black,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorWeight: 2,
            tabAlignment: TabAlignment.start,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
            tabs: const [
              Tab(text: "Explore"),
              Tab(text: "Speaking"),
              Tab(text: "Listening"),
              Tab(text: "Reading"),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildSpeakingTab(),
          const SpeakRecordingTab(),
          const ListeningTab(),
          const ReadingTab(),
        ],
      ),
    );
  }

  Widget _buildSpeakingTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFeatureCard(
            title: "Public Speaking",
            description:
                "This scenario helps learners develop the ability to speak in front of larger groups.",
            imageUrl: "assets/images/publicSpeaking.jpg",
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Categories",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CategoriesScreen(),
                    ),
                  );
                },
                child: Text(
                  "View All",
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              children: [
                _buildCategoryCard(
                  context: context,
                  title: "Motivational",
                  imageUrl: "assets/images/categories_motivational.jpg",
                  subItem: "10 list",
                ),
                const SizedBox(width: 15),
                _buildCategoryCard(
                  context: context,
                  title: "Business",
                  imageUrl: "assets/images/categories_business.jpg",
                  subItem: "10 list",
                ),
                const SizedBox(width: 15),
                _buildCategoryCard(
                  context: context,
                  title: "Technology",
                  imageUrl: "assets/images/categories_technology.jpg",
                  subItem: "10 list",
                ),
                const SizedBox(width: 15),
                _buildCategoryCard(
                  context: context,
                  title: "Art",
                  imageUrl: "assets/images/categories_art.jpg",
                  subItem: "10 list",
                ),
                const SizedBox(width: 15),
                _buildCategoryCard(
                  context: context,
                  title: "Historical",
                  imageUrl: "assets/images/categories_historical.jpg",
                  subItem: "10 list",
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Trending",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              // Text(
              //   "View All",
              //   style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              // ),
            ],
          ),
          const SizedBox(height: 15),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              children: [
                _buildTrendingCard(
                  context: context,
                  title: "Leadership Insights",
                  imageUrl: "assets/images/Trending_leadership.jpg",
                  description:
                      "Explore the most effective leadership strategies used by top executives today. This comprehensive overview provides actionable advice on managing teams, fostering a positive work culture, and driving business success through empathetic leadership.",
                ),
                const SizedBox(width: 15),
                _buildTrendingCard(
                  context: context,
                  title: "Startup Stories",
                  imageUrl: "assets/images/Trending_startup.jpg",
                  description:
                      "Hear from successful founders about their journey from an idea to a thriving business. These stories uncover the struggles, triumphs, and key lessons learned while building innovative startups from the ground up.",
                ),
                const SizedBox(width: 15),
                _buildTrendingCard(
                  context: context,
                  title: "Future of AI",
                  imageUrl: "assets/images/Trending_ai.jpg",
                  description:
                      "Delve into the rapidly evolving landscape of Artificial Intelligence. Understand how machine learning, neural networks, and generative AI are shaping our future, along with the ethical considerations and potential challenges ahead.",
                ),
                const SizedBox(width: 15),
                _buildTrendingCard(
                  context: context,
                  title: "Design Trends",
                  imageUrl: "assets/images/Trending_Design.jpg",
                  description:
                      "Stay updated with the latest trends in UI/UX and product design. This topic explores modern aesthetics, user-centric approaches, and the transition toward more immersive and accessible digital experiences.",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required String title,
    required String description,
    required String imageUrl,
  }) {
    return Container(
      height: 380,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(image: AssetImage(imageUrl), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.9), Colors.transparent],
            begin: Alignment.bottomCenter,
            end: Alignment.center,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white, width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: GestureDetector(
                onTap: () {
                  _tabController.animateTo(1);
                },
                child: const Text("Start lesson"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard({
    required BuildContext context,
    required String title,
    required String imageUrl,
    required String subItem,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SubCategoryScreen(categoryName: title),
          ),
        );
      },
      child: Container(
        width: 140,
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(
            image: AssetImage(imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              colors: [Colors.black.withOpacity(0.8), Colors.transparent],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
          ),
          padding: const EdgeInsets.all(12),
          alignment: Alignment.bottomLeft,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subItem,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTrendingCard({
    required BuildContext context,
    required String title,
    required String imageUrl,
    required String description,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                SubCategoryDetailScreen(title: title, description: description),
          ),
        );
      },
      child: Container(
        width: 160,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(
            image: AssetImage(imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              colors: [Colors.black.withOpacity(0.8), Colors.transparent],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
          ),
          padding: const EdgeInsets.all(12),
          alignment: Alignment.bottomLeft,
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
