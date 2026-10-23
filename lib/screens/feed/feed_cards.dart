import 'package:flutter/material.dart';

import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/screens/feed/exercise_views.dart';
import 'package:exam_prep_os/screens/feed/feed_kinds.dart';
import 'package:exam_prep_os/screens/feed/feed_widgets.dart';
import 'package:exam_prep_os/screens/feed/living_diagrams.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

/// The page for one card, drawn by its kind. A Living diagram the app can't
/// draw, and a deck or story card shown on its own, shows as basic.
Widget cardPageView(CardPage page, {required bool active}) =>
    switch (page.card.content?.data) {
      PosterData d => PosterView(page: page, data: d),
      RevealData d => RevealView(page: page, data: d),
      ChatData d => ChatView(page: page, data: d, active: active),
      ClozeData d => ClozeView(page: page, data: d),
      OrderData d => OrderView(page: page, data: d),
      LocateData d => LocateView(page: page, data: d),
      LivingData d => Builder(builder: (context) => livingPage(context, page, d, active: active) ?? BasicCardView(page: page)),
      _ => BasicCardView(page: page),
    };

/// Label, hook, diagram, answer, remember.
class BasicCardView extends StatelessWidget {
  final CardPage page;
  const BasicCardView({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final card = page.card;
    return FitPage(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FeedKicker(bundle: page.bundle, index: page.index),
        const SizedBox(height: 10),
        Text(
          card.hook,
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w800,
            height: 1.15,
            letterSpacing: -0.4,
            color: c.ink,
          ),
        ),
        if (card.imageUrl != null && card.imageUrl!.isNotEmpty) ...[
          const SizedBox(height: 14),
          DiagramFrame(card.imageUrl!),
        ],
        const SizedBox(height: 14),
        if (card.answer.isNotEmpty)
          Text(
            card.answer,
            style: TextStyle(fontSize: 16.5, height: 1.45, color: c.ink),
          ),
        const SizedBox(height: 14),
        RememberLine(card.remember),
      ],
    );
  }
}

/// A deck or story bundle, shown as one post.
Widget bundlePageView(BundlePage page, {required bool active}) =>
    switch (page.bundle.presentation) {
      BundlePresentation.deck => DeckView(bundle: page.bundle),
      BundlePresentation.story => StoryView(
        bundle: page.bundle,
        active: active,
      ),
      BundlePresentation.feed => BasicCardView(page: CardPage(page.bundle, 0)),
    };
