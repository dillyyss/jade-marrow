# Private Marrow transport v9 (v0.0.31)

Reference: upstream Jade commit c89c81074bc55a41ee8d31644d1f901c320d2f91, original Java protocol 9. This is not Java/Fabric/NeoForge wire compatible. Private v2 through v8 peers fall back to local-only HUD. Both endpoints must run matching protocol v9 builds for server data. Tested with Marrow 0.3.14.

Item frames and accessibility variants in 0.0.24 read local entity mirrors. Neither sends provider requests or changes the protocol.

Painting variants and cube sizes in 0.0.25 use client visual metadata. No packet fields or permissions changed.

## Handshake

32 bytes little endian; magic 0x31484A4D, private revision 9, upstream reference 9, kind 1/2, echoed nonzero u64 nonce, block catalog 12, entity catalog 8. Previous gate and channel names retained. 2s heartbeat; 10s acknowledgement expiry. The channel gate indicates peer capability, not authorization. World identity/dimension changes reset both provider caches, focus and damage state.

## Block request/reply

44 bytes little endian; magic 0x3342484A, revision 9, nonce u64 at 8, dimension/x/y/z i32 at 16/20/24/28, kind u32 at 32, value u64 at 36. Request value all ones. Kind 1/2 = hive/nest (0–3 occupants); 3 = hopper (0/1 locked); 4 = brewing (fuel low 16, ticks next 16; vanilla limits 0–20 / 0–400); 5 = ordinary spawner (nonzero canonical entity type hash). Valid zero is distinguished from missing. For kinds 1–5 no text, NBT or item metadata is transmitted.

Kinds 6 through 13 use 44-byte requests and 368–496 byte responses. Optional control-free UTF-8 custom names occupy the tail from offset 368 only after access checks pass. Locked and unopened loot replies have no tail. Kinds 6, 7 and 8 select furnace, smoker and blast furnace. Low 32 bits hold cooking ticks spent and high 32 bits hold total cooking ticks. Kinds 9 through 13 select barrel, dispenser, dropper, single chest and single trapped chest. Status 0 allows plain slots, 1 means unopened loot and 2 means locked. Each of 27 records at offset 44 + 12*i stores a u64 item hash and u32 count. Unused slots and all slots for nonzero storage status must be zero. Reject counts over 99, missing IDs, invalid timers and out-of-range slots. Never send a metadata handle. Skip the group on any nonzero component patch ID.

Before reading slots, verify loaded chunks, reach, line of sight, block kind, player permission, spectator state, slot count, loot state and lock flags. Deny double containers and any locked contents even when the player has a key. This is stricter than upstream creative/spectator exemptions. Server responses include all allowed slots for local grouping and sorting. Normal and detailed amounts limit rendering.

Kind 18 returns a vanilla disc hash or zero in 44 bytes. Kinds 19 (lectern), 20 (standing head) and 21 (wall head) use 176-byte replies. Value is a book item hash or 1 for heads. A u32 byte count at offset 44 precedes 128 zero-padded bytes of UTF-8 display name or profile name. Only writable books may omit the label. No pages, author fields, profile IDs or NBT are included.

Kinds 22 and 23 select campfire and soul campfire. The 44-byte request passes the usual type, reach, loaded path, interaction, spectator and outline checks. The 92-byte response has zero value and four compact u64 item hash plus u32 remaining-tick records. Empty records must trail and be all zero. No metadata or custom titles. These use the dedicated campfire read and never open a container.

Kinds 14 through 17 select calibrated sculk sensors facing north, south, west and east. A 44-byte reply carries the 0 to 15 input signal. Check the source neighborhood is loaded before reading the neighbor opposite the sensor facing.

## Mob request/reply

98-byte base, little endian; magic 0x334D4A4D, revision 9, nonce u64 at 8, dimension i32 at 16, request/reply flag u32 at 20, UUID halves u64 at 24/32, canonical entity type hash u64 at 40, health/max health/absorption f32 at 48/52/56, armor u32 at 60. Phase and ticks are u32 at 64 and 68. Phase 0 is absent, 1 growing, 2 paused, 3 breeding cooldown and 4 in love. Only phases 1 and 3 permit nonzero ticks and require 1 through 2147483647. Offset 72 stores a u32 name length followed by 16 zero-padded bytes at 76. Only ASCII profile letters, digits and underscores are allowed. Zero length omits the name. Resolve only the sender or a nearby visible player with matching profile and entity UUID, dimension, loaded path, reach and clear outline ray. Byte 92 is zero on requests. For bees, bit 0 means nectar and bit 1 means angry. Value 4 indicates the sheared title for sheep, mooshrooms, snow golems or bogged. Value 8 means a shearable copper golem. All other combinations are rejected. No hive, flower or anger target is sent. Wither power uses existing validated health and maximum. Raw age, owner UUID and flags never leave the server. Horse base attributes are read locally. Requests have zero response fields. Responses require finite bounded actual vitals. Target identity is UUID + dimension + type, never a client-provided server handle. The client does not request player, invisible, dead or nonliving targets. Players continue to use the prior mirrored player-vitals path. No owner UUIDs, trade lists, equipment payloads or arbitrary NBT are transmitted.

Requests are 99 bytes. Byte 93 requests a timer (0 or 1, only supported types may request one). Bytes 94–97 must be zero. Byte 98 requests effects (0 or 1). Responses are 98–467 bytes. Byte 93 selects absent, egg, scute, sniff, restock ready, restock cooldown or daily limit (0–6). Bytes 94–97 hold signed remaining ticks. Zero is distinct from absence. Reject incompatible species, values at or above 48000 for drops, nonpositive sniff times, and restock times beyond 2400 or 12000 respectively.

A response may append up to 41 unique nine-byte visible-effect records in sorted order. Each has a zero-based vanilla catalog index, category and amplifier (one byte each), i32 duration (-1 infinite) and u16 elapsed application time capped at 500 ms. Discard invalid sizes, IDs, duplicates, categories, durations and ages. Update timestamps stay server-side. Private revision 9 and Java Jade protocol 9 share a number only.

Pet Armor in 0.0.23 uses the current validated mob vitals response as its eligibility check. It reads only the target’s mirrored BODY slot locally. No new packet fields or capabilities were added. Growth and breeding can request mob data even if both vitals toggles are off.

## Validation and lifetime

250ms refresh, one outstanding request per current target, 1s reply/cache expiry. Reject unsolicited, stale, malformed, mismatched or invalid results. Server accepts known sender and matching peer gate only. Both paths share the previous fixed 1024-slot 50ms rate limiter, with collisions denying and bounded drains (16 requests per path per tick). Block validation retains exact type, loaded chunk, current server eye height and block reach, mayInteract and outline ray to block center. Mob lookup queries at most 128 nearby mirrored entities using current entity interaction range (finite, 0–64), denies a full query buffer, requires exact UUID/type/dimension, living/non-invisible/non-dead/non-spectator/non-player flags, center in range, all eye-to-center rectangle chunks loaded, and clear outline ray before typed inspection. No forced chunk loads or world writes. These checks are conservative and differ from upstream Jade's exact target eligibility, reach deviation and singleplayer bypass. Actual host snapshot and ray behavior, integrated/dedicated transport, and cache semantics require live tests. Rate-limit state stores only transient sender/time. This is not a server configuration-sync or provider extension API.
