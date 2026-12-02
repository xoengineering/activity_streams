module ActivityStreams
  # The actor has moved the object from the origin to the target.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-move
  class Move < Activity
    TYPE = 'Move'.freeze
  end
end
