# Changelog

All notable changes to **LX Bandits Split-Screen Fix**.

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
