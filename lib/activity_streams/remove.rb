module ActivityStreams
  # The actor is removing the object, optionally from the origin.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-remove
  class Remove < Activity
    TYPE = 'Remove'.freeze
  end
end
