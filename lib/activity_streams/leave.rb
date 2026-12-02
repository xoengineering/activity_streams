module ActivityStreams
  # The actor has left the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-leave
  class Leave < Activity
    TYPE = 'Leave'.freeze
  end
end
