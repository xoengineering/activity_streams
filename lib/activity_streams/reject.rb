module ActivityStreams
  # The actor is rejecting the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-reject
  class Reject < Activity
    TYPE = 'Reject'.freeze
  end
end
