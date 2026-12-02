module ActivityStreams
  # The actor is ignoring the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-ignore
  class Ignore < Activity
    TYPE = 'Ignore'.freeze
  end
end
