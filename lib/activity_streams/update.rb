module ActivityStreams
  # The actor has updated the object.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-update
  class Update < Activity
    TYPE = 'Update'.freeze
  end
end
