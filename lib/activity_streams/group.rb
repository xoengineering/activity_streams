module ActivityStreams
  # A formal or informal collective of actors.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-group
  class Group < Actor
    TYPE = 'Group'.freeze
  end
end
