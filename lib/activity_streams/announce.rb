module ActivityStreams
  # The actor is calling the target's attention to the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-announce
  class Announce < Activity
    TYPE = 'Announce'.freeze
  end
end
