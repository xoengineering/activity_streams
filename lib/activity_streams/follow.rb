module ActivityStreams
  # The actor is following the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-follow
  class Follow < Activity
    TYPE = 'Follow'.freeze
  end
end
