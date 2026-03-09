import 'package:flutter/material.dart';
import 'package:speakrise/screen/sub_category_detail_screen.dart';

class SubCategoryScreen extends StatelessWidget {
  final String categoryName;

  const SubCategoryScreen({super.key, required this.categoryName});

  List<Map<String, String>> _getCategoryData(String categoryName) {
    if (categoryName == "Motivational") {
      return [
        {
          "title": "The Power of Belief",
          "subtitle": "Discover how belief shapes your reality.",
          "description":
              "Belief is the foundation of all achievement. In this session, learn how cultivating a strong belief system can help you overcome obstacles, push past your limits, and unlock your true potential.",
        },
        {
          "title": "Goal Setting Masterclass",
          "subtitle": "Learn to set and achieve actionable goals.",
          "description":
              "Goal setting is turning the invisible into the visible. We will explore the SMART framework and how to break down massive ambitions into daily actionable steps.",
        },
        {
          "title": "Overcoming Adversity",
          "subtitle": "Turn your challenges into stepping stones.",
          "description":
              "Adversity is inevitable, but defeat is optional. Discover strategies used by top achievers to bounce back from failure and use setbacks as fuel for success.",
        },
        {
          "title": "Finding Your Why",
          "subtitle": "Uncover your deep-rooted purpose and passion.",
          "description":
              "When your why is strong enough, the how becomes easier. Let\'s dig deep into understanding your internal drive and aligning your daily actions with your core values.",
        },
        {
          "title": "Building Unbreakable Habits",
          "subtitle": "The secret to long-lasting behavioral change.",
          "description":
              "Motivation gets you started, but habit keeps you going. Learn the science of habit formation, the cue-routine-reward loop, and how to stick to your routines.",
        },
        {
          "title": "Embracing Failure",
          "subtitle": "Why failing forward is the key to growth.",
          "description":
              "Failure is just data. By shifting your perspective on what it means to fail, you can take bolder risks and accelerate your learning curve in life and business.",
        },
        {
          "title": "Time Management Tactics",
          "subtitle": "Maximize your productivity and reclaim time.",
          "description":
              "Time is your most valuable asset. Master techniques like timeboxing, the Pomodoro technique, and prioritizing tasks to get more done in less time.",
        },
        {
          "title": "The Mindset of Champions",
          "subtitle": "What separates the good from the great.",
          "description":
              "Explore the psychological habits of elite athletes and business leaders. Learn how to cultivate grit, resilience, and an unwavering belief in your abilities.",
        },
        {
          "title": "Mastering Self-Discipline",
          "subtitle": "The bridge between goals and accomplishment.",
          "description":
              "Self-discipline is choosing what you want most over what you want now. Discover actionable steps to build your willpower muscle and stay consistent.",
        },
        {
          "title": "Sustaining Long-Term Drive",
          "subtitle": "How to keep the fire burning year after year.",
          "description":
              "Burnout is real. We will discuss strategies for maintaining high levels of intrinsic motivation through varying seasons of life and shifting priorities.",
        },
      ];
    } else if (categoryName == "Business") {
      return [
        {
          "title": "Effective Leadership Skills",
          "subtitle": "Inspire and guide your team to success.",
          "description":
              "Great leaders are not just born; they are made. This topic covers the essential qualities of impactful leadership, emotional intelligence, and team empowerment.",
        },
        {
          "title": "Understanding Market Trends",
          "subtitle": "Stay ahead by anticipating market shifts.",
          "description":
              "Markets are always changing. Learn how to conduct effective market research, identify consumer trends early, and pivot your strategy for maximum advantage.",
        },
        {
          "title": "Financial Literacy 101",
          "subtitle": "The basics of managing business finances.",
          "description":
              "Numbers matter. Understand the core principles of cash flow, profit margins, balance sheets, and how to make data-driven financial decisions for your startup.",
        },
        {
          "title": "Networking and Relationships",
          "subtitle": "Your network is your net worth.",
          "description":
              "Building genuine professional relationships can open unexpected doors. Discover strategies for effective networking, both online and in-person.",
        },
        {
          "title": "The Art of Negotiation",
          "subtitle": "Create win-win situations in every deal.",
          "description":
              "Negotiation is a crucial skill in business. Learn how to advocate for your value, understand the other party\'s needs, and close deals confidently.",
        },
        {
          "title": "Scaling Your Startup",
          "subtitle": "From early traction to sustainable growth.",
          "description":
              "Growing too fast can be just as dangerous as not growing at all. Explore operational frameworks for scaling your business sustainably and hiring the right talent.",
        },
        {
          "title": "Marketing Strategies That Work",
          "subtitle": "Connect with your audience effectively.",
          "description":
              "Explore modern marketing tactics spanning SEO, content marketing, and paid advertising to build a loyal customer base and drive conversions.",
        },
        {
          "title": "Building a Brand Identity",
          "subtitle": "Stand out in a crowded marketplace.",
          "description":
              "A brand is more than just a logo. Learn how to define your brand voice, values, and visual identity to create a lasting impression on your customers.",
        },
        {
          "title": "Managing Remote Teams",
          "subtitle": "Drive productivity in a distributed workforce.",
          "description":
              "Remote work is the new normal. Discover the best tools and communication strategies for keeping remote teams aligned, motivated, and highly productive.",
        },
        {
          "title": "E-Commerce Fundamentals",
          "subtitle": "Launch and grow your online store.",
          "description":
              "The digital storefront requires unique strategies. Learn the basics of e-commerce, customer journey optimization, and streamlining your supply chain.",
        },
      ];
    } else if (categoryName == "Technology") {
      return [
        {
          "title": "The Future of AI",
          "subtitle": "How AI is changing our world.",
          "description":
              "AI is transforming industries. Understand the mechanics of machine learning, neural networks, and how generative AI is automating complex tasks globally.",
        },
        {
          "title": "Understanding Blockchain",
          "subtitle": "The tech behind decentralized systems.",
          "description":
              "Beyond cryptocurrency, blockchain technology offers incredible security and transparency. Explore how smart contracts and decentralized apps are reshaping finance and tech.",
        },
        {
          "title": "Cybersecurity Basics",
          "subtitle": "Protect your digital assets in modern age.",
          "description":
              "As technology advances, so do cyber threats. Learn the fundamentals of digital security, encryption, and how to safeguard sensitive information.",
        },
        {
          "title": "Cloud Computing Essentials",
          "subtitle": "The backbone of modern web applications.",
          "description":
              "Cloud infrastructure is everywhere. Understand the differences between IaaS, PaaS, and SaaS, and how cloud solutions offer scalability and resilience.",
        },
        {
          "title": "The Internet of Things (IoT)",
          "subtitle": "When everyday objects connect to the web.",
          "description":
              "IoT is bridging the physical and digital worlds. Explore how smart homes, connected vehicles, and industrial IoT are gathering data to improve efficiency.",
        },
        {
          "title": "Mobile App Development Trends",
          "subtitle": "What is next for mobile software.",
          "description":
              "Explore the shift towards cross-platform frameworks like Flutter and React Native, and how they compare with traditional native development in modern apps.",
        },
        {
          "title": "Data Driven Decisions",
          "subtitle": "The power of big data and analytics.",
          "description":
              "Data is the new oil. Learn how companies collect, clean, and analyze vast amounts of data to uncover insights and make strategic business decisions.",
        },
        {
          "title": "Augmented Reality (AR) & VR",
          "subtitle": "Immersive tech reshaping entertainment.",
          "description":
              "AR and VR are creating entirely new ways to interact with content. Discover the applications of spatial computing in gaming, education, and professional training.",
        },
        {
          "title": "Automation in Daily Life",
          "subtitle": "Simplify tasks with zero-code automation.",
          "description":
              "Workflow automation tools are saving thousands of hours. Learn how to use APIs and integration platforms to automate repetitive digital tasks seamlessly.",
        },
        {
          "title": "Quantum Computing Explained",
          "subtitle": "The next leap in computational power.",
          "description":
              "Classic computers have limits. Dive deeply into the world of qubits, superposition, and how quantum computing aims to solve currently unsolvable problems.",
        },
      ];
    } else if (categoryName == "Art") {
      return [
        {
          "title": "Introduction to Color Theory",
          "subtitle": "Understanding the color wheel and harmony.",
          "description":
              "Color drastically impacts emotion and perception. Learn the core principles of complementary, analogous, and triadic color schemes to elevate your visuals.",
        },
        {
          "title": "Expressive Painting Techniques",
          "subtitle": "Conveying emotion through brushstrokes.",
          "description":
              "Art is an expression of the soul. Explore different painting mediums and techniques to break away from rigid forms and paint with more freedom and feeling.",
        },
        {
          "title": "Photography Essentials",
          "subtitle": "Mastering the exposure triangle.",
          "description":
              "A great photo is no accident. Learn how aperture, shutter speed, and ISO work together to control light and capture stunning images in any environment.",
        },
        {
          "title": "Digital Art for Beginners",
          "subtitle": "Transitioning from traditional to digital mediums.",
          "description":
              "Digital art offers infinite possibilities. Discover the essential tools, software, and hardware needed to start creating incredible illustrations on your tablet or computer.",
        },
        {
          "title": "Sculpting Basics",
          "subtitle": "Bringing three-dimensional ideas to life.",
          "description":
              "Working with form and space adds a new dimension to creativity. Explore the foundational techniques of working with clay and understanding 3D proportions.",
        },
        {
          "title": "The History of Modern Art",
          "subtitle": "How the 20th century redefined creativity.",
          "description":
              "From Impressionism to Surrealism, understand how pivotal artists challenged the status quo and broke the rules of classical art to express new perspectives.",
        },
        {
          "title": "Finding Your Unique Style",
          "subtitle": "Developing a signature artistic voice.",
          "description":
              "Every artist struggles with finding their style. Learn actionable methods for studying masterworks while incrementally introducing your unique flair and perspective.",
        },
        {
          "title": "Abstract Art Concepts",
          "subtitle": "Communicating without recognizable forms.",
          "description":
              "Abstract art relies on shape, color, and texture. Dive deep into how to convey complex concepts and raw emotions without relying on realistic depictions.",
        },
        {
          "title": "Sketching Daily Habits",
          "subtitle": "Improving your skills with consistent practice.",
          "description":
              "Skill requires mileage. Discover exercises for quick daily sketches that improve your observation, speed, and muscle memory over time.",
        },
        {
          "title": "Turning Passion into Profession",
          "subtitle": "Monetizing your creative abilities.",
          "description":
              "Being an artist can also be a business. Learn how to price your work, build a portfolio, find clients, and market your art to a global audience.",
        },
      ];
    } else if (categoryName == "Historical") {
      return [
        {
          "title": "The Indus Valley Civilization",
          "subtitle": "Exploring one of the oldest human societies.",
          "description":
              "Step back thousands of years. We examine the advanced urban planning, architecture, and mysterious decline of this ancient South Asian civilization.",
        },
        {
          "title": "Roman Empire\'s Rise & Fall",
          "subtitle": "The legacy of the world\'s greatest empire.",
          "description":
              "Discover how a small city-state grew to dominate the Mediterranean world, the engineering marvels they built, and the complex factors that led to their eventual collapse.",
        },
        {
          "title": "The Renaissance Era",
          "subtitle": "The rebirth of art, science, and intellect.",
          "description":
              "After the Middle Ages came an explosion of discovery. Learn about the profound cultural shifts driven by figures like Leonardo da Vinci, Michelangelo, and Galileo.",
        },
        {
          "title": "The Industrial Revolution",
          "subtitle": "The shift from hand production to machines.",
          "description":
              "This era fundamentally changed human life. Explore how the invention of the steam engine and mechanized factories transformed society, economy, and the global landscape.",
        },
        {
          "title": "World War I Overview",
          "subtitle": "The Great War that reshaped geopolitical borders.",
          "description":
              "Understand the complex web of alliances, the devastating reality of trench warfare in the early 20th century, and how its conclusion set the stage for future conflicts.",
        },
        {
          "title": "The Great Depression",
          "subtitle": "The worldwide economic collapse of the 1930s.",
          "description":
              "Explore the causes behind the 1929 stock market crash, its profound effect on everyday people, and the sweeping government policies enacted to rebuild the economy.",
        },
        {
          "title": "World War II & Aftermath",
          "subtitle": "The global conflict that defined the modern era.",
          "description":
              "Delve into the key battles, political ideologies, and the ultimate resolution of WWII. Learn how the post-war settlements constructed the modern international order.",
        },
        {
          "title": "The Cold War Era",
          "subtitle": "The tense ideological standoff of superpowers.",
          "description":
              "For decades, the world teetered on the edge of nuclear conflict. Understand the proxy wars, espionage, and political maneuvers between the US and the Soviet Union.",
        },
        {
          "title": "The Space Race",
          "subtitle": "Humanity\'s pioneering journey into the cosmos.",
          "description":
              "The intense competition to reach space drove incredible technological advancements. Traverse the timeline from the first satellite to the historic Apollo 11 moon landing.",
        },
        {
          "title": "Modern World History",
          "subtitle": "Events shaping the 21st century landscape.",
          "description":
              "Analyze the pivotal events of recent decades, from the rise of the internet and globalization to the shifting alliances that dictate our current global dynamics.",
        },
      ];
    }

    // Fallback logic
    return List.generate(10, (index) {
      return {
        "title": "$categoryName Concept ${index + 1}",
        "subtitle": "An overview of ${categoryName.toLowerCase()} concepts.",
        "description":
            "This is an engaging and detailed paragraph exploring the core concepts of ${categoryName.toLowerCase()}. In this section, you will learn the fundamental principles, essential techniques, and real-world applications related to this topic. Mastering this will greatly enhance your overall communication and understanding.",
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> items = _getCategoryData(categoryName);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          categoryName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: items.length,
        separatorBuilder: (context, index) => const SizedBox(height: 15),
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SubCategoryDetailScreen(
                    title: item["title"]!,
                    description: item["description"]!,
                  ),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
                border: Border.all(color: Colors.grey.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["title"]!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF7417),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item["subtitle"]!,
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
