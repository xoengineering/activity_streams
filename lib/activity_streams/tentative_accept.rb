module ActivityStreams
  # An Accept where the acceptance is tentative.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-tentativeaccept
  class TentativeAccept < Accept
    TYPE = 'TentativeAccept'.freeze
  end
end
