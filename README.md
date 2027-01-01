<p align="center"><a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3831311369"><img src=".github/img/portada.en.jpg" alt="Bandits Split. Bandits finally know there are two of you." width="100%"></a></p>

<p align="center">
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3831311369"><img src=".github/img/b-steam.en.svg" alt="Get it free on Steam"></a>
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204"><img src=".github/img/b-orig.en.svg" alt="Original mod"></a>
  <a href="https://steamcommunity.com/id/litoxperaloca/myworkshopfiles/?appid=108600"><img src=".github/img/b-todos.en.svg" alt="All LX mods"></a>
</p>

<div align="center">

**English** · [Español](README.es.md) · [Русский](README.ru.md)

`Project Zomboid B42.21+` · `v1.2.0` · `CC0` · [What's new](CHANGELOG.md)

</div>

# LX Bandits Split-Screen Fix

In split-screen every bandit action landed on player 1, whoever it was aimed at. Player 2 was a ghost that took no hits and dealt no consequences.

<table>
  <tr>
    <td width="33%" valign="top">They chase, hit and shoot whoever they are facing, not always player 1.</td>
    <td width="33%" valign="top">Companions follow whoever recruited them.</td>
    <td width="33%" valign="top">Raids and warning arrows for each player, on their own half.</td>
  </tr>
</table>

<h3><img src=".github/img/t-hace.en.svg" alt="What it does" width="100%"></h3>

- **Damage goes to the right player.** Bandits detect, chase, hit, shoot and shove whoever they are actually engaging, instead of routing everything through player 1. Shoving in particular now only reaches a player who is genuinely next to the bandit.
- **Players stop being indistinguishable.** Outside online multiplayer, Bandits gave every player the same character ID — literally the number 1. Player 2 was not a separate person to the AI. Each local player now has a stable ID, and player 1 keeps the old one so existing saves carry over.
- **Visibility uses your own light.** How visible a character is was always computed with player 1's light level, which includes player 1's vision cone. Now each player is judged by their own.
- **Companions follow who recruited them.** A recruited companion followed player 1 no matter who recruited them. Now they follow their own master, falling back to the nearest living local player.
- **Raids and ambient AI spread out.** Raids spawn around any player. Bandit chatter and task sounds use the nearest player instead of player 1. The kill counter on the character screen shows that screen's player's kills.
- **Raid markers for everyone.** The arrow that warns you about an arriving group was only for player 1, right on the dividing line. Now each player gets their own, on their half, with their own distance and direction.
- **Bandits investigate noise from anyone *(optional)*.** When any local player makes a loud noise — a gunshot, an alarm, banging on a door — hostile bandits that heard it remember the spot and go check it. Bandits already walks to a remembered position when it cannot see anyone; this just makes both players able to create one. Toggle and noise threshold in the options.
- **Less work with many zombies.** Bandits checks every single zombie on every frame, even with no bandit around. An ordinary zombie with no bandit within about 40 tiles is now checked one frame out of five. New zombies, crawlers, dying ones and anything about to become a bandit are still checked right away. It does nothing online.

<h3><img src=".github/img/t-instalar.en.svg" alt="Installing" width="100%"></h3>

**Needs:** [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204).

1. **Subscribe** to [LX Bandits Split-Screen Fix](https://steamcommunity.com/sharedfiles/filedetails/?id=3831311369) and [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204) on Steam, which downloads them for you.
2. **Put LX below.** Under **Mods** in the main menu, enable them all and keep this one after Bandits. `mod.info` already declares it. Enabling it once covers every player. Saves keep their own list: change it there too.

<details>
<summary><b>Installing by hand</b></summary>

1. Download [the ZIP](https://github.com/litoxperaloca/LX_BanditsSplit/archive/refs/heads/main.zip) and unzip it.
2. Rename the folder `LX_BanditsSplit-main` to `LX_BanditsSplit` and copy it into your mods folder:
   - Windows: `C:\Users\<you>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. The result must be `...\Zomboid\mods\LX_BanditsSplit\42\mod.info`. Start the game, open **Mods** and enable it.

</details>

<h3><img src=".github/img/t-opciones.en.svg" alt="Options" width="100%"></h3>

Options → MODS → **LX Bandits Split-Screen Fix**. The split-screen fixes are always on; the options control the optional noise-investigation AI, its minimum noise radius and the lighter zombie check.

### Notes

- **Bandits' own files are never shipped or overwritten.** They are read from your installed copy at load time, patched in memory and run from there — so this always runs on top of whatever Bandits version you have, and nothing of Bandits is redistributed.
- Each patch is matched against an exact expected snippet. If Bandits updates and a snippet no longer matches, that one patch is skipped, the original code runs unchanged, and you are told on screen when the game starts.
- A summary of how many patches applied is printed in `console.txt` at game start.
- Must load **after** Bandits. `loadModAfter` already declares this.

<a name="mods"></a>

<h3><img src=".github/img/t-suite.en.svg" alt="More mods for two" width="100%"></h3>

**Mods ask for “the player”. Player 1 always answers.** Split-screen is the mode that carries the most bugs in stable B42, and the mods worth playing with are built for singleplayer or online. On a gamepad it is worse: the new aiming will not even let you shoot a zombie on the ground. The LX mods close that gap. Each one stands alone: install only what you need.

<p align="center">
<a href="https://github.com/litoxperaloca/LX_SplitAim"><img src=".github/img/m-split-aim.jpg" alt="Split Aim. Hit the one crawling at your feet again." width="15%"></a>
<img src=".github/img/m-bandits-split-aca.jpg" alt="Bandits Split. Bandits finally know there are two of you." width="15%">
<a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad"><img src=".github/img/m-extraction.jpg" alt="Extraction Mode. Two go in. Two come out." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TaxiDriver"><img src=".github/img/m-taxi-driver.jpg" alt="Taxi Driver. Call a cab in the middle of the apocalypse." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS"><img src=".github/img/m-juan-de-los-muertos.jpg" alt="Juan de los Muertos. We kill your loved ones. How may I help you?" width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_ALifeSplit"><img src=".github/img/m-a-life-split.jpg" alt="A-Life Split. NPCs see both of you. And act on it." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_CoopFixes"><img src=".github/img/m-coop-fixes.jpg" alt="Co-op Fixes. The one to install first." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HeliPackSplit"><img src=".github/img/m-heli-pack.jpg" alt="Heli Pack Split. Player 2 gets to fly too." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE"><img src=".github/img/m-joyride.jpg" alt="Joyride Split. One drives. The other shoots from the roof." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand"><img src=".github/img/m-companion-command.jpg" alt="Companion Command. A squad for each of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING"><img src=".github/img/m-quick-build.jpg" alt="Quick Build. Build without opening the giant window." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE"><img src=".github/img/m-starter-kit.jpg" alt="Starter Kit. Shotgun, machete and backpack from minute one." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE"><img src=".github/img/m-skills-boost.jpg" alt="Skills Boost. Start fighting, not grinding." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NextGenNPCSplit"><img src=".github/img/m-nextgen-npc.jpg" alt="NextGen NPC Split. Amy cooks for both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC"><img src=".github/img/m-living-npc.jpg" alt="Living NPC Split. Two families. One screen." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend"><img src=".github/img/m-revive-friend.jpg" alt="Revive Friend Split. One button to get your friend back up." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo"><img src=".github/img/m-yo-te-llevo.jpg" alt="Yo Te Llevo Split. Leg wound? Get on my shoulder." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL"><img src=".github/img/m-last-hospital.jpg" alt="Last Hospital Split. One story, told to both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me"><img src=".github/img/m-stay-with-me.jpg" alt="Stay With Me Split. She stays with both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod"><img src=".github/img/m-girlfriend.jpg" alt="Girlfriend Mod Split. One partner each. Nobody shares." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TheodoreSplit"><img src=".github/img/m-theodore.jpg" alt="Theodore Split. Your son finally sees both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NPCBasesSplit"><img src=".github/img/m-npc-bases.jpg" alt="NPC Bases Split. The map keeps filling up as you travel." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HydeCoSplit"><img src=".github/img/m-underground.jpg" alt="Knox Underground Split. Go down together. One mask each." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER"><img src=".github/img/m-texture-optimizer.jpg" alt="Texture Optimizer. A car shows up and the screen doesn’t freeze." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_GunworksSplit"><img src=".github/img/m-gunworks.jpg" alt="Gunworks Split. The grenade lands where you aim." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_LifestyleSplit"><img src=".github/img/m-lifestyle.jpg" alt="Lifestyle Split. Dance together. The world already ended." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_RasBodySplit"><img src=".github/img/m-ras-body.jpg" alt="ra’s Body Split. Player 2 comes back just as you left them." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp"><img src=".github/img/m-bandits-vehicles.jpg" alt="Bandits Vehicles Split. They come by car. And now for both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs"><img src=".github/img/m-low-pc.jpg" alt="Better Performance. Don’t let the body pile slow you down." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE"><img src=".github/img/m-split-performance.jpg" alt="Split-Screen Performance. The game paints everything twice. This mod spreads it out." width="15%"></a>
</p>

<details>
<summary><b>What each one does</b></summary>

- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim). Hit the one crawling at your feet again.
- [LX Extraction Mode Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad). Two go in. Two come out.
- [LX Taxi Driver](https://github.com/litoxperaloca/LX_TaxiDriver). Call a cab in the middle of the apocalypse.
- [LX Juan de los Muertos](https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS). We kill your loved ones. How may I help you?
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit). NPCs see both of you. And act on it.
- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes). The one to install first.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit). Player 2 gets to fly too.
- [LX Joyride Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE). One drives. The other shoots from the roof.
- [LX Companion Command Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand). A squad for each of you.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING). Build without opening the giant window.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE). Shotgun, machete and backpack from minute one.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE). Start fighting, not grinding.
- [LX NextGen NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_NextGenNPCSplit). Amy cooks for both of you.
- [LX Living NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC). Two families. One screen.
- [LX Revive Friend Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend). One button to get your friend back up.
- [LX Yo Te Llevo Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo). Leg wound? Get on my shoulder.
- [LX Last Hospital Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL). One story, told to both of you.
- [LX Stay With Me Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me). She stays with both of you.
- [LX Girlfriend Mod Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod). One partner each. Nobody shares.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit). Your son finally sees both of you.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit). The map keeps filling up as you travel.
- [LX HydeCo Underground Split-Screen Fix](https://github.com/litoxperaloca/LX_HydeCoSplit). Go down together. One mask each.
- [LX Split-Screen Texture Optimizer](https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER). A car shows up and the screen doesn’t freeze.
- [LX Gunworks Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_GunworksSplit). The grenade lands where you aim.
- [LX Lifestyle Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_LifestyleSplit). Dance together. The world already ended.
- [LX ra's Body Mod Split-Screen Fix](https://github.com/litoxperaloca/LX_RasBodySplit). Player 2 comes back just as you left them.
- [LX Bandits Vehicles Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp). They come by car. And now for both of you.
- [LX Better Performance on Low PCs](https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs). Don’t let the body pile slow you down.
- [LX Split-Screen Performance](https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE). The game paints everything twice. This mod spreads it out.

</details>

Did it fix your co-op? A [thumbs up on Steam](https://steamcommunity.com/sharedfiles/filedetails/?id=3831311369) takes ten seconds and helps others find it. Found a bug? [Tell me here](https://github.com/litoxperaloca/LX_BanditsSplit/issues) and attach the end of your `console.txt` file.

If these mods made your co-op run work, you can buy me a coffee.

<a href="https://ko-fi.com/T2O829VMQJ"><img src=".github/img/b-cafe.en.svg" alt="Buy me a coffee"></a>

### License

**CC0 1.0 Universal**, public domain. Do whatever you want with it: copy it, change it, put it in a modpack, publish it, sell it. No permission needed, no credit required (though it is always welcome). See [`LICENSE`](LICENSE).

<p align="center"><sub>Mods made by <a href="https://github.com/litoxperaloca">litoxperaloca</a>, not affiliated with The Indie Stone. Project Zomboid is theirs, and each original mod belongs to its author.</sub></p>
