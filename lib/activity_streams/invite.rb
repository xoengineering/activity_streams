module ActivityStreams
  # An Offer where the actor is inviting the target to the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-invite
  class Invite < Offer
    TYPE = 'Invite'.freeze
  end
end
