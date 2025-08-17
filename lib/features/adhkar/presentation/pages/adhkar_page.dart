
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_flutter/core/constants/colors.dart';
import 'package:quran_flutter/features/adhkar/presentation/bloc/adhkar_bloc.dart';
import 'package:quran_flutter/features/adhkar/presentation/bloc/adhkar_event.dart';
import 'package:quran_flutter/features/adhkar/presentation/bloc/adhkar_state.dart';
import 'package:quran_flutter/features/adhkar/presentation/widgets/dhikr_card.dart';

class AdhkarPage extends StatefulWidget {
  const AdhkarPage({super.key});

  @override
  State<AdhkarPage> createState() => _AdhkarPageState();
}

class _AdhkarPageState extends State<AdhkarPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _currentTabIndex = _tabController.index;
      });
      _loadAdhkarForTab(_currentTabIndex);
    });
    
    // Load initial adhkar
    _loadAdhkarForTab(0);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadAdhkarForTab(int tabIndex) {
    switch (tabIndex) {
      case 0:
        context.read<AdhkarBloc>().add(LoadMorningAdhkar());
        break;
      case 1:
        context.read<AdhkarBloc>().add(LoadEveningAdhkar());
        break;
      case 2:
        context.read<AdhkarBloc>().add(LoadAfterPrayerAdhkar());
        break;
      case 3:
        context.read<AdhkarBloc>().add(LoadBeforeSleepAdhkar());
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adhkar'),
        backgroundColor: AppColors.secondary,
        foregroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'Morning'),
            Tab(text: 'Evening'),
            Tab(text: 'After Prayer'),
            Tab(text: 'Before Sleep'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildAdhkarList('morning'),
          _buildAdhkarList('evening'),
          _buildAdhkarList('after_prayer'),
          _buildAdhkarList('before_sleep'),
        ],
      ),
    );
  }

  Widget _buildAdhkarList(String category) {
    return BlocBuilder<AdhkarBloc, AdhkarState>(
      builder: (context, state) {
        if (state is AdhkarLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.secondary,
            ),
          );
        } else if (state is AdhkarError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'Error: ${state.message}',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    _loadAdhkarForTab(_currentTabIndex);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        } else if (state is AdhkarLoaded && state.category == category) {
          if (state.adhkar.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No adhkar available for this category',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }
          
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.adhkar.length,
            itemBuilder: (context, index) {
              final dhikr = state.adhkar[index];
              return DhikrCard(dhikr: dhikr);
            },
          );
        }
        
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.favorite_border,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'Select a category to view adhkar',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }
}
