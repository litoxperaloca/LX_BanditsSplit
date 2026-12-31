# Changelog

All notable changes to **LX Bandits Split-Screen Fix**.

## v1.2.0

### Changed

- Bandits checks every zombie on every frame, even with no bandit around. An ordinary zombie with no bandit within about 40 tiles is now checked one frame out of five. Measured outside the game with 100 zombies: from 31 to 9 engine calls per zombie, and from about 2.8 to 1.1 ms per frame. With bandits nearby nothing changes.
- New zombies, crawlers, dying ones and anything about to become a bandit are still checked right away. It does nothing online.
- New option to turn it off: "Less work with many zombies".

## v1.1.0

### Added

- Raid markers for every player: each one gets their own arrow, on their half of the screen, with their own distance and direction. If a player moved theirs, it stays where they left it. When someone joins, the ones on screen are rearranged.
- A notice on screen when an update of Bandits changed something this mod patches.

### Fixed

- Wandering groups that show up near both players come for the closest one, not for the last one to join.
- Guard posts are placed by whoever is on the keyboard, not always by player 1.
- Visited buildings are recorded for every player.
- Bandits' voices follow the closest camera instead of player 1's zoom.
- Breaking barricades, damaging vehicles, taking water and turning into zombies no longer get lost when player 1 is not in the game.

### Changed

- Players and their positions are read once per frame. Bandits asks who is near for every bandit and zombie on every frame, and each question went to the game.
- Spanish options text with its accents.

## v1.0.1

Update for the Bandits release of December 27, 2026 (its 42.22 folder). Eight patches no longer matched and were being skipped.

### Fixed

- Bandits now remembers its target by character ID. With the ID patch skipped, both local players were number 1 again, so a bandit aiming at player 2 switched to player 1 on the next frame.
- Zombies next to player 2 no longer get distracted by bandits, and they keep reacting when player 1 is gone.
- Task sounds near player 2 are heard again.
- The helpers that run for every bandit and zombie on every frame no longer create a function per call.

### Changed

- Patches can carry one variant per Bandits version, so game builds 42.21 and 42.22+ are both covered.
- The breathing and corpse patches now apply only on 42.21: Bandits removed that code in 42.22. The door patch is gone, because it only touched commented-out code.

## v1.0.0

Update to an already published mod. Earlier versions are on the Workshop page.

### Changed in this version

- Russian translation added (EN/ES/AR/RU).

### Included

- Damage goes to the right player
- Players stop being indistinguishable
- Visibility uses your own light
- Companions follow who recruited them
- Raids and ambient AI spread out
- Bandits investigate noise from anyone *(optional)*
