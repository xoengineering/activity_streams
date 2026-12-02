module ActivityStreams
  # A link to an actor mentioned in an object, used in an object's `tag`.
  #
  # Part of the ActivityStreams vocabulary (`as:Mention`), and how Mastodon and
  # the rest of the Fediverse mark mentions. Mastodon sends `href` and `name`.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-mention
  class Mention < Link
    TYPE = 'Mention'.freeze
  end
end
