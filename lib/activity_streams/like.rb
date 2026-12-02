module ActivityStreams
  # The actor likes, recommends, or endorses the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-like
  class Like < Activity
    TYPE = 'Like'.freeze
  end
end
