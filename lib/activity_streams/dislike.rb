module ActivityStreams
  # The actor dislikes the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-dislike
  class Dislike < Activity
    TYPE = 'Dislike'.freeze
  end
end
