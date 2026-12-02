module ActivityStreams
  # The actor has added the object to the target.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-add
  class Add < Activity
    TYPE = 'Add'.freeze
  end
end
