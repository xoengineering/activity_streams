module ActivityStreams
  # A link to a hashtag, used in an object's `tag`.
  #
  # A Mastodon/Fediverse extension: `as:Hashtag` is in the ActivityStreams
  # namespace but not the published vocabulary. Mastodon sends `href` and `name`.
  #
  # @see https://docs.joinmastodon.org/spec/activitypub/#Hashtag
  class Hashtag < Link
    TYPE = 'Hashtag'.freeze
  end
end
