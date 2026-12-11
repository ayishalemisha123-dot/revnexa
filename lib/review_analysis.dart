import 'package:flutter/material.dart';


class ReviewAnalysisHomePage extends StatefulWidget {
  const ReviewAnalysisHomePage({super.key});

  @override
  State<ReviewAnalysisHomePage> createState() => _ReviewAnalysisHomePageState();
}

class _ReviewAnalysisHomePageState extends State<ReviewAnalysisHomePage> {
  final List<String> _categories = ['Electronics', 'Fashion', 'Home', 'Beauty'];
  String _selectedCategory = 'Electronics';

  final TextEditingController _productController = TextEditingController(
    text: 'Boat Airdopes 141 TWS Earbuds',
  );

  final TextEditingController _reviewController = TextEditingController(
    text:
        'Best product in the entire universe!! 100% must buy right now amazing quality wow!!! Seller is number one best in market forever.',
  );

  static const String _overHypedSample =
      'Best product in the entire universe!! 100% must buy right now amazing quality wow!!! Seller is number one best in market forever.';

  static const String _balancedSample =
      'Battery backup easily lasts around a day of moderate calls and music. Bass is punchy for the price, though touch controls feel slightly sensitive.';

  @override
  void initState() {
    super.initState();
    _reviewController.addListener(_onReviewChanged);
  }

  void _onReviewChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _reviewController.removeListener(_onReviewChanged);
    _productController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  void _applySample(String sampleText) {
    _reviewController.text = sampleText;
    _reviewController.selection = TextSelection.fromPosition(
      TextPosition(offset: _reviewController.text.length),
    );
  }

  void _clearReviewText() {
    _reviewController.clear();
  }

  void _analyzeReview() {
    final productName = _productController.text.trim();
    final reviewText = _reviewController.text.trim();

    if (reviewText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter review text to analyze.')),
      );
      return;
    }

    // Hook your NLP/ML backend API call here.
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Analysis Queued'),
        content: Text(
          'Product: ${productName.isEmpty ? "Untitled" : productName}\n'
          'Category: $_selectedCategory\n'
          'Characters: ${reviewText.length}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryTeal = Color(0xFF0E635A);
    const mutedText = Color(0xFF5F6B73);
    const headingText = Color(0xFF131A1F);
    final charCount = _reviewController.text.length;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: headingText),
          onPressed: () => Navigator.maybePop(context),
        ),
        titleSpacing: 0,
        title: const Text(
          'Review Analysis',
          style: TextStyle(
            color: headingText,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFE5F0EE),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'NLP v2.4',
              style: TextStyle(
                color: primaryTeal,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: Color(0xFFECEFF1)),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Inspect a product review',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: headingText,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Enter the product name and paste the review text to check for suspicious language patterns.',
                style: TextStyle(
                  fontSize: 14,
                  color: mutedText,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 22),

              // Product Name
              const Text(
                'Product Name',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: headingText,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _productController,
                textInputAction: TextInputAction.next,
                style: const TextStyle(fontSize: 14.5, color: headingText),
                decoration: const InputDecoration(
                  hintText: 'Enter product name',
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Saved alongside your analysis result in history',
                style: TextStyle(fontSize: 12, color: mutedText),
              ),
              const SizedBox(height: 20),

              // Category
              const Text(
                'Category',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: headingText,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _categories.map((category) {
                  final isSelected = _selectedCategory == category;
                  return ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    showCheckmark: false,
                    onSelected: (_) {
                      setState(() => _selectedCategory = category);
                    },
                    labelStyle: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : mutedText,
                    ),
                    backgroundColor: const Color(0xFFF6F8F9),
                    selectedColor: primaryTeal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected
                            ? primaryTeal
                            : const Color(0xFFDDE3E7),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 22),

              // Review Text Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Review Text',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: headingText,
                    ),
                  ),
                  InkWell(
                    onTap: _clearReviewText,
                    borderRadius: BorderRadius.circular(6),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      child: Text(
                        'Clear text',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: primaryTeal,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _reviewController,
                maxLines: 6,
                minLines: 5,
                style: const TextStyle(
                  fontSize: 14,
                  color: headingText,
                  height: 1.45,
                ),
                decoration: const InputDecoration(
                  hintText: 'Paste or type a product review here...',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    child: Text(
                      'NLP scans phrasing, sentiment spikes, and repetition',
                      style: TextStyle(fontSize: 12, color: mutedText),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '$charCount\nchars',
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: mutedText,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Sample Review Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F7F8),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Try a sample review',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: mutedText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _SamplePillButton(
                          label: 'Over-hyped praise',
                          onTap: () => _applySample(_overHypedSample),
                        ),
                        _SamplePillButton(
                          label: 'Balanced feedback',
                          onTap: () => _applySample(_balancedSample),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              // Primary CTA
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: _analyzeReview,
                  style: FilledButton.styleFrom(
                    backgroundColor: primaryTeal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  icon: const Icon(Icons.psychology_outlined, size: 20),
                  label: const Text(
                    'Analyze Review',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'Results show likelihood scores, not absolute proof.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: mutedText),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SamplePillButton extends StatelessWidget {
  const _SamplePillButton({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF2B353B),
        side: const BorderSide(color: Color(0xFFD7DEE2)),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}