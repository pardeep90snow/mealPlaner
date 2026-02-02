import 'package:flutter/material.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 30),

              /// 🔹 Top Icon
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                ),
                child: Icon(Icons.workspace_premium,
                    size: 40, color: Theme.of(context).colorScheme.primary),
              ),

              const SizedBox(height: 25),

              /// 🔹 Title
              Text(
                "Go Premium",
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              const SizedBox(height: 8),

              const Text(
                "Unlock your full personalized AI meal plan",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              /// 🔹 Features List
              const FeatureTile(
                icon: Icons.restaurant_menu,
                text: "Full weekly meal plans",
              ),
              const FeatureTile(
                icon: Icons.shopping_cart,
                text: "Auto grocery list",
              ),
              const FeatureTile(
                icon: Icons.local_fire_department,
                text: "Calorie & nutrition tracking",
              ),
              const FeatureTile(
                icon: Icons.autorenew,
                text: "Unlimited AI meal swaps",
              ),

              const Spacer(),

              /// 🔹 Pricing Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5))
                  ],
                ),
                child: Column(
                  children: [
                    const Text("Monthly Plan",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text("₹149/month",
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(color: Theme.of(context).colorScheme.primary)),
                    const SizedBox(height: 4),
                    const Text("Cancel anytime"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// 🔹 CTA Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // integrate payment later
                  },
                  child: const Text("Start Membership"),
                ),
              ),

              const SizedBox(height: 12),

              /// 🔹 Secondary Option
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Maybe Later"),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}


class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String text;

  const FeatureTile({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 14),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}
