module ActivityStreams
  # The actor has arrived at the location.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-arrive
  class Arrive < IntransitiveActivity
    TYPE = 'Arrive'.freeze
  end
end
