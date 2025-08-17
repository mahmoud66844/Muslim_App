
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_flutter/core/constants/colors.dart';
import 'package:quran_flutter/features/quran/presentation/bloc/quran_bloc.dart';
import 'package:quran_flutter/features/quran/presentation/bloc/quran_event.dart';
import 'package:quran_flutter/features/quran/presentation/bloc/quran_state.dart';
import 'package:quran_flutter/features/quran/presentation/widgets/surah_list_item.dart';
import 'package:quran_flutter/features/quran/presentation/widgets/ayah_list_item.dart';

class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    context.read<QuranBloc>().add(LoadAllSurahs());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _isSearching = query.isNotEmpty;
    });

    if (query.isNotEmpty) {
      context.read<QuranBloc>().add(SearchAyahs(query));
    } else {
      context.read<QuranBloc>().add(LoadAllSurahs());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quran'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search by surah name or verse...',
                hintStyle: const TextStyle(color: Colors.white70),
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                suffixIcon: _isSearching
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.white70),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      )
                    : null,
                filled: true,
                fillColor: AppColors.primary.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          
          // Content
          Expanded(
            child: BlocBuilder<QuranBloc, QuranState>(
              builder: (context, state) {
                if (state is QuranLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  );
                } else if (state is QuranError) {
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
                            context.read<QuranBloc>().add(LoadAllSurahs());
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                } else if (state is QuranLoaded) {
                  if (_isSearching && state.ayahs != null) {
                    // Show search results
                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.ayahs!.length,
                      itemBuilder: (context, index) {
                        final ayah = state.ayahs![index];
                        return AyahListItem(ayah: ayah);
                      },
                    );
                  } else {
                    // Show surah list
                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.surahs.length,
                      itemBuilder: (context, index) {
                        final surah = state.surahs[index];
                        return SurahListItem(
                          surah: surah,
                          onTap: () {
                            context.read<QuranBloc>().add(
                              LoadAyahsBySurah(surah.number),
                            );
                          },
                        );
                      },
                    );
                  }
                }
                
                return const Center(
                  child: Text('No data available'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
