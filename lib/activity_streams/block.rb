module ActivityStreams
  # The actor is blocking the object, a stronger form of Ignore.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-block
  class Block < Ignore
    TYPE = 'Block'.freeze
  end
end
