module ActivityStreams
  # JSON-LD `@context` values for use as an object's `json_ld_context`.
  #
  # Every constant is deeply frozen.
  #
  # @example
  #   ActivityStreams::Note.new(json_ld_context: ActivityStreams::Context::MASTODON)
  module Context
    ACTIVITY_STREAMS = 'https://www.w3.org/ns/activitystreams'.freeze

    SECURITY = 'https://w3id.org/security/v1'.freeze

    # Mastodon's JSON-LD term definitions for its extensions, in Mastodon's order.
    # Copied from the CONTEXT_EXTENSION_MAP in Mastodon's app/helpers/context_helper.rb.
    MASTODON_EXTENSIONS = Ractor.make_shareable(
      {
        'manuallyApprovesFollowers' => 'as:manuallyApprovesFollowers',
        'sensitive'                 => 'as:sensitive',
        'Hashtag'                   => 'as:Hashtag',
        'movedTo'                   => { '@id' => 'as:movedTo', '@type' => '@id' },
        'alsoKnownAs'               => { '@id' => 'as:alsoKnownAs', '@type' => '@id' },
        'toot'                      => 'http://joinmastodon.org/ns#',
        'Emoji'                     => 'toot:Emoji',
        'featured'                  => { '@id' => 'toot:featured', '@type' => '@id' },
        'featuredTags'              => { '@id' => 'toot:featuredTags', '@type' => '@id' },
        'schema'                    => 'http://schema.org#',
        'PropertyValue'             => 'schema:PropertyValue',
        'value'                     => 'schema:value',
        'ostatus'                   => 'http://ostatus.org#',
        'atomUri'                   => 'ostatus:atomUri',
        'inReplyToAtomUri'          => 'ostatus:inReplyToAtomUri',
        'conversation'              => 'ostatus:conversation',
        'focalPoint'                => { '@container' => '@list', '@id' => 'toot:focalPoint' },
        'blurhash'                  => 'toot:blurhash',
        'discoverable'              => 'toot:discoverable',
        'indexable'                 => 'toot:indexable',
        'memorial'                  => 'toot:memorial',
        'votersCount'               => 'toot:votersCount',
        'suspended'                 => 'toot:suspended',
        'attributionDomains'        => { '@id' => 'toot:attributionDomains', '@type' => '@id' }
      }
    )

    MASTODON = [ACTIVITY_STREAMS, SECURITY, MASTODON_EXTENSIONS].freeze
  end
end
