import 'package:flutter/material.dart';
import 'package:flutter_uxcam/flutter_uxcam.dart';
import '../utils/uxcam_debug_logger.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Keys for sensitive portfolio data - prepared for future widget-level occlusion
  static final GlobalKey _totalValueKey = GlobalKey();
  static final GlobalKey _totalChangeKey = GlobalKey();

  final List<Map<String, dynamic>> _holdings = [
    {
      'name': 'Bitcoin',
      'symbol': 'BTC',
      'amount': 0.05427,
      'value': 1234.56,
      'change': 5.2,
      'icon': Icons.currency_bitcoin,
      'color': Colors.orange,
    },
    {
      'name': 'Ethereum',
      'symbol': 'ETH',
      'amount': 2.1456,
      'value': 3987.23,
      'change': -2.1,
      'icon': Icons.diamond,
      'color': const Color(0xFF627EEA),
    },
    {
      'name': 'USD Coin',
      'symbol': 'USDC',
      'amount': 1000.00,
      'value': 1000.00,
      'change': 0.0,
      'icon': Icons.attach_money,
      'color': const Color(0xFF2775CA),
    },
    {
      'name': 'Cardano',
      'symbol': 'ADA',
      'amount': 2500.0,
      'value': 875.50,
      'change': 8.7,
      'icon': Icons.account_balance,
      'color': const Color(0xFF0033AD),
    },
  ];

  final List<Map<String, dynamic>> _transactions = [
    {
      'type': 'buy',
      'asset': 'BTC',
      'amount': '0.01250',
      'value': '\$287.50',
      'date': '2024-01-15',
      'time': '14:32',
    },
    {
      'type': 'sell',
      'asset': 'ETH',
      'amount': '0.5000',
      'value': '\$1,245.80',
      'date': '2024-01-14',
      'time': '09:15',
    },
    {
      'type': 'buy',
      'asset': 'USDC',
      'amount': '500.00',
      'value': '\$500.00',
      'date': '2024-01-13',
      'time': '16:45',
    },
    {
      'type': 'buy',
      'asset': 'ADA',
      'amount': '1000.0',
      'value': '\$350.00',
      'date': '2024-01-12',
      'time': '11:20',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_handleTabChange);
    
    // Tag initial portfolio sub-tab and occlude sensitive data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FlutterUxcam.tagScreenName("Portfolio - Holdings");
      UXCamDebugLogger.logScreenNavigation("Portfolio - Holdings");
      UXCamDebugLogger.logOcclusion('Financial Data', 'Portfolio values, holdings, and transaction amounts');
      _occludeSensitiveElements();
    });
  }

  void _occludeSensitiveElements() {
    // Note: Widget-level occlusion methods are not available in current Flutter UXCam version
    // Sensitive text fields are automatically protected via occludeAllTextFields(true) in main.dart
    // The keys are prepared for future use when widget-level occlusion becomes available
  }

  void _handleTabChange() {
    if (_tabController.indexIsChanging) {
      final tabNames = ['Portfolio - Holdings', 'Portfolio - Transactions'];
      final newTabName = tabNames[_tabController.index];
      FlutterUxcam.tagScreenName(newTabName);
      
      UXCamDebugLogger.logEvent('PORTFOLIO_TAB_CHANGE', 'Portfolio sub-tab switched', data: {
        'New Tab': newTabName,
        'Tab Index': _tabController.index,
        'Contains Sensitive Data': 'Financial portfolio values and transaction history',
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double totalValue = _holdings.fold(
      0.0,
      (sum, holding) => sum + holding['value'],
    );
    double totalChange = _holdings.fold(
      0.0,
      (sum, holding) => sum + (holding['value'] * holding['change'] / 100),
    );
    double totalChangePercent = totalChange / (totalValue - totalChange) * 100;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Portfolio'),
        backgroundColor: const Color(0xFF1A1A2E),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Portfolio refreshed!')),
              );
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [Tab(text: 'Holdings'), Tab(text: 'Transactions')],
          indicatorColor: const Color(0xFF00D4FF),
          labelColor: const Color(0xFF00D4FF),
          unselectedLabelColor: Colors.white70,
        ),
      ),
      body: Column(
        children: [
          // Portfolio Summary
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(color: Color(0xFF1A1A2E)),
            child: Column(
              children: [
                const Text(
                  'Total Portfolio Value',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 8),
                OccludeWrapper(
                  child: Text(
                    '\$${totalValue.toStringAsFixed(2)}',
                    key: _totalValueKey, // Occlude total portfolio value
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      totalChangePercent >= 0
                          ? Icons.trending_up
                          : Icons.trending_down,
                      color:
                          totalChangePercent >= 0 ? Colors.green : Colors.red,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${totalChangePercent >= 0 ? '+' : ''}${totalChangePercent.toStringAsFixed(2)}%',
                      style: TextStyle(
                        color:
                            totalChangePercent >= 0 ? Colors.green : Colors.red,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    OccludeWrapper(
                      child: Text(
                        '(\$${totalChange >= 0 ? '+' : ''}${totalChange.toStringAsFixed(2)})',
                        key: _totalChangeKey, // Occlude total portfolio change
                        style: TextStyle(
                          color:
                              totalChangePercent >= 0 ? Colors.green : Colors.red,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [_buildHoldingsTab(), _buildTransactionsTab()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHoldingsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _holdings.length,
      itemBuilder: (context, index) {
        final holding = _holdings[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A2E),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: holding['color'].withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    holding['icon'],
                    color: holding['color'],
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        holding['name'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '${holding['amount']} ${holding['symbol']}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    OccludeWrapper(
                      child: Text(
                        '\$${holding['value'].toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          holding['change'] >= 0
                              ? Icons.arrow_upward
                              : Icons.arrow_downward,
                          color:
                              holding['change'] >= 0
                                  ? Colors.green
                                  : Colors.red,
                          size: 12,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${holding['change'] >= 0 ? '+' : ''}${holding['change'].toStringAsFixed(1)}%',
                          style: TextStyle(
                            color:
                                holding['change'] >= 0
                                    ? Colors.green
                                    : Colors.red,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTransactionsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _transactions.length,
      itemBuilder: (context, index) {
        final transaction = _transactions[index];
        final isBuy = transaction['type'] == 'buy';

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A2E),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: (isBuy ? Colors.green : Colors.red).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    isBuy ? Icons.add : Icons.remove,
                    color: isBuy ? Colors.green : Colors.red,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            isBuy ? 'Buy' : 'Sell',
                            style: TextStyle(
                              color: isBuy ? Colors.green : Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            transaction['asset'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '${transaction['date']} at ${transaction['time']}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    OccludeWrapper(
                      child: Text(
                        transaction['amount'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    OccludeWrapper(
                      child: Text(
                        transaction['value'],
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
