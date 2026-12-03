# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this gem uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- **Breaking:** new codebase for ActivityStreams 2.0. It is not compatible with the
  ActivityStreams 1.0 `activity_streams` gem (0.2.2 and earlier). See the README.

### Added

- Gem scaffold
- `ActivityStreams::Object` with all core ActivityStreams 2.0 Object properties
- `#to_h` / `#to_json` serialization (camelCase keys, nils removed, `Time` → ISO 8601)
- `ActivityStreams.parse` for JSON strings and hashes, preserving unknown properties
- `ActivityStreams::Link`
- `ActivityStreams::Activity`
- `ActivityStreams::IntransitiveActivity`
- Activity types: Create, Update, Delete
- Activity types: Follow, Accept, Reject, TentativeAccept, TentativeReject
- Activity types: Like, Dislike, Announce, Undo
- Activity types: Add, Remove, Move
- Activity types: Ignore, Block, Flag
- Activity types: Join, Leave, Listen, Read, View, Offer, Invite, Arrive, Travel
- `ActivityStreams::Question` with `anyOf`, `closed`, `oneOf`, and Mastodon's `votersCount`
- `ActivityStreams::Document` with `height`, `width`, and Mastodon's `blurhash` and `focalPoint`
- Document types: Audio, Image, Page, Video
- Object types: Article, Event, Note
- `ActivityStreams::Place` with `accuracy`, `altitude`, `latitude`, `longitude`, `radius`, and `units`
- `ActivityStreams::Profile` with `describes`
- `ActivityStreams::Relationship` with `object`, `relationship`, and `subject`
- `ActivityStreams::Tombstone` with `deleted` and `formerType`
- `ActivityStreams::Collection` with `current`, `first`, `items`, `last`, and `totalItems`
- `ActivityStreams::OrderedCollection` with `orderedItems`
- `ActivityStreams::CollectionPage` with `next`, `partOf`, and `prev` (Ruby: `next_page`, `part_of`, `previous_page`)
- `ActivityStreams::OrderedCollectionPage` with CollectionPage's properties and `startIndex`
- `ActivityStreams::Actor` abstract base with ActivityPub, Security (`publicKey`), and Mastodon actor properties
- Actor types: Application, Group, Organization, Person, Service
- Link types: Hashtag, Mention
- Mastodon extension types: `ActivityStreams::Emoji`, and `ActivityStreams::PropertyValue` with `value`
- `ActivityStreams::Context` with `ACTIVITY_STREAMS`, `SECURITY`, `MASTODON_EXTENSIONS`, and `MASTODON` JSON-LD contexts
