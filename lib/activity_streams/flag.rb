module ActivityStreams
  # The actor is flagging the object, e.g. reporting it as inappropriate.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-flag
  class Flag < Activity
    TYPE = 'Flag'.freeze
  end
end
