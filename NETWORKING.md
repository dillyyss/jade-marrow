# Marrow-native transport — v0.0.18

Original reference: Jade commit `c89c81074bc55a41ee8d31644d1f901c320d2f91`, upstream protocol 9, `ClientHandshakePacket`, `ServerHandshakePacket`, `RequestBlockPacket`, `BlockAccessorImpl`, `ObjectDataCenter`, `BeehiveProvider`, `Jade.tryAcquireRequest`. This is a distinct private Marrow wire protocol; it does **not** interoperate with Java/Fabric/NeoForge Jade.

## Handshake (32 bytes, little-endian)

| Offset | Value |
|---|---|
| 0 | u32 `0x31484A4D` (MJH1) |
| 4 | u32 private revision 2 |
| 8 | u32 upstream reference protocol 9 |
| 12 | u32 kind 1 hello or 2 acknowledgement |
| 16 | u64 nonzero echoed nonce |
| 24 | u32 block provider count 1 (beehive) |
| 28 | u32 entity provider count 0 |

Channels are hashes of `jade_marrow:handshake_c2s` and `jade_marrow:handshake_s2c`. Peer gate `0x4A414445`, retry/heartbeat 2 s, acknowledgement expiry 10 s. The gate is peer discovery, not authorization. Clients without a matching revision continue local-only. World/dimension epoch changes clear connection, focus, health history and provider cache.

## Beehive request/response (40 bytes, little-endian)

| Offset | Type | Value |
|---|---|---|
| 0 | u32 | `0x3242484A` (JHB2) |
| 4 | u32 | 2 |
| 8 | u64 | nonzero request nonce, echoed |
| 16 | i32 | dimension |
| 20,24,28 | i32 | block x,y,z |
| 32 | u32 | kind 1 beehive, 2 bee nest |
| 36 | u32 | request `0xFFFFFFFF`; response 0–3 occupants |

Channels are hashes of `jade_marrow:hive_c2s` and `jade_marrow:hive_s2c`. The client requests only a current hive/nest while the provider and block HUD are enabled and a v2 handshake is acknowledged. 250 ms normal refresh (upstream), one outstanding request, 1 s response/cache TTL; target changes discard pending and cached data. Only replies matching current dimension/position/kind, nonce and time window are used. A zero bee count is valid, absent data is not zero. Honey is client-visible block state and requires no request.

Server checks sender != 0, peer gate, known player, exact packet/version/length/kind, fixed 1024-slot 50 ms per-slot limiter (collisions deny; no per-packet dynamic allocation), same authoritative player dimension, living player snapshot, finite current eye/reach, range 0–64, center within current range, target chunk loaded, `player_may_interact`, outline ray to target center and exact actual vanilla block type. `beehive_info` never forces a chunk load. Invalid, absent, custom (>3) or stale data is omitted. Response only to requesting peer. Up to 16 handshake messages and 16 provider messages are drained per server tick; client up to 8 of each. No owner UUID, inventory, arbitrary NBT, sedation, or other entity/world data is transmitted. Rate state stores transient network ID/time only. No world writes or raw networking.

This is **stricter** than original Jade's block-position reach + default 21-block deviation and its singleplayer-owner bypass. Center ray and `mayInteract` can reject an otherwise valid vanilla Jade request. Not a generic authoritative entity-target validator, not wire parity, and no server config sync. A peer can send a syntactically valid provider request without first acknowledging a client handshake; access still requires all server checks. Native host snapshot accuracy, integrated-server transport, peer discovery and permission handling remain unverified. No inventory/entity provider is enabled.

## Live checks required

1. Test vanilla server (honey only), matching dedicated and integrated server (honey + count), v1 mismatched server (honey only).
2. Hives/nests with 0 through 3 bees, honey 0–5; compare original Jade with same theme/GUI scale. Test Lite/Shift, disabled plugin, profiles.
3. Look away, change hives, swap block type, disconnect, change dimension, reconnect and test high-latency replies. Never show count from another target.
4. Server test malformed lengths/nonce/version, >3 count, out-of-reach, unloaded, mismatched dimension, blocked ray, permission denial, burst rate. No private data or forced loads.
5. Compare original provider priority and rich text colors, and verify separate state domains in singleplayer.
