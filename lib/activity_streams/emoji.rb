module ActivityStreams
  # A custom emoji, used in an object's `tag`; its image is in `icon`.
  #
  # A Mastodon/Fediverse extension from the Mastodon vocabulary (`toot:Emoji`).
  # Mastodon sends `id`, `name` (the `:shortcode:`), `icon`, and `updated`.
  #
  # @see https://docs.joinmastodon.org/spec/activitypub/#Emoji
  class Emoji < Object
    TYPE = 'Emoji'.freeze
  end
end
