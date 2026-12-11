import 'package:flutter/material.dart';



class PredictionResultApp extends StatelessWidget {
  const PredictionResultApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryTeal = Color(0xFF0E635A);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Prediction Result',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryTeal,
          primary: primaryTeal,
          surface: Colors.white,
        ),
      ),
      home: const PredictionResultPage(
        data: PredictionResultData(
          alertTitle: 'Suspicious Pattern Alert',
          alertMessage:
              'Multiple promotional superlatives and repetitive exclamation marks were detected.',
          statusLabel: 'Potentially Fake',
          timestampLabel: 'Today, 10:42 AM',
          confidencePercent: 89,
          explanation:
              'AI prediction indicates this review is potentially fake. Machine learning models estimate likelihood and cannot guarantee authenticity.',
          productName: 'Boat Airdopes 141 TWS Earbuds',
          category: 'Electronics',
          reviewText:
              'Best product in the entire universe!! 100% must buy right now amazing quality wow!!! Seller is number one best in market forever.',
          highlightedPhrases: [
            'Best product in the entire universe!!',
            '100% must buy right now',
          ],
          signals: [
            NlpSignal(
              title: 'Extreme Superlatives',
              subtitle: 'Unqualified praise without product specifics',
              severityLabel: 'High',
              isHigh: true,
            ),
            NlpSignal(
              title: 'Punctuation Spike',
              subtitle: 'Repeated exclamation marks in short span',
              severityLabel: 'Med',
              isHigh: false,
            ),
          ],
        ),
      ),
    );
  }
}

class PredictionResultData {
  const PredictionResultData({
    required this.alertTitle,
    required this.alertMessage,
    required this.statusLabel,
    required this.timestampLabel,
    required this.confidencePercent,
    required this.explanation,
    required this.productName,
    required this.category,
    required this.reviewText,
    required this.highlightedPhrases,
    required this.signals,
  });

  final String alertTitle;
  final String alertMessage;
  final String statusLabel;
  final String timestampLabel;
  final int confidencePercent;
  final String explanation;
  final String productName;
  final String category;
  final String reviewText;
  final List<String> highlightedPhrases;
  final List<NlpSignal> signals;
}

class NlpSignal {
  const NlpSignal({
    required this.title,
    required this.subtitle,
    required this.severityLabel,
    required this.isHigh,
  });

  final String title;
  final String subtitle;
  final String severityLabel;
  final bool isHigh;
}

class PredictionResultPage extends StatefulWidget {
  const PredictionResultPage({
    super.key,
    required this.data,
    this.onSaveToHistory,
    this.onScanAnother,
    this.onShare,
  });

  final PredictionResultData data;
  final VoidCallback? onSaveToHistory;
  final VoidCallback? onScanAnother;
  final VoidCallback? onShare;

  @override
  State<PredictionResultPage> createState() => _PredictionResultPageState();
}

class _PredictionResultPageState extends State<PredictionResultPage> {
  bool _isSaved = false;

  void _handleSave() {
    setState(() => _isSaved = true);
    widget.onSaveToHistory?.call();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Saved analysis to history.')),
    );
  }

  void _handleScanAnother() {
    if (widget.onScanAnother != null) {
      widget.onScanAnother!();
    } else {
      Navigator.maybePop(context);
    }
  }

  void _handleShare() {
    if (widget.onShare != null) {
      widget.onShare!();
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${widget.data.productName} — ${widget.data.confidencePercent}% ${widget.data.statusLabel}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryTeal = Color(0xFF0E635A);
    const headingText = Color(0xFF131A1F);
    const mutedText = Color(0xFF5F6B73);
    const alertRed = Color(0xFFC62828);
    const alertBg = Color(0xFFFDECEB);
    const cardBorder = Color(0xFFE4E8EC);

    final progressValue = (widget.data.confidencePercent.clamp(0, 100)) / 100.0;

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
          'Prediction Result',
          style: TextStyle(
            color: headingText,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 14),
            decoration: const BoxDecoration(
              color: Color(0xFFF3F6F6),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.share_outlined, size: 18, color: headingText),
              onPressed: _handleShare,
              tooltip: 'Share result',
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
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Suspicious Pattern Alert Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: alertBg,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.data.alertTitle,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: headingText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.error_outline,
                            size: 18,
                            color: alertRed,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            widget.data.alertMessage,
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: Color(0xFF2A3136),
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Confidence Score Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: cardBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: alertBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.shield_outlined,
                                size: 14,
                                color: alertRed,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                widget.data.statusLabel,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: alertRed,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          widget.data.timestampLabel,
                          style: const TextStyle(
                            fontSize: 12,
                            color: mutedText,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Confidence Score',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: headingText,
                          ),
                        ),
                        Text(
                          '${widget.data.confidencePercent}%',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: alertRed,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: progressValue,
                        minHeight: 8,
                        backgroundColor: const Color(0xFFECEFF1),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFFB71C1C),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      widget.data.explanation,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: mutedText,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Product & Highlighted Review Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: cardBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Product • ${widget.data.category}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: mutedText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.data.productName,
                      style: const TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w700,
                        color: headingText,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6F8F8),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: _HighlightedReviewText(
                        text: widget.data.reviewText,
                        highlights: widget.data.highlightedPhrases,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              // Detected NLP Signals
              const Text(
                'Detected NLP Signals',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w700,
                  color: headingText,
                ),
              ),
              const SizedBox(height: 12),
              ...widget.data.signals.map(
                (signal) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _SignalCard(signal: signal),
                ),
              ),
              const SizedBox(height: 10),

              // Save to History Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: _handleSave,
                  style: FilledButton.styleFrom(
                    backgroundColor: primaryTeal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  icon: Icon(
                    _isSaved ? Icons.bookmark : Icons.bookmark_add_outlined,
                    size: 20,
                  ),
                  label: Text(
                    _isSaved ? 'Saved to History' : 'Save to History',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Scan Another Review Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: _handleScanAnother,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: headingText,
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFFD8DEE3)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    'Scan Another Review',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HighlightedReviewText extends StatelessWidget {
  const _HighlightedReviewText({
    required this.text,
    required this.highlights,
  });

  final String text;
  final List<String> highlights;

  @override
  Widget build(BuildContext context) {
    const baseStyle = TextStyle(
      fontSize: 13.5,
      color: Color(0xFF252D32),
      height: 1.5,
    );

    final spans = <InlineSpan>[const TextSpan(text: '"', style: baseStyle)];

    int index = 0;
    while (index < text.length) {
      String? matchedPhrase;
      for (final phrase in highlights) {
        if (phrase.isNotEmpty && text.startsWith(phrase, index)) {
          matchedPhrase = phrase;
          break;
        }
      }

      if (matchedPhrase != null) {
        spans.add(
          TextSpan(
            text: matchedPhrase,
            style: baseStyle.copyWith(
              backgroundColor: const Color(0xFFFDE0DC),
              color: const Color(0xFF7F1D1D),
              fontWeight: FontWeight.w500,
            ),
          ),
        );
        index += matchedPhrase.length;
      } else {
        spans.add(TextSpan(text: text[index], style: baseStyle));
        index++;
      }
    }

    spans.add(const TextSpan(text: '"', style: baseStyle));

    return RichText(
      text: TextSpan(children: spans),
    );
  }
}

class _SignalCard extends StatelessWidget {
  const _SignalCard({required this.signal});

  final NlpSignal signal;

  @override
  Widget build(BuildContext context) {
    final severityColor =
        signal.isHigh ? const Color(0xFFC62828) : const Color(0xFFB7791F);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE4E8EC)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  signal.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF131A1F),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  signal.subtitle,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF5F6B73),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            signal.severityLabel,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: severityColor,
            ),
          ),
        ],
      ),
    );
  }
}