# Weapons, effects and replayability: design

Status: awaiting approval. Numbers are starting values, to be tuned by playing.

## Intent

Make each climb feel good within ten seconds and make the next one worth starting, for players as young as about 7. The aim is a game children love and can put down happily: they come back because it is fun, not because it pressures them.

## Weapons

All three use the same Hit button. A player picks one at the Pegs before a climb. Each has a different answer to "where is it safe to stand?"

| | Short Spear | Torch | Sling |
| --- | --- | --- | --- |
| Feel | Quick and precise | Warm and wide | Careful, from afar |
| Hit | Straight jab, 90 px | Arc in front and overhead, 80 px | Clay stone, lobbed about 420 px |
| Speed | 0.28 s | 0.42 s | 0.60 s |
| Damage | 1 | 1, hits everything in the arc | 1, and stuns for 1.2 s |
| Combo | Third jab in a row lunges 60 px and hits for 2 | Third swing leaves an ember that hits once more | A stunned enemy takes 2 from the next hit |
| Good against | Single enemies | Hoppers and groups | Guards and enemies across a pit |
| Unlocked | From the start | First time reaching Landing 4 | First time reaching Landing 7 |

Easy to start, room to improve: mashing Hit works, and timing the third hit or following a stun works better.

Enemies that make the choice matter:

| Enemy | Behaviour | Health |
| --- | --- | --- |
| Kiln-sprite (built) | Patrols | 2 |
| Hopper | Jumps in arcs, sits on platforms | 1 |
| Kiln-guard | Blocks hits from the front; drops the guard when stunned, or hit from behind or above | 3 |
| Clay Warden (boss) | Two phases: slam, then slam plus rolling jars. Every attack has a 0.6 s wind-up | 30 |

## Boons

One boon from a choice of three after some landings. Each patron changes how you play, not just a number.

| Patron | Example boons |
| --- | --- |
| Brand (fire) | Next 4 strikes pop sparks; third hits leave an ember |
| Gale (wind) | Dash refills when an enemy breaks; dash carries further |
| Grove (growth) | Rooms drop double sparks; jars sometimes hold a vigor seed |
| Dawn (light) | A seed of light every 8 s blocks one hit |

Pairs combine into a duo: Brand + Gale is **Sea-Glass Spark** (dashing leaves ember rings); Grove + Dawn is **Sunlit Seed** (every 6th strike grows a healing seed). Lumen's look changes with the boons held: Clay Charm (0-1), Laurel Brazier (2-3), Pomegranate Crown (4).

## Effects

Style: chunky flat clay shapes with a dark outline, matching the art. No glow, blur or smoke.

| Moment | Effect |
| --- | --- |
| Run, land, jump | Plaster dust puffs; squash and stretch |
| Dash | Three fading Lumen shapes and sea-glass streaks |
| Spear hit | Four-point star at the contact point, 3 chips, hit stop 0.06 s |
| Torch swing | Gold-to-terracotta crescent, falling embers |
| Sling | Dotted arc, clay burst on landing, circling stars on a stunned enemy |
| Third hit | Bigger star, hit stop 0.09 s, 4 px screen shake |
| Enemy breaks | Shards in its own colour; sparks fly up into the counter |
| Lumen hurt | Flame shrinks, pomegranate seeds scatter, a soft edge tint |
| Door opens | Arch bounces, petals fall, warm light spills out |
| Boon taken | Tablet flips; a ring in the patron's colour |
| Boss phase change | Cracks spread, brief slow motion, crown falls |

Rules: no more than 80 particles at once, nothing covers an enemy's wind-up, at most 3 flashes a second. Settings has **Reduce motion**, which turns off shake, slow motion and flashes. The blink after being hit becomes a steady fade to meet the flash limit.

Sound matters as much as visuals: a matching sound for each row above, plus light haptics on hits.

## Why they climb again

- **Short goals:** a landing takes 30-60 s and a full climb 10-15 minutes.
- **Every climb is different:** doors, boons and room layouts change.
- **Losing still gives something:** ash carries over and buys a permanent upgrade about every second climb.
- **Always something new nearby:** a weapon, a patron, an almanac page or a line of dialogue.
- **Skill shows:** Heavy Sky adds difficulty for players who want it.
- **Help without shame:** after three early losses, the Hearthkeeper offers 2 extra vigor. It can be turned down.

### Lines we do not cross

Many players will be children, who cannot weigh up pressure tactics. The game has no:

- daily streaks that are lost, expiring rewards or "come back" notifications
- loot boxes, random paid rewards or paid currency
- energy timers, or paying to continue after a loss
- ads during a climb, or ads that a child must watch

After about 45 minutes the Hearthkeeper suggests a rest, once, at the Root House. Progress is saved at each landing, so stopping never costs anything.

## Money and store rules

The target age decides this, so it needs settling before ads or purchases are built.

- **Apple Kids Category:** third-party ads and analytics are not allowed, apart from narrow exceptions. Developers report rejections over AdMob and Firebase. Purchases and outside links need a parental gate.
- **Google Play Families:** no personalised ads to children, and only certified ad SDKs. A mixed-age app needs a neutral age screen.
- **US children's privacy law (COPPA):** sharing a child's personal data for targeted ads needs separate, verified parental consent.

**Recommended:** free to try up to the first area, then one purchase, behind a parental gate, that unlocks the whole game. No ads. This removes the ads SDK, the age screen and most of the privacy work. It changes `AGENTS.md`, which currently plans for ads.

Check the stores' current wording, and get legal advice, before submitting.

## Phones

One Godot 4.7 game and one JSON contract on both. Minimum iOS 17, landscape only. The HUD must keep clear of the notch and rounded corners (it does not yet). Target: 60 frames a second on an iPhone XS and a mid-range Android phone.

## Build order

Each step ends playable on both phones.

1. **Feel:** effects and sound for the current landing, HUD safe areas, Reduce motion.
2. **Weapons:** torch and sling, combos, the hopper and guard, a simple Pegs screen.
3. **Climb:** 12 landings, doors, boons, sparks and ash, saving.
4. **Boss and areas:** Olive Dark, Kiln Stairs, the Clay Warden, Lumen's forms, duos.
5. **Home:** Hearth, Almanac, Chronicle, Heavy Sky, dialogue, settings.
6. **Release:** purchase and parental gate, store listings, privacy, testing with families.

At steps 1, 2 and 3, watch a few children play, with their parents' permission. Where they get stuck or smile is better evidence than any number here.

## Approaches considered

- **Order:** effects first (chosen) rather than weapons first, because all weapons reuse the same hit, spark and shake pieces.
- **Weapon code:** one shared attack component with a data resource per weapon (chosen), rather than a script per weapon, so tuning and boons apply to all three.
