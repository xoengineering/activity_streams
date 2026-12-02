module ActivityStreams
  # The actor has listened to the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-listen
  class Listen < Activity
    TYPE = 'Listen'.freeze
  end
end
