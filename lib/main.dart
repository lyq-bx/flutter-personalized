import 'package:flutter/material.dart';

void main() {
  runApp(const MagicHelloApp());
}

class MagicHelloApp extends StatelessWidget {
  const MagicHelloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '巴拉巴拉小魔仙 - 全班打卡',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF69B4),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFF69B4),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFFFF1493),
          foregroundColor: Colors.white,
        ),
      ),
      home: const MagicHomePage(),
    );
  }
}

class Classmate {
  final String id;
  final String name;
  final String studentId;
  final bool isCheckedIn;
  final int checkInCount;

  Classmate({
    required this.id,
    required this.name,
    required this.studentId,
    required this.isCheckedIn,
    required this.checkInCount,
  });

  Classmate copyWith({
    String? id,
    String? name,
    String? studentId,
    bool? isCheckedIn,
    int? checkInCount,
  }) {
    return Classmate(
      id: id ?? this.id,
      name: name ?? this.name,
      studentId: studentId ?? this.studentId,
      isCheckedIn: isCheckedIn ?? this.isCheckedIn,
      checkInCount: checkInCount ?? this.checkInCount,
    );
  }
}

class MagicHomePage extends StatefulWidget {
  const MagicHomePage({super.key});

  @override
  State<MagicHomePage> createState() => _MagicHomePageState();
}

class _MagicHomePageState extends State<MagicHomePage> {
  int magicPower = 0;
  int todayCheckInCount = 0;
  bool showClassList = false;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  String nextStudentId = '20231060110';

  List<Classmate> classmates = [
    Classmate(id: '1', name: '雷雅倩', studentId: '20231060118', isCheckedIn: false, checkInCount: 5),
    Classmate(id: '2', name: '张小雨', studentId: '20231060101', isCheckedIn: true, checkInCount: 8),
    Classmate(id: '3', name: '李明辉', studentId: '20231060102', isCheckedIn: true, checkInCount: 6),
    Classmate(id: '4', name: '王美琪', studentId: '20231060103', isCheckedIn: false, checkInCount: 4),
    Classmate(id: '5', name: '陈浩然', studentId: '20231060104', isCheckedIn: true, checkInCount: 7),
    Classmate(id: '6', name: '刘思琪', studentId: '20231060105', isCheckedIn: false, checkInCount: 3),
    Classmate(id: '7', name: '赵子轩', studentId: '20231060106', isCheckedIn: true, checkInCount: 9),
    Classmate(id: '8', name: '孙晓彤', studentId: '20231060107', isCheckedIn: true, checkInCount: 6),
    Classmate(id: '9', name: '周俊杰', studentId: '20231060108', isCheckedIn: false, checkInCount: 2),
    Classmate(id: '10', name: '吴佳怡', studentId: '20231060109', isCheckedIn: true, checkInCount: 8),
  ];

  void castMagic() {
    setState(() {
      magicPower += 1;
    });
  }

  void toggleCheckIn(int index) {
    setState(() {
      Classmate classmate = classmates[index];
      if (!classmate.isCheckedIn) {
        classmates[index] = classmate.copyWith(
          isCheckedIn: true,
          checkInCount: classmate.checkInCount + 1,
        );
        todayCheckInCount += 1;
      } else {
        classmates[index] = classmate.copyWith(
          isCheckedIn: false,
          checkInCount: classmate.checkInCount - 1,
        );
        todayCheckInCount -= 1;
      }
    });
  }

  void toggleClassList() {
    setState(() {
      showClassList = !showClassList;
    });
  }

  void addClassmate() {
    String name = _nameController.text.trim();
    String studentId = _idController.text.trim();
    
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请输入同学姓名！')),
      );
      return;
    }

    setState(() {
      classmates.add(Classmate(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        studentId: studentId.isNotEmpty ? studentId : nextStudentId,
        isCheckedIn: false,
        checkInCount: 0,
      ));
      
      int currentId = int.parse(nextStudentId);
      nextStudentId = (currentId + 1).toString();
    });

    _nameController.clear();
    _idController.clear();
  }

  void removeClassmate(int index) {
    setState(() {
      Classmate removed = classmates[index];
      if (removed.isCheckedIn) {
        todayCheckInCount -= 1;
      }
      classmates.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.auto_awesome, size: 28),
            SizedBox(width: 8),
            Text('✨ 巴拉巴拉小魔仙 ✨'),
            SizedBox(width: 8),
            Icon(Icons.auto_awesome, size: 28),
          ],
        ),
        centerTitle: true,
        toolbarHeight: 60,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFB6C1),
              Color(0xFFFF69B4),
              Color(0xFFFF1493),
            ],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 20),
            const Center(
              child: Icon(
                Icons.auto_fix_high,
                size: 100,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  '🌟 魔法时刻降临！🌟',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF1493),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 3,
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    '✨ 小魔仙档案 ✨',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF1493),
                    ),
                  ),
                  const SizedBox(height: 15),
                  _buildInfoRow('👤 姓名', '雷雅倩'),
                  const SizedBox(height: 8),
                  _buildInfoRow('📚 学号', '20231060118'),
                  const SizedBox(height: 8),
                  _buildInfoRow('🎀 魔法学院', '第一组'),
                  const SizedBox(height: 8),
                  _buildInfoRow('🏆 累计打卡', '${classmates.firstWhere((c) => c.name == '雷雅倩', orElse: () => Classmate(id: '0', name: '', studentId: '', isCheckedIn: false, checkInCount: 0)).checkInCount} 次'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.amber.withOpacity(0.5),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    '⚡ 魔法能量: ',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF1493),
                    ),
                  ),
                  Text(
                    '$magicPower',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFD700),
                      shadows: [
                        Shadow(
                          color: Colors.orange,
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  ),
                  const Text(
                    ' ⚡',
                    style: TextStyle(
                      fontSize: 24,
                      color: Color(0xFFFFD700),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: toggleClassList,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFFFF1493),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                elevation: 5,
              ).copyWith(
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.group, size: 24),
                  const SizedBox(width: 10),
                  Text(
                    showClassList ? '收起全班列表' : '查看全班打卡',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 10),
                  if (!showClassList)
                    Text(
                      '(${classmates.where((c) => c.isCheckedIn).length}/${classmates.length})',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color(0xFFFF69B4),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (showClassList) ...[
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.3),
                      blurRadius: 15,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      '🎓 第一组打卡名单',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFF1493),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE3F2FD),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            '➕ 添加新同学',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1976D2),
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _nameController,
                            decoration: const InputDecoration(
                              labelText: '同学姓名',
                              hintText: '请输入姓名',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _idController,
                            decoration: const InputDecoration(
                              labelText: '学号（可选）',
                              hintText: '如：20231060110',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: addClassmate,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1976D2),
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('✨ 添加同学'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4CAF50),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '✅ 已打卡',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF44336),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '❌ 未打卡',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF9800),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '🗑️ 删除',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: classmates.length,
                      itemBuilder: (context, index) {
                        Classmate classmate = classmates[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          elevation: 3,
                          color: classmate.isCheckedIn
                              ? const Color(0xFFE8F5E9)
                              : const Color(0xFFFFEBEE),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: classmate.isCheckedIn
                                  ? const Color(0xFF4CAF50)
                                  : const Color(0xFFF44336),
                              child: Icon(
                                classmate.isCheckedIn
                                    ? Icons.check
                                    : Icons.person,
                                color: Colors.white,
                              ),
                            ),
                            title: Row(
                              children: [
                                Text(
                                  classmate.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: classmate.isCheckedIn
                                        ? const Color(0xFF4CAF50)
                                        : const Color(0xFFF44336),
                                  ),
                                ),
                                if (classmate.name == '雷雅倩')
                                  const Padding(
                                    padding: EdgeInsets.only(left: 8),
                                    child: Icon(
                                      Icons.star,
                                      color: Color(0xFFFFD700),
                                      size: 16,
                                    ),
                                  ),
                              ],
                            ),
                            subtitle: Text(
                              '学号: ${classmate.studentId} | 累计: ${classmate.checkInCount} 次',
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: Icon(
                                    classmate.isCheckedIn
                                        ? Icons.check_circle
                                        : Icons.circle_outlined,
                                    color: classmate.isCheckedIn
                                        ? const Color(0xFF4CAF50)
                                        : const Color(0xFFF44336),
                                    size: 32,
                                  ),
                                  onPressed: () => toggleCheckIn(index),
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Color(0xFFFF9800),
                                    size: 28,
                                  ),
                                  onPressed: () => removeClassmate(index),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE4E1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              const Text(
                                '今日打卡',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                '$todayCheckInCount/${classmates.length}',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFFF1493),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              const Text(
                                '打卡率',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                classmates.isEmpty ? '0%' : '${((todayCheckInCount / classmates.length) * 100).round()}%',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF4CAF50),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              const Text(
                                '总人数',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                '${classmates.length}',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1976D2),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            const Center(
              child: Text(
                '🌈 集齐能量，施展魔法！🌈',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: castMagic,
        icon: const Icon(Icons.auto_awesome),
        label: const Text(
          '✨ 施展魔法 ✨',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '$label: ',
          style: const TextStyle(
            fontSize: 18,
            color: Colors.purple,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            color: Color(0xFFFF1493),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
