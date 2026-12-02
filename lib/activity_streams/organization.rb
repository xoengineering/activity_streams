module ActivityStreams
  # An organization, as an actor.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-organization
  class Organization < Actor
    TYPE = 'Organization'.freeze
  end
end
