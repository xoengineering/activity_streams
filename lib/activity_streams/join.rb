module ActivityStreams
  # The actor has joined the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-join
  class Join < Activity
    TYPE = 'Join'.freeze
  end
end
