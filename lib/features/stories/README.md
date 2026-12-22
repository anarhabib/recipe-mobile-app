# stories

The Instagram story cards (`docs/DESIGN.md` §7, roadmap 3.9 to 3.11).

- `domain/`: what a card shows, made from the seed's real numbers.
- `data/`: sends the finished picture to Instagram, another app or the
  phone's photos (`StorySharer`, platform channel `nush/story_share`).
- `presentation/`: the cards, drawn at 360 × 640 and saved at 1080 × 1920,
  and the share page that opens after Done in How to make.
