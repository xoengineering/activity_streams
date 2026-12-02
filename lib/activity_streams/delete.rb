module ActivityStreams
  # The actor has deleted the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-delete
  class Delete < Activity
    TYPE = 'Delete'.freeze
  end
end
