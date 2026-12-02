module ActivityStreams
  # The actor has created the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-create
  class Create < Activity
    TYPE = 'Create'.freeze
  end
end
