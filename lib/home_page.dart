import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTabIndex = 0;
  final ScrollController _scrollController = ScrollController();
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final isScrolled = _scrollController.offset > 20;
    if (isScrolled != _isScrolled) {
      setState(() {
        _isScrolled = isScrolled;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<String> tabs = [
      ('🔥 HOT'),
      ('🆕 NEW'),
      ('⏳ 마감임박'),
      ('🎯 맞춤추천'),
      ('✅ 참여한 토론'),
      ('📁 종료된 투표'),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          '민심',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        actions: const [
          Icon(Icons.search, size: 30, color: Colors.black),
          SizedBox(width: 12),
          Icon(Icons.notifications_none, size: 30, color: Colors.black),
          SizedBox(width: 12),
        ],
      ),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '민심의 목소리',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '정치 이슈에 대한 국민들의 생각을 확인해보세요.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  Text(
                    '투표하고 의견을 나누며 민주주의를 경험하세요.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverAppBarDelegate(
              minHeight: 50,
              maxHeight: 50,
              child: Container(
                color: Colors.white,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: tabs.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTabIndex = index;
                        });
                      },
                      child: Chip(
                        label: Text(
                          tabs[index],
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: index == selectedTabIndex
                                ? Colors.black
                                : Colors.grey,
                          ),
                        ),
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(
                            color: index == selectedTabIndex
                                ? Colors.black
                                : Colors.grey,
                            width: index == selectedTabIndex ? 2 : 1,
                          ),
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                return VoteListItem(
                  index: index,
                  type: index % 3 == 0 ? '' : 'POLL',
                  title: _getVoteTitle(index),
                  author: _getVoteAuthor(index),
                  participants: _getParticipants(index),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: const Icon(Icons.add, size: 32),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        backgroundColor: Colors.white,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        items: [
          _customNavBarItem(Icons.home_rounded, '홈', 0),
          _customNavBarItem(Icons.analytics_rounded, '민심지도', 1),
          _customNavBarItem(Icons.trending_up_rounded, '핫뉴스', 2),
          _customNavBarItem(Icons.person_rounded, 'MY민심', 3),
        ],
        onTap: (index) {},
      ),
    );
  }
}

class VoteListItem extends StatelessWidget {
  final int index;
  final String type;
  final String title;
  final String author;
  final int participants;

  const VoteListItem({
    super.key,
    required this.index,
    required this.type,
    required this.title,
    required this.author,
    required this.participants,
  });

  @override
  Widget build(BuildContext context) {
    final isPoll = type == 'POLL';
    final bgColor = isPoll ? Colors.purple : Colors.grey.shade300;
    final labelColor = isPoll ? Colors.purple : Colors.green;
    final fieldLabel = isPoll ? '정치' : '경제';

    final dDayNumber = 3 + index;
    final dDayColor = dDayNumber <= 3 ? Colors.red : Colors.grey;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Icon(
                    isPoll ? Icons.poll : Icons.compare_arrows,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: labelColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            fieldLabel,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'D-$dDayNumber',
                          style: TextStyle(
                            fontSize: 12,
                            color: dDayColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$author · $participants명 참여중',
                      style: TextStyle(
                        fontSize: 14,
                        color: participants >= 300
                            ? Colors.deepPurple
                            : Colors.grey,
                        fontWeight: participants >= 300
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Row(children: [const Spacer()]),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, thickness: 1, color: Color(0xFFE0E0E0)),
      ],
    );
  }
}

// 헬퍼
String _getVoteTitle(int index) {
  final titles = [
    '총선에서 가장 중요한 이슈는 무엇인가요?',
    '청년 정책에 가장 필요한 변화는?',
    '현 정부의 외교 정책, 어떻게 생각하시나요?',
    '정치인 신뢰도, 어떻게 평가하시나요?',
    '지역 균형 발전을 위한 방안은?',
    '선거제도 개편, 찬성하시나요?',
    '정치자금 투명성 강화, 필요하다고 생각하시나요?',
    '정당 공천제, 개선이 필요할까요?',
    '국회의원 수, 늘려야 할까요?',
    '정치 참여 확대를 위한 방법은?',
  ];
  return titles[index % titles.length];
}

String _getVoteAuthor(int index) {
  final authors = [
    '정치토론방',
    '청년정치인',
    '시민A',
    '정치연구소',
    '사회참여자',
    '정책제안자',
    '국민패널',
    '정치칼럼',
    '시민패널',
    '정치이슈톡',
  ];
  return authors[index % authors.length];
}

int _getParticipants(int index) {
  return 120 + (index * 15) % 500; // 120 ~ 369명
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final Widget child;

  _SliverAppBarDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return SizedBox.expand(child: child);
  }

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}

BottomNavigationBarItem _customNavBarItem(
  IconData icon,
  String label,
  int index,
) {
  final isSelected = index == 0;
  return BottomNavigationBarItem(
    icon: Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(8),
      child: Icon(
        icon,
        color: isSelected ? Colors.black : Colors.grey,
        size: 28,
      ),
    ),
    label: label,
  );
}
