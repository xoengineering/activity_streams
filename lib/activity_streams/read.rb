module ActivityStreams
  # The actor has read the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-read
  class Read < Activity
    TYPE = 'Read'.freeze
  end
end
