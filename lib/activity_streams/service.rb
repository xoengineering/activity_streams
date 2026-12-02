module ActivityStreams
  # A service of any kind, as an actor.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-service
  class Service < Actor
    TYPE = 'Service'.freeze
  end
end
