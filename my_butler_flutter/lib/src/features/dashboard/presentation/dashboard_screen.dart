import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../theme/app_theme.dart';
import '../../subscriptions/data/subscription_provider.dart';
import '../../subscriptions/presentation/add_subscription_screen.dart';
import '../../ai/presentation/ai_chat_screen.dart';
import '../../user/presentation/profile_screen.dart';
import 'package:my_butler_client/my_butler_client.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncSubscriptions = ref.watch(subscriptionListProvider);
    final monthlySpend = ref.watch(monthlySpendProvider);
    
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Butler'),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProfileScreen()));
              },
              icon: const Icon(Icons.account_circle),
            ),
            IconButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AiChatScreen()));
              },
              icon: const Icon(Icons.psychology),
            ),
            IconButton(onPressed: () {
              ref.refresh(subscriptionListProvider);
            }, icon: const Icon(Icons.refresh))
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Upcoming'),
              Tab(text: 'All Records'),
            ],
          ),
        ),
        body: asyncSubscriptions.when(
          data: (subscriptions) {
            if (subscriptions.isEmpty) {
               return Center(
                 child: Column(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     const Text('No subscriptions yet.'),
                     const SizedBox(height: 16),
                     ElevatedButton(onPressed: () {
                       Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddEditSubscriptionScreen()));
                     }, child: const Text('Add Subscription'))
                   ],
                 ),
               );
            }
            return TabBarView(
              children: [
                _buildUpcomingView(context, ref, monthlySpend),
                _buildAllRecordsView(context, subscriptions),
              ],
            );
          },
          error: (err, stack) => Center(child: Text('Error: $err')),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
             Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddEditSubscriptionScreen()));
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildUpcomingView(BuildContext context, WidgetRef ref, double spend) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildSummaryCard(context, spend),
        const SizedBox(height: 24),
        const Text('Upcoming Renewals (30 Days)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildUpcomingList(context, ref),
      ],
    );
  }

  Widget _buildAllRecordsView(BuildContext context, List<Subscription> subscriptions) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: subscriptions.length,
      itemBuilder: (context, index) {
        final sub = subscriptions[index];
        return _buildSubscriptionTile(context, sub);
      },
    );
  }

  Widget _buildSummaryCard(BuildContext context, double spend) {
    final currencyFormat = NumberFormat.simpleCurrency();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
           children: [
             const Text('Monthly Recurring Spend', style: TextStyle(color: Colors.grey)),
             const SizedBox(height: 8),
             Text(
               currencyFormat.format(spend),
               style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                 fontWeight: FontWeight.bold,
                 color: Theme.of(context).colorScheme.primary,
               ),
             ),
           ],
        ),
      ),
    );
  }

  Widget _buildUpcomingList(BuildContext context, WidgetRef ref) {
    final upcoming = ref.watch(upcomingRenewalsProvider);
    if (upcoming.isEmpty) return const Text('No upcoming renewals.');
    
    return Column(
      children: upcoming.map((sub) => _buildSubscriptionTile(context, sub)).toList(),
    );
  }

  Widget _buildSubscriptionTile(BuildContext context, Subscription sub) {
    Color statusColor = Colors.green;
    if (sub.status == 'cancelled' || sub.status == 'paused') {
      statusColor = Colors.amber;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(Icons.circle, color: statusColor, size: 12),
        title: Text(sub.name),
        subtitle: Text('${sub.category} • ${DateFormat.yMMMd().format(sub.renewalDate)}'),
        trailing: Text('\$${sub.amount}'),
        onTap: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => AddEditSubscriptionScreen(subscription: sub)));
        },
      ),
    );
  }
}
