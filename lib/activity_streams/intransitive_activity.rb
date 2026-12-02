module ActivityStreams
  # An Activity that does not have an object, such as arriving or traveling.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-intransitiveactivity
  class IntransitiveActivity < Activity
    TYPE = 'IntransitiveActivity'.freeze
  end
end
