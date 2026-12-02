module ActivityStreams
  # The actor accepts the object, optionally into the context given by target.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-accept
  class Accept < Activity
    TYPE = 'Accept'.freeze
  end
end
