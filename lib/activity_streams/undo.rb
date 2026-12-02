module ActivityStreams
  # The actor is undoing the object, a previous activity.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-undo
  class Undo < Activity
    TYPE = 'Undo'.freeze
  end
end
