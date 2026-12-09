import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const LifeDoctorTranslatorApp());
}

class LifeDoctorTranslatorApp extends StatefulWidget {
  const LifeDoctorTranslatorApp({super.key});

  @override
  State<LifeDoctorTranslatorApp> createState() =>
      _LifeDoctorTranslatorAppState();
}

class _LifeDoctorTranslatorAppState extends State<LifeDoctorTranslatorApp> {
  ThemeMode _themeMode = ThemeMode.light;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool('life_doctor_dark_mode') ?? false;
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  Future<void> _toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final nextDark = _themeMode != ThemeMode.dark;
    await prefs.setBool('life_doctor_dark_mode', nextDark);
    setState(() {
      _themeMode = nextDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    const primaryTeal = Color(0xFF0A6C66);
    const secondaryNavy = Color(0xFF163A5F);

    return MaterialApp(
      title: 'مترجم طبيب الحياة',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar', 'SA'),
      supportedLocales: const [Locale('ar', 'SA'), Locale('en', 'US')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryTeal,
          primary: primaryTeal,
          secondary: secondaryNavy,
          surface: const Color(0xFFF3F6F9),
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F6F9),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2DD4BF),
          brightness: Brightness.dark,
          primary: const Color(0xFF2DD4BF),
          secondary: const Color(0xFF38BDF8),
          surface: const Color(0xFF0F172A),
        ),
        scaffoldBackgroundColor: const Color(0xFF0B1120),
        cardTheme: CardThemeData(
          color: const Color(0xFF162033),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFF26334D)),
          ),
        ),
      ),
      home: MainShellScreen(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

// ==================== نماذج البيانات ====================

class DictionaryEntry {
  final String id;
  final String type;
  final String termEn;
  final String termAr;
  final List<String> synonyms;
  final String specialty;
  final String root;
  final String definitionEn;
  final String definitionAr;

  DictionaryEntry({
    required this.id,
    required this.type,
    required this.termEn,
    required this.termAr,
    required this.synonyms,
    required this.specialty,
    required this.root,
    required this.definitionEn,
    required this.definitionAr,
  });

  factory DictionaryEntry.fromJson(Map<String, dynamic> json) {
    return DictionaryEntry(
      id: json['id'].toString(),
      type: json['type'] ?? 'term',
      termEn: json['term_en'] ?? '',
      termAr: json['term_ar'] ?? '',
      synonyms: List<String>.from(json['synonyms'] ?? []),
      specialty: json['specialty'] ?? '',
      root: json['root'] ?? '',
      definitionEn: json['definition_en'] ?? '',
      definitionAr: json['definition_ar'] ?? '',
    );
  }
}

class DiseaseEntry {
  final String id;
  final String categoryEn;
  final String categoryAr;
  final String nameEn;
  final String nameAr;
  final String causativeAgentEn;
  final String causativeAgentAr;
  final String diagnosticsEn;
  final String diagnosticsAr;
  final String preventionEn;
  final String preventionAr;
  final String treatmentEn;
  final String treatmentAr;
  final String nursingCareEn;
  final String nursingCareAr;

  DiseaseEntry({
    required this.id,
    required this.categoryEn,
    required this.categoryAr,
    required this.nameEn,
    required this.nameAr,
    required this.causativeAgentEn,
    required this.causativeAgentAr,
    required this.diagnosticsEn,
    required this.diagnosticsAr,
    required this.preventionEn,
    required this.preventionAr,
    required this.treatmentEn,
    required this.treatmentAr,
    required this.nursingCareEn,
    required this.nursingCareAr,
  });

  factory DiseaseEntry.fromJson(Map<String, dynamic> json) {
    return DiseaseEntry(
      id: json['id'].toString(),
      categoryEn: json['category_en'] ?? '',
      categoryAr: json['category_ar'] ?? '',
      nameEn: json['name_en'] ?? '',
      nameAr: json['name_ar'] ?? '',
      causativeAgentEn: json['causative_agent_en'] ?? '',
      causativeAgentAr: json['causative_agent_ar'] ?? '',
      diagnosticsEn: json['diagnostics_en'] ?? '',
      diagnosticsAr: json['diagnostics_ar'] ?? '',
      preventionEn: json['prevention_en'] ?? '',
      preventionAr: json['prevention_ar'] ?? '',
      treatmentEn: json['treatment_en'] ?? '',
      treatmentAr: json['treatment_ar'] ?? '',
      nursingCareEn: json['nursing_care_en'] ?? '',
      nursingCareAr: json['nursing_care_ar'] ?? '',
    );
  }
}

// ==================== الشاشة الرئيسية ====================

class MainShellScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const MainShellScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;
  List<DictionaryEntry> _dictionary = [];
  List<DiseaseEntry> _diseases = [];
  List<String> _savedIds = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAllData();
  }

  Future<void> _loadAllData() async {
    final raw = await rootBundle.loadString('assets/data/life_doctor_db.json');
    final Map<String, dynamic> parsed = json.decode(raw);
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _dictionary = (parsed['dictionary'] as List)
          .map((e) => DictionaryEntry.fromJson(e))
          .toList();
      _diseases = (parsed['diseases'] as List)
          .map((e) => DiseaseEntry.fromJson(e))
          .toList();
      _savedIds = prefs.getStringList('life_doctor_saved') ?? [];
      _isLoading = false;
    });

    final accepted = prefs.getBool('life_doctor_disclaimer') ?? false;
    if (!accepted && mounted) {
      _showDisclaimerDialog(prefs);
    }
  }

  void _showDisclaimerDialog(SharedPreferences prefs) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.verified_user_rounded, color: Color(0xFF0A6C66)),
            SizedBox(width: 8),
            Expanded(child: Text('إخلاء المسؤولية الطبية')),
          ],
        ),
        content: const Text(
          'تطبيق «مترجم طبيب الحياة» مرجع علمي وتعليمي ولغوي للمصطلحات الطبية والاختصارات والبروتوكولات التمريضية والسريرية.\n\n'
          'المحتوى المقدم لغرض التعليم والدعم المعرفي ولا يُعد بديلاً عن التشخيص الطبي المباشر أو القرار السريري للطبيب المعالج.',
          style: TextStyle(height: 1.55),
        ),
        actions: [
          FilledButton(
            onPressed: () async {
              await prefs.setBool('life_doctor_disclaimer', true);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('موافق ومتابعة'),
          ),
        ],
      ),
    );
  }

  Future<void> _toggleSave(String id) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_savedIds.contains(id)) {
        _savedIds.remove(id);
      } else {
        _savedIds.add(id);
      }
    });
    await prefs.setStringList('life_doctor_saved', _savedIds);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final screens = [
      DictionaryTab(
        entries: _dictionary,
        savedIds: _savedIds,
        onToggleSave: _toggleSave,
      ),
      DiseasesTab(
        diseases: _diseases,
        savedIds: _savedIds,
        onToggleSave: _toggleSave,
      ),
      FavoritesTab(
        dictionary:
            _dictionary.where((e) => _savedIds.contains(e.id)).toList(),
        diseases: _diseases.where((e) => _savedIds.contains(e.id)).toList(),
        savedIds: _savedIds,
        onToggleSave: _toggleSave,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: widget.isDarkMode
                  ? [const Color(0xFF0F172A), const Color(0xFF115E59)]
                  : [
                      const Color(0xFF064E4A),
                      const Color(0xFF0A6C66),
                      const Color(0xFF115E8A)
                    ],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
        ),
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.medical_services_rounded, size: 26),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'مترجم طبيب الحياة',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
                  ),
                  Text(
                    'Life Doctor Translator • المرجع السريري والتمريضي',
                    style: TextStyle(fontSize: 11, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: widget.isDarkMode ? 'الوضع النهاري' : 'الوضع الليلي',
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
            ),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.translate_rounded),
            label: 'المترجم والاختصارات',
          ),
          const NavigationDestination(
            icon: Icon(Icons.biotech_rounded),
            label: 'الأمراض والتمريض',
          ),
          const NavigationDestination(
            icon: Badge(
              isLabelVisible: false,
              child: Icon(Icons.bookmark_border_rounded),
            ),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'المحفوظات',
          ),
        ].asMap().entries.map((entry) {
          if (entry.key == 2) {
            return NavigationDestination(
              icon: Badge(
                isLabelVisible: _savedIds.isNotEmpty,
                label: Text('${_savedIds.length}'),
                child: const Icon(Icons.bookmark_border_rounded),
              ),
              selectedIcon: const Icon(Icons.bookmark_rounded),
              label: 'المحفوظات',
            );
          }
          return entry.value;
        }).toList(),
      ),
    );
  }
}

// ==================== التبويب الأول: القاموس والاختصارات ====================

class DictionaryTab extends StatefulWidget {
  final List<DictionaryEntry> entries;
  final List<String> savedIds;
  final Function(String) onToggleSave;

  const DictionaryTab({
    super.key,
    required this.entries,
    required this.savedIds,
    required this.onToggleSave,
  });

  @override
  State<DictionaryTab> createState() => _DictionaryTabState();
}

class _DictionaryTabState extends State<DictionaryTab> {
  String _query = '';
  String _typeFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final q = _query.trim().toLowerCase();
    final filtered = widget.entries.where((item) {
      if (_typeFilter != 'all' && item.type != _typeFilter) return false;
      if (q.isEmpty) return true;
      return item.termEn.toLowerCase().contains(q) ||
          item.termAr.toLowerCase().contains(q) ||
          item.specialty.toLowerCase().contains(q) ||
          item.definitionEn.toLowerCase().contains(q) ||
          item.definitionAr.toLowerCase().contains(q) ||
          item.synonyms.any((s) => s.toLowerCase().contains(q));
    }).toList();

    return Column(
      children: [
        Container(
          color: isDark ? const Color(0xFF111827) : Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            children: [
              TextField(
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'ابحث بمصطلح، اختصار (STAT, NPO)، ترجمة أو مرادف...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  filled: true,
                  fillColor: isDark
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFF1F5F9),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _chip('all', 'الكل (${widget.entries.length})'),
                  const SizedBox(width: 8),
                  _chip('term', 'المصطلحات'),
                  const SizedBox(width: 8),
                  _chip('abbr', 'الاختصارات'),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? const Center(child: Text('لا توجد نتائج مطابقة لبحثك'))
              : ListView.builder(
                  padding: const EdgeInsets.all(14),
                  itemCount: filtered.length,
                  itemBuilder: (context, idx) {
                    final item = filtered[idx];
                    final isSaved = widget.savedIds.contains(item.id);
                    return _DictionaryCard(
                      item: item,
                      isSaved: isSaved,
                      onToggleSave: () => widget.onToggleSave(item.id),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _chip(String key, String label) {
    final active = _typeFilter == key;
    return ChoiceChip(
      label: Text(label),
      selected: active,
      onSelected: (_) => setState(() => _typeFilter = key),
    );
  }
}

class _DictionaryCard extends StatelessWidget {
  final DictionaryEntry item;
  final bool isSaved;
  final VoidCallback onToggleSave;

  const _DictionaryCard({
    required this.item,
    required this.isSaved,
    required this.onToggleSave,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isAbbr = item.type == 'abbr';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isAbbr
                        ? (isDark
                            ? Colors.indigo.shade900
                            : Colors.indigo.shade50)
                        : (isDark ? Colors.teal.shade900 : Colors.teal.shade50),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    isAbbr ? 'اختصار | Abbreviation' : 'مصطلح | Term',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: isAbbr
                          ? (isDark
                              ? Colors.indigo.shade200
                              : Colors.indigo.shade800)
                          : (isDark
                              ? Colors.teal.shade200
                              : Colors.teal.shade800),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.specialty,
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.copy_rounded, size: 20),
                  onPressed: () {
                    Clipboard.setData(
                      ClipboardData(text: '${item.termEn} -${item.termAr}'),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('تم نسخ المصطلح والترجمة'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(
                    isSaved
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: isSaved ? Theme.of(context).colorScheme.primary : null,
                  ),
                  onPressed: onToggleSave,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              item.termAr,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                item.termEn,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(item.definitionAr,
                style: const TextStyle(fontSize: 13.5, height: 1.45)),
            const SizedBox(height: 4),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                item.definitionEn,
                style: TextStyle(
                    fontSize: 13, color: Colors.grey.shade500, height: 1.45),
              ),
            ),
            if (item.root.isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'الجذر والتحليل اللغوي: ${item.root}',
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ),
            ],
            if (item.synonyms.isNotEmpty) ...[
              const SizedBox(height: 10),
              const Text(
                'المرادفات الطبية (Synonyms):',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: item.synonyms
                    .map(
                      (s) => Chip(
                        label: Text(s, style: const TextStyle(fontSize: 12)),
                        visualDensity: VisualDensity.compact,
                      ),
                    )
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ==================== التبويب الثاني: موسوعة الأمراض والتمريض ====================

class DiseasesTab extends StatefulWidget {
  final List<DiseaseEntry> diseases;
  final List<String> savedIds;
  final Function(String) onToggleSave;

  const DiseasesTab({
    super.key,
    required this.diseases,
    required this.savedIds,
    required this.onToggleSave,
  });

  @override
  State<DiseasesTab> createState() => _DiseasesTabState();
}

class _DiseasesTabState extends State<DiseasesTab> {
  String _search = '';
  String _selectedCategory = 'الكل';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final categories = <String>{'الكل'};
    for (final d in widget.diseases) {
      categories.add(d.categoryAr);
    }

    final q = _search.trim().toLowerCase();
    final filtered = widget.diseases.where((d) {
      if (_selectedCategory != 'الكل' && d.categoryAr != _selectedCategory) {
        return false;
      }
      if (q.isEmpty) return true;
      return d.nameEn.toLowerCase().contains(q) ||
          d.nameAr.toLowerCase().contains(q) ||
          d.causativeAgentEn.toLowerCase().contains(q) ||
          d.causativeAgentAr.toLowerCase().contains(q) ||
          d.categoryAr.toLowerCase().contains(q) ||
          d.categoryEn.toLowerCase().contains(q);
    }).toList();

    return Column(
      children: [
        Container(
          color: isDark ? const Color(0xFF111827) : Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            children: [
              TextField(
                onChanged: (v) => setState(() => _search = v),
                decoration: InputDecoration(
                  hintText: 'ابحث باسم المرض أو نوع البكتيريا المسببة...',
                  prefixIcon: const Icon(Icons.coronavirus_rounded),
                  filled: true,
                  fillColor: isDark
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFF1F5F9),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, idx) {
                    final cat = categories.elementAt(idx);
                    final active = _selectedCategory == cat;
                    return ChoiceChip(
                      label: Text(cat, style: const TextStyle(fontSize: 12)),
                      selected: active,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = cat),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? const Center(child: Text('لا توجد أمراض مطابقة للبحث'))
              : ListView.builder(
                  padding: const EdgeInsets.all(14),
                  itemCount: filtered.length,
                  itemBuilder: (context, idx) {
                    final disease = filtered[idx];
                    final isSaved = widget.savedIds.contains(disease.id);
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DiseaseDetailScreen(
                                disease: disease,
                                isSaved: isSaved,
                                onToggleSave: () =>
                                    widget.onToggleSave(disease.id),
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? const Color(0xFF1E3A5F)
                                          : const Color(0xFFE0F2FE),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      '${disease.categoryAr} \vert{}${disease.categoryEn}',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: isDark
                                            ? const Color(0xFF7DD3FC)
                                            : const Color(0xFF0369A1),
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  Icon(
                                    isSaved
                                        ? Icons.bookmark_rounded
                                        : Icons.bookmark_border_rounded,
                                    color: isSaved
                                        ? Theme.of(context).colorScheme.primary
                                        : Colors.grey,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                disease.nameAr,
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              Directionality(
                                textDirection: TextDirection.ltr,
                                child: Text(
                                  disease.nameEn,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(Icons.bug_report_rounded,
                                      size: 16, color: Colors.deepOrange),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      disease.causativeAgentAr,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          fontSize: 12.5,
                                          color: Colors.grey.shade500),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    'البكتيريا • التشخيص • الوقاية • العلاج • التمريض',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.bold,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(Icons.arrow_forward_ios_rounded,
                                      size: 12,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

// ==================== شاشة تفاصيل المرض الكاملة ====================

class DiseaseDetailScreen extends StatefulWidget {
  final DiseaseEntry disease;
  final bool isSaved;
  final VoidCallback onToggleSave;

  const DiseaseDetailScreen({
    super.key,
    required this.disease,
    required this.isSaved,
    required this.onToggleSave,
  });

  @override
  State<DiseaseDetailScreen> createState() => _DiseaseDetailScreenState();
}

class _DiseaseDetailScreenState extends State<DiseaseDetailScreen> {
  String _langMode = 'both'; // both | ar | en

  @override
  Widget build(BuildContext context) {
    final disease = widget.disease;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A6C66),
        foregroundColor: Colors.white,
        title: Text(disease.nameAr, style: const TextStyle(fontSize: 17)),
        actions: [
          IconButton(
            icon: const Icon(Icons.copy_all_rounded),
            tooltip: 'نسخ الملف السريري والتمريضي',
            onPressed: () {
              final report = '''
${disease.nameEn} \vert{}${disease.nameAr}
Category: ${disease.categoryEn} (${disease.categoryAr})

[Causative Agent / نوع البكتيريا والمسبب]
${disease.causativeAgentEn}${disease.causativeAgentAr}

[Diagnostics / الفحوصات والتشخيص]
${disease.diagnosticsEn}${disease.diagnosticsAr}

[Prevention / الوقاية]
${disease.preventionEn}${disease.preventionAr}

[Treatment / العلاج]
${disease.treatmentEn}${disease.treatmentAr}

[Nursing Care / الإجراءات التمريضية]
${disease.nursingCareEn}${disease.nursingCareAr}
''';
              Clipboard.setData(ClipboardData(text: report));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم نسخ ملف المرض بالكامل')),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF064E4A), Color(0xFF0A6C66), Color(0xFF115E8A)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${disease.categoryAr} •${disease.categoryEn}',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 6),
                Text(
                  disease.nameAr,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    disease.nameEn,
                    style: const TextStyle(
                      color: Color(0xFF99F6E4),
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'both', label: Text('ثنائي اللغة')),
              ButtonSegment(value: 'ar', label: Text('عربي فقط')),
              ButtonSegment(value: 'en', label: Text('English Only')),
            ],
            selected: {_langMode},
            onSelectionChanged: (s) => setState(() => _langMode = s.first),
          ),
          const SizedBox(height: 14),

          _BilingualClinicalSection(
            icon: Icons.bug_report_rounded,
            accentColor: const Color(0xFFD97706),
            titleAr: 'نوع البكتيريا / العامل المسبب',
            titleEn: 'Causative Agent / Bacteriology',
            contentEn: disease.causativeAgentEn,
            contentAr: disease.causativeAgentAr,
            langMode: _langMode,
          ),
          _BilingualClinicalSection(
            icon: Icons.biotech_rounded,
            accentColor: const Color(0xFF2563EB),
            titleAr: 'الفحوصات والتشخيص',
            titleEn: 'Diagnostics & Laboratory Tests',
            contentEn: disease.diagnosticsEn,
            contentAr: disease.diagnosticsAr,
            langMode: _langMode,
          ),
          _BilingualClinicalSection(
            icon: Icons.shield_rounded,
            accentColor: const Color(0xFF059669),
            titleAr: 'الوقاية ومكافحة العدوى',
            titleEn: 'Prevention & Prophylaxis',
            contentEn: disease.preventionEn,
            contentAr: disease.preventionAr,
            langMode: _langMode,
          ),
          _BilingualClinicalSection(
            icon: Icons.medication_rounded,
            accentColor: const Color(0xFF7C3AED),
            titleAr: 'الخطة العلاجية والأدوية',
            titleEn: 'Medical Treatment & Pharmacology',
            contentEn: disease.treatmentEn,
            contentAr: disease.treatmentAr,
            langMode: _langMode,
          ),
          _BilingualClinicalSection(
            icon: Icons.health_and_safety_rounded,
            accentColor: const Color(0xFF0D9488),
            titleAr: 'الإجراءات والرعاية التمريضية الخاصة',
            titleEn: 'Specialized Nursing Care & Interventions',
            contentEn: disease.nursingCareEn,
            contentAr: disease.nursingCareAr,
            langMode: _langMode,
          ),
        ],
      ),
    );
  }
}

class _BilingualClinicalSection extends StatelessWidget {
  final IconData icon;
  final Color accentColor;
  final String titleAr;
  final String titleEn;
  final String contentEn;
  final String contentAr;
  final String langMode;

  const _BilingualClinicalSection({
    required this.icon,
    required this.accentColor,
    required this.titleAr,
    required this.titleEn,
    required this.contentEn,
    required this.contentAr,
    required this.langMode,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: accentColor.withValues(alpha: 0.14),
                  child: Icon(icon, size: 18, color: accentColor),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titleAr,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: accentColor,
                        ),
                      ),
                      Text(
                        titleEn,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            if (langMode == 'both' || langMode == 'en') ...[
              Directionality(
                textDirection: TextDirection.ltr,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF0F172A)
                        : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    contentEn,
                    style: const TextStyle(
                      fontSize: 13.5,
                      height: 1.55,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              if (langMode == 'both') const SizedBox(height: 10),
            ],
            if (langMode == 'both' || langMode == 'ar') ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: isDark ? 0.14 : 0.06),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  contentAr,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ==================== التبويب الثالث: المحفوظات ====================

class FavoritesTab extends StatelessWidget {
  final List<DictionaryEntry> dictionary;
  final List<DiseaseEntry> diseases;
  final List<String> savedIds;
  final Function(String) onToggleSave;

  const FavoritesTab({
    super.key,
    required this.dictionary,
    required this.diseases,
    required this.savedIds,
    required this.onToggleSave,
  });

  @override
  Widget build(BuildContext context) {
    if (dictionary.isEmpty && diseases.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.bookmark_border_rounded, size: 56, color: Colors.grey),
            SizedBox(height: 10),
            Text('لا توجد عناصر محفوظة في المفضلة بعد'),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        if (diseases.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text('الأمراض المحفوظة',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          ...diseases.map(
            (d) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                title: Text(d.nameAr,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(d.nameEn),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () => onToggleSave(d.id),
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DiseaseDetailScreen(
                      disease: d,
                      isSaved: true,
                      onToggleSave: () => onToggleSave(d.id),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
        if (dictionary.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text('المصطلحات والاختصارات المحفوظة',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          ...dictionary.map(
            (item) => _DictionaryCard(
              item: item,
              isSaved: true,
              
