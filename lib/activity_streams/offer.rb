module ActivityStreams
  # The actor is offering the object, optionally to the target.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-offer
  class Offer < Activity
    TYPE = 'Offer'.freeze
  end
end
