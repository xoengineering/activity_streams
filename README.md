# ActivityStreams

A pure Ruby [ActivityStreams 2.0](https://www.w3.org/TR/activitystreams-core/) object model for the Fediverse.
Parse ActivityStreams JSON into Ruby objects, build objects in Ruby, and serialize them back to JSON.

Includes the [ActivityPub](https://www.w3.org/TR/activitypub/) actor properties
and the Mastodon extensions that are de facto required for Fediverse interop.

## Features

- Every type in the [ActivityStreams vocabulary](https://www.w3.org/TR/activitystreams-vocabulary/):
  Objects, Links, Activities, Actors, and Collections
- Mastodon / Fediverse extensions: `Hashtag`, `Emoji`, `PropertyValue`, `sensitive`, `blurhash`,
  `focalPoint`, `votersCount`, `featured`, `manuallyApprovesFollowers`, `movedTo`, and more
- Unknown properties are kept, so documents round-trip without losing data
- Unknown types parse as `ActivityStreams::Object` with their `type` preserved
- Immutable value objects with value equality
- Zero runtime dependencies, no Rails

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'activity_streams'
```

And then execute:

```sh
bundle install
```

## Usage

### Parsing

```ruby
require 'activity_streams'

activity = ActivityStreams.parse(json_string)

activity                    # => #<ActivityStreams::Create ...>
activity.actor              # => "https://example.com/users/alice"
activity.object             # => #<ActivityStreams::Note ...>
activity.object.content     # => "<p>Hello, world!</p>"
activity.object.attachment  # => [#<ActivityStreams::Image ...>]
```

`ActivityStreams.parse` accepts a JSON string or a hash with string or symbol keys.
The `type` property picks the class.
Nested hashes with a `type` are parsed into objects too.
Hashes without a `type` (like `publicKey` or `endpoints`) stay hashes.

Invalid JSON, or JSON that isn't an object, raises `ActivityStreams::ParseError`.

### Building

```ruby
note = ActivityStreams::Note.new(
  attributed_to: 'https://example.com/users/alice',
  content:       '<p>Hello, world!</p>',
  id:            'https://example.com/notes/1',
  published:     Time.now,
  tag:           [ActivityStreams::Hashtag.new(href: 'https://example.com/tags/ruby', name: '#ruby')],
  to:            ['https://www.w3.org/ns/activitystreams#Public']
)

create = ActivityStreams::Create.new(
  actor:           'https://example.com/users/alice',
  id:              'https://example.com/notes/1/activity',
  json_ld_context: ActivityStreams::Context::MASTODON,
  object:          note
)
```

Ruby attributes are snake_case versions of the JSON property names:
`attributedTo` is `attributed_to`, `inReplyTo` is `in_reply_to`, and so on.

Two names differ:

- `json_ld_context` is the JSON-LD `@context`
  (`context` is the ActivityStreams `context` property)
- `next_page` and `previous_page` are `next` and `prev` on collection pages

### Serializing

```ruby
create.to_h    # => { '@context': [...], id: '...', type: 'Create', actor: '...', object: { ... } }
create.to_json # => '{"@context":[...],"id":"...","type":"Create",...}'
```

`#to_h` returns the JSON shape: camelCase symbol keys, `nil` values removed,
`@context`, `id`, and `type` first.
`Time` values become ISO 8601 UTC strings.
Nested objects don't repeat their `@context`.

### Unknown properties and types

Properties this gem doesn't know about are kept in `additional_properties`
and written back out by `#to_h` and `#to_json`:

```ruby
note = ActivityStreams.parse('{"type":"Note","atomUri":"https://example.com/atom/1"}')

note.additional_properties # => { atomUri: 'https://example.com/atom/1' }
note.to_json               # => '{"type":"Note","atomUri":"https://example.com/atom/1"}'
```

Unknown types parse as `ActivityStreams::Object`, keeping their `type`.
When `type` is an array, the first type this gem knows wins.

### JSON-LD contexts

```ruby
ActivityStreams::Context::ACTIVITY_STREAMS    # => 'https://www.w3.org/ns/activitystreams'
ActivityStreams::Context::SECURITY            # => 'https://w3id.org/security/v1'
ActivityStreams::Context::MASTODON_EXTENSIONS # => { 'manuallyApprovesFollowers' => 'as:manuallyApprovesFollowers', ... }
ActivityStreams::Context::MASTODON            # => [ACTIVITY_STREAMS, SECURITY, MASTODON_EXTENSIONS]
```

## Types

| Kind                  | Types |
|-----------------------|-------|
| Core                  | `Object`, `Link`, `Activity`, `IntransitiveActivity`, `Collection`, `OrderedCollection`, `CollectionPage`, `OrderedCollectionPage` |
| Activities            | `Accept`, `Add`, `Announce`, `Arrive`, `Block`, `Create`, `Delete`, `Dislike`, `Flag`, `Follow`, `Ignore`, `Invite`, `Join`, `Leave`, `Like`, `Listen`, `Move`, `Offer`, `Question`, `Read`, `Reject`, `Remove`, `TentativeAccept`, `TentativeReject`, `Travel`, `Undo`, `Update`, `View` |
| Actors                | `Application`, `Group`, `Organization`, `Person`, `Service` |
| Objects               | `Article`, `Audio`, `Document`, `Event`, `Image`, `Note`, `Page`, `Place`, `Profile`, `Relationship`, `Tombstone`, `Video` |
| Links                 | `Mention`, `Hashtag` |
| Mastodon extensions   | `Emoji`, `Hashtag`, `PropertyValue` |

All actor types inherit from `ActivityStreams::Actor`, an abstract base (not an ActivityStreams type)
holding the ActivityPub actor properties (`inbox`, `outbox`, `followers`, …)
and Mastodon's (`publicKey`, `featured`, `manuallyApprovesFollowers`, `discoverable`, …).

## Prior art: `activity_streams` 0.2.x

This gem takes over the `activity_streams` name on RubyGems from
[Ruben Fonseca's gem](https://github.com/webcracy/activity_streams)
(versions 0.0.0–0.2.2, last released in 2010).
It is a new codebase, not a fork, and it is **not backward compatible**:

- 0.2.x parses the earlier [ActivityStreams 1.0](http://activitystrea.ms/specs/json/1.0/) format,
  from Atom XML (`ActivityStreams::Feed.from_xml`) and the JSON of that era (`ActivityStreams::Feed.from_json`).
  It returns `Hashie::Mash` entries with `verbs`, `objects`, and `actor`.
- 0.3.0 and later parse ActivityStreams 2.0 JSON-LD with `ActivityStreams.parse`.
  There is no `Feed` class and no Atom/XML support.

It is not a drop-in replacement, and the 0.2.x test suite does not run against it.
If you depend on 0.2.x, pin it: `gem 'activity_streams', '~> 0.2.2'`.

## Development

```sh
bin/setup
bundle exec rspec
bundle exec rubocop
```

Or run both with `bundle exec rake`.

## Contributing

Bug reports and pull requests are welcome on GitHub at
https://github.com/xoengineering/activity_streams.
Contributors are expected to follow the [code of conduct](CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](LICENSE.md).

## References

- [ActivityStreams 2.0 Core](https://www.w3.org/TR/activitystreams-core/)
- [ActivityStreams 2.0 Vocabulary](https://www.w3.org/TR/activitystreams-vocabulary/)
- [ActivityPub](https://www.w3.org/TR/activitypub/)
- [Mastodon ActivityPub extensions](https://docs.joinmastodon.org/spec/activitypub/)
