module ActivityStreams
  # The actor is traveling to the target from the origin.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-travel
  class Travel < IntransitiveActivity
    TYPE = 'Travel'.freeze
  end
end
