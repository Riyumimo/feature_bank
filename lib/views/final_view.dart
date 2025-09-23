import 'package:feature_bank/widgets/app_fadder_effect.dart';
import 'package:feature_bank/widgets/bnb.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_animate/flutter_animate.dart';

class FinalView extends StatefulWidget {
  const FinalView({super.key});

  @override
  State<FinalView> createState() => _FinalViewState();
}

class _FinalViewState extends State<FinalView> {
  late final ScrollController _scrollController;
  bool _atBottom = false;
  final bool _isShimmerActive = true;

  void _scrollListerner() {
    if (_scrollController.offset >=
            _scrollController.position.maxScrollExtent &&
        !_scrollController.position.outOfRange) {
      setState(() {
        _atBottom = true;
      });
    }

    if (_scrollController.offset <=
            _scrollController.position.minScrollExtent &&
        !_scrollController.position.outOfRange) {
      setState(() {
        _atBottom = false;
      });
    }

    if (_scrollController.position.userScrollDirection ==
        ScrollDirection.forward) {
      _atBottom = false;
    }
  }

  @override
  void initState() {
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListerner);
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: _appBar(context),
      extendBody: true,
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SizedBox.expand(
          child: Stack(
            children: [
              _listView(),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: AppFadderEffect(atBottom: _atBottom),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: AppBBN(atBottom: _atBottom),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Positioned _listView() {
    return Positioned(
        child: ListView.builder(
      controller: _scrollController,
      itemCount: 9,
      itemBuilder: (context, index) {
        return _buildSingleItem(context);
      },
    ));
  }

  Widget _buildSingleItem(BuildContext context) {
    var baseColor = Theme.of(context).colorScheme.secondary;
    var highlightColor = Theme.of(context).dialogBackgroundColor;
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 110,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                Expanded(
                    flex: 2,
                    child: Shimmer.fromColors(
                      baseColor: baseColor,
                      highlightColor: highlightColor,
                      enabled: _isShimmerActive,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade900,
                          borderRadius: BorderRadius.circular(
                            20,
                          ),
                        ),
                      ),
                    )),
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Shimmer.fromColors(
                          baseColor: baseColor,
                          highlightColor: highlightColor,
                          enabled: _isShimmerActive,
                          child: Container(
                            width: 400,
                            height: 20,
                            decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                        const SizedBox(
                          height: 6,
                        ),
                        Shimmer.fromColors(
                          baseColor: baseColor,
                          highlightColor: highlightColor,
                          enabled: _isShimmerActive,
                          child: Container(
                            width: 200,
                            height: 12,
                            decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                        const SizedBox(
                          height: 6,
                        ),
                        Shimmer.fromColors(
                          baseColor: baseColor,
                          highlightColor: highlightColor,
                          enabled: _isShimmerActive,
                          child: Container(
                            width: 90,
                            height: 12,
                            decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                        const SizedBox(
                          height: 6,
                        ),
                        Shimmer.fromColors(
                          baseColor: baseColor,
                          highlightColor: highlightColor,
                          enabled: _isShimmerActive,
                          child: Container(
                            width: 120,
                            height: 12,
                            decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 24),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Shimmer.fromColors(
                                    baseColor: baseColor,
                                    highlightColor: highlightColor,
                                    enabled: _isShimmerActive,
                                    child: Container(
                                      width: 60,
                                      height: 12,
                                      decoration: BoxDecoration(
                                          color: Colors.black,
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Shimmer.fromColors(
                                    baseColor: baseColor,
                                    highlightColor: highlightColor,
                                    enabled: _isShimmerActive,
                                    child: Container(
                                      width: 40,
                                      height: 12,
                                      decoration: BoxDecoration(
                                          color: Colors.black,
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                    ),
                                  ),
                                ],
                              ),
                              Shimmer.fromColors(
                                baseColor: baseColor,
                                highlightColor: highlightColor,
                                enabled: _isShimmerActive,
                                child: Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }

  AppBar _appBar(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: Animate(
        effects: [
          !_atBottom ? const BlurEffect() : const MoveEffect(),
        ],
        child: Column(
          children: [
            Text(
              "THIS IS NAV BAR NAVIGATION",
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 2,
            ),
            Animate(
              effects: [
                _atBottom ? const SlideEffect() : const MoveEffect(),
              ],
              child: Text(
                "@ilhamsuherman",
                style: TextStyle(
                    backgroundColor: !_atBottom ? null : Colors.red,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 15),
              ),
            )
          ],
        ),
      ),
    );
  }
}
