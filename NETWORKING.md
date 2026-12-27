# Private Marrow transport v20 (v0.0.47)

All channels require v20. Packet lengths and authorization rules remain unchanged. The low seven bits of a slot word still represent ordinary quantities 0–99. Reject 100 and 101. Tags 102–127 imply a count of one and reconstruct a local variant code as 0x80000000 | ((tag - 102) << 25) | (word >> 7). A shelf response carries that same code directly with quantity one.

- 0x80000000–0x87FFFFFF holds two seven-bit vanilla level ordinals over 13 positive wear bits.
- 0x88000000–0xB1FFFFFF holds the rank of three ordered level ordinals over 11 positive wear bits, relative to 0x88000000.
- 0xB2000000 and 0xB3000000 are bases for four direct or stored levels respectively, without wear. Stored entries require enchanted books.

Rank strictly increasing ordinals by summing C(ordinal, position), counting positions from one. Reject out-of-range ranks, two levels of one enchantment, inconsistent damage and noncanonical component bytes. The local MCP1 buffer is bounded at 224 bytes. No raw component bytes cross the network.

# Private Marrow transport v19 (v0.0.46)

All channels require v19. Codes 0xE00000 through 0xFFFFFF encode one direct enchantment in bits 14–20 using the v18 ordinal table, with 1–16383 damage in bits 0–13. Zero wear is invalid in this range. The server checks the entire two-entry MCP1 patch in unsigned key hash order. Clients reconstruct both components locally after response validation. No extra packet bytes or changes to visibility, sender, reach or loot rules.

# Private Marrow transport v18 (v0.0.44)

All channels require v18. Existing single-component encodings remain. Two entries use 0x900000 or 0x904000 (stored) plus two seven-bit ordinals, least significant first. Three use 0xA00000 or 0xC00000 (stored) plus three ordinals. Each ordinal indexes the 128 vanilla levels in registry name then ascending level order. Require strictly increasing names, exact component bytes, and enchanted books for stored entries. Packet sizes, rate limits and access checks are unchanged.

# Private Marrow transport v17 (v0.0.43)

All channels require v17. Packet sizes and permission checks are unchanged. Stack codes 1 through 0x7fffff mean damage. In 0x800000 through 0xffffff only prefix 0x80 (direct) or 0x81 (stored on enchanted books) followed by a vanilla index byte and valid level byte are accepted. Dye retains the high flag. Both endpoints check the catalog. Servers compare the complete canonical patch and clients reconstruct locally within the existing cache budget.

# Private Marrow transport v16 (v0.0.42)

Catalog counts are 17 and 10. Kind 331 requires a permitted, loaded and aimed Ender Chest within reach. Only the authenticated sender supplies the player identity. The reply goes only to that player and contains 27 slot records with status zero and no custom title. Other v15 bounds remain unchanged.

# Private Marrow transport v15 (v0.0.41)

Catalog counts stay at 16 and 10. All channels reject v14. Existing permissions, target validation, packet rate and cache expiry remain in effect.

Inventory records preserve the 12-byte stride. The low seven bits of the quantity word carry count 1–99. Empty slots require zero throughout. The upper 25 bits carry a variant. Zero is plain, 1–0xFFFFFF is damage, and 0x1000000–0x1FFFFFF is a 24-bit dyed color with bit 24 set. Campfire timers retain their original full-width field. Focused shelf replies are 49 bytes, with count at 44 and the bounded little-endian variant at 45. Combined chest replies remain at most 820 bytes.

The sender accepts only a byte-for-byte match to a canonical single-entry MCP1 patch for the two keys. No arbitrary patch bytes or server metadata handles are transmitted. After matching a fresh nonce and target the client reconstructs the patch and interns at most 256 distinct variants per world cache. A failed import suppresses the inventory. Plain stacks require no import.

# Private Marrow transport v14 (v0.0.40)

The handshake expects 16 block catalog entries and 10 entity entries. All channels reject v13 peers. Other servers retain the local HUD.

Paired chest keys 251–330 encode material, facing and side. Both client and server check the reciprocal partner state before using a preview. The server derives the partner from the targeted state and checks the sender's interaction permission, measured reach and loaded chunk for both halves. The original target also requires both outline rays. The server rejects spectators and only accepts a combined 54-slot container. Marrow checks both locks and loot tables. Locked and unopened replies contain only status and zero slots, with no name or loot identifier. Unknown access or component patches suppress the preview.

The existing 44-byte header precedes 54 fixed 12-byte slot records and at most 128 UTF-8 title bytes. Double replies are 692–820 bytes. Other inventory replies stay at 368–496 bytes. All are below the SDK's 1200-byte lossy limit. Existing rate, expiry and nonce rules still apply.

# Private Marrow transport v13 (v0.0.38)

Handshake catalog counts are 15 and 10. Older versions retain client-only operation. The 44-byte block path uses kind 249 for comparator output (0–15) and 250 for positive signed 32-bit trial cooldown ticks while in cooldown state. Both check the server pose ray in addition to the loaded path, reach, interaction and target checks. The comparator center ray aims at half the two-pixel plate height. Entity timer 7 carries positive conversion ticks for zombie villagers only. Copper golems alone accept wax bit 16, optionally combined with shearable bit 8. Existing packet ceilings, nonce, cache and rate limits apply.

# Private Marrow transport v12 (v0.0.36)

Reference: upstream Jade commit c89c81074bc55a41ee8d31644d1f901c320d2f91, original Java protocol 9. This is not Java/Fabric/NeoForge wire compatible. Private v2 through v11 peers fall back to local-only HUD. Both endpoints must run matching protocol v12 builds for server data. Tested with Marrow 0.3.14.

Item frames and accessibility variants in 0.0.24 read local entity mirrors. Neither sends provider requests or changes the protocol.

Painting variants and cube sizes in 0.0.25 use client visual metadata. No packet fields or permissions changed.

## Handshake

32 bytes little endian; magic 0x31484A4D, private revision 12, upstream reference 9, kind 1/2, echoed nonzero u64 nonce, block catalog 13, entity catalog 8. Previous gate and channel names retained. 2s heartbeat; 10s acknowledgement expiry. The channel gate indicates peer capability, not authorization. World identity/dimension changes reset both provider caches, focus and damage state.

## Block request/reply

44 bytes little endian; magic 0x3342484A, revision 12, nonce u64 at 8, dimension/x/y/z i32 at 16/20/24/28, kind u32 at 32, value u64 at 36. Request value all ones. Kind 1/2 = hive/nest (0–3 occupants); 3 = hopper (0/1 locked); 4 = brewing (fuel low 16, ticks next 16; vanilla limits 0–20 / 0–400); 5 = ordinary spawner (nonzero canonical entity type hash). Valid zero is distinguished from missing. For kinds 1–5 no text, NBT or item metadata is transmitted.

Kinds 6 through 13 and 204 through 242 use 44-byte requests and 368–496 byte responses. Optional control-free UTF-8 custom names occupy the tail from offset 368 only after access checks pass. Locked and unopened loot replies have no tail. Kinds 6, 7 and 8 select furnace, smoker and blast furnace. Low 32 bits hold cooking ticks spent and high 32 bits hold total cooking ticks. Kinds 9 through 13 select barrel, dispenser, dropper, single chest and single trapped chest. Status 0 allows plain slots, 1 means unopened loot and 2 means locked. Each of 27 records at offset 44 + 12*i stores a u64 item hash and u32 count. Unused slots and all slots for nonzero storage status must be zero. Reject counts over 99, missing IDs, invalid timers and out-of-range slots. Never send a metadata handle. Skip the group on any nonzero component patch ID.

Kinds 204 through 217 carry grouped-preview source slots. Kind 204 identifies the six-slot chiseled bookshelf. Kinds 205 through 217 identify three-slot shelves in js_base material order. The client selects this path only with Show Details and Item Storage enabled and a nonzero detail limit. The key is a display preference and provides no authorization.

Kinds 218 through 234 identify shulker boxes in the ji_kind table order. Kinds 235 through 242 identify single copper chests in oxidation order, unwaxed then waxed. Both require exactly 27 slots. All kinds 204 through 242 additionally require a first hit from the server player's own pose and view direction on the same position, state and material. Slot-specific shelf requests remain separate.

Kinds 243 and 244 identify the nine-slot crafter and single-slot decorated pot. Kinds 245 and 246 select inventory alone for a hopper or brewing stand. Kinds 247 and 248 select both the inventory and the corresponding scalar from kinds 3 and 4. Both machines require exactly five slots. All six kinds use the same independent first-hit and material checks as the shulker boxes, plus the shared permission and loaded-target checks.

Combined replies put the scalar in the upper 32 bits of the header value and container status in the lower 32 bits. Status 3 is exclusive to combined replies and means inventory unavailable. It requires a 368-byte packet with every byte after the header zero. No inventory or name is cached for that status. Scalar and storage fields are validated before caching. If Item Storage is disabled or its current amount is zero, only the original scalar request is eligible.

Before reading slots, verify loaded chunks, reach, line of sight, block kind, player permission, spectator state, slot count, loot state and lock flags. Deny double containers and any locked contents even when the player has a key. This is stricter than upstream creative/spectator exemptions. Server responses include all allowed slots for local grouping and sorting. Normal and detailed amounts limit rendering.

Kind 18 returns a vanilla disc hash or zero in 44 bytes. Kinds 19 (lectern), 20 (standing head) and 21 (wall head) use 176-byte replies. Value is a book item hash or 1 for heads. A u32 byte count at offset 44 precedes 128 zero-padded bytes of UTF-8 display name or profile name. Only writable books may omit the label. No pages, author fields, profile IDs or NBT are included.

Kinds 24 through 203 identify one shelf material, slot and front direction. Compute kind as base + 4 × slot + side, where north, south, west and east are 0 through 3. The chiseled bookshelf uses base 24 and slots 0 through 5. The thirteen shelf materials use bases 48 through 192 in increments of 12, in the js_base table order, with slots 0 through 2. The slot and side form part of the cache key.

The normal 44-byte request never supplies a look vector. In addition to the shared target, dimension, center reach, loaded path, permission and spectator checks, the server computes the player view direction from its own yaw and pitch, checks the chunks along the ray and requires a first outline hit matching position, block state, front face and selected slot. Chiseled slots must be occupied. A container must have the expected size and allow opening, with no double-container, lock or loot-table flags. Only the selected slot is read. Omit empty and component-patched stacks. The 45-byte reply contains the item hash at offset 36 and a count from 1 through 99 at offset 44. No stack NBT, tooltip lines, remote metadata handles or unrelated slots are sent.

Kinds 22 and 23 select campfire and soul campfire. The 44-byte request passes the usual type, reach, loaded path, interaction, spectator and outline checks. The 92-byte response has zero value and four compact u64 item hash plus u32 remaining-tick records. Empty records must trail and be all zero. No metadata or custom titles. These use the dedicated campfire read and never open a container.

Kinds 14 through 17 select calibrated sculk sensors facing north, south, west and east. A 44-byte reply carries the 0 to 15 input signal. Check the source neighborhood is loaded before reading the neighbor opposite the sensor facing.

## Mob request/reply

98-byte base, little endian; magic 0x334D4A4D, revision 12, nonce u64 at 8, dimension i32 at 16, request/reply flag u32 at 20, UUID halves u64 at 24/32, canonical entity type hash u64 at 40, health/max health/absorption f32 at 48/52/56, armor u32 at 60. Phase and ticks are u32 at 64 and 68. Phase 0 is absent, 1 growing, 2 paused, 3 breeding cooldown and 4 in love. Only phases 1 and 3 permit nonzero ticks and require 1 through 2147483647. Offset 72 stores a u32 name length followed by 16 zero-padded bytes at 76. Only ASCII profile letters, digits and underscores are allowed. Zero length omits the name. Resolve only the sender or a nearby visible player with matching profile and entity UUID, dimension, loaded path, reach and clear outline ray. Byte 92 is zero on requests. For bees, bit 0 means nectar and bit 1 means angry. Value 4 indicates the sheared title for sheep, mooshrooms, snow golems or bogged. Value 8 means a shearable copper golem. All other combinations are rejected. No hive, flower or anger target is sent. Wither power uses existing validated health and maximum. Raw age, owner UUID and flags never leave the server. Horse base attributes are read locally. Requests have zero response fields. Responses require finite bounded actual vitals. Target identity is UUID + dimension + type, never a client-provided server handle. The client does not request player, invisible, dead or nonliving targets. Players continue to use the prior mirrored player-vitals path. No owner UUIDs, trade lists, equipment payloads or arbitrary NBT are transmitted.

Requests are 99 bytes. Byte 93 requests a timer (0 or 1, only supported types may request one). Bytes 94–97 must be zero. Byte 98 requests effects (0 or 1). Responses are 98–467 bytes. Byte 93 selects absent, egg, scute, sniff, restock ready, restock cooldown or daily limit (0–6). Bytes 94–97 hold signed remaining ticks. Zero is distinct from absence. Reject incompatible species, values at or above 48000 for drops, nonpositive sniff times, and restock times beyond 2400 or 12000 respectively.

A response may append up to 41 unique nine-byte visible-effect records in sorted order. Each has a zero-based vanilla catalog index, category and amplifier (one byte each), i32 duration (-1 infinite) and u16 elapsed application time capped at 500 ms. Discard invalid sizes, IDs, duplicates, categories, durations and ages. Update timestamps stay server-side. Private revision 12 is independent of Java Jade protocol 9.

Pet Armor in 0.0.23 uses the current validated mob vitals response as its eligibility check. It reads only the target’s mirrored BODY slot locally. No new packet fields or capabilities were added. Growth and breeding can request mob data even if both vitals toggles are off.

## Validation and lifetime

250ms refresh, one outstanding request per current target, 1s reply/cache expiry. Reject unsolicited, stale, malformed, mismatched or invalid results. Server accepts known sender and matching peer gate only. Both paths share the previous fixed 1024-slot 50ms rate limiter, with collisions denying and bounded drains (16 requests per path per tick). Block validation retains exact type, loaded chunk, current server eye height and block reach, mayInteract and outline ray to block center. Mob lookup queries at most 128 nearby mirrored entities using current entity interaction range (finite, 0–64), denies a full query buffer, requires exact UUID/type/dimension, living/non-invisible/non-dead/non-spectator/non-player flags, center in range, all eye-to-center rectangle chunks loaded, and clear outline ray before typed inspection. No forced chunk loads or world writes. These checks are conservative and differ from upstream Jade's exact target eligibility, reach deviation and singleplayer bypass. Actual host snapshot and ray behavior, integrated/dedicated transport, and cache semantics require live tests. Rate-limit state stores only transient sender/time. This is not a server configuration-sync or provider extension API.
