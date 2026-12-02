module ActivityStreams
  # An action that has happened, is happening, or will happen.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-activity
  class Activity < Object
    TYPE = 'Activity'.freeze

    def self.property_names
      super + %i[
        actor
        instrument
        object
        origin
        result
        target
      ]
    end

    def self.attributes_from hash, parser:
      super.merge(
        actor:      parser.parse_value(hash[:actor]),
        instrument: parser.parse_value(hash[:instrument]),
        object:     parser.parse_value(hash[:object]),
        origin:     parser.parse_value(hash[:origin]),
        result:     parser.parse_value(hash[:result]),
        target:     parser.parse_value(hash[:target])
      )
    end

    attr_reader :actor,
                :instrument,
                :object,
                :origin,
                :result,
                :target

    def initialize actor: nil,
                   instrument: nil,
                   object: nil,
                   origin: nil,
                   result: nil,
                   target: nil,
                   **object_attributes
      super(**object_attributes)

      @actor      = actor
      @instrument = instrument
      @object     = object
      @origin     = origin
      @result     = result
      @target     = target
    end

    private

    def properties
      super.merge(
        actor:      actor,
        instrument: instrument,
        object:     object,
        origin:     origin,
        result:     result,
        target:     target
      )
    end
  end
end
