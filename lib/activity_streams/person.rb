module ActivityStreams
  # An individual person, as an actor.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-person
  class Person < Actor
    TYPE = 'Person'.freeze
  end
end
