module ActivityStreams
  # A Reject where the rejection is tentative.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-tentativereject
  class TentativeReject < Reject
    TYPE = 'TentativeReject'.freeze
  end
end
