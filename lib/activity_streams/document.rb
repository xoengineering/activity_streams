module ActivityStreams
  # A document of any kind.
  #
  # `height` and `width` are ActivityStreams Link properties that Mastodon also
  # puts on attachments. `blurhash` and `focalPoint` are Mastodon extensions.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-document
  class Document < Object
    TYPE = 'Document'.freeze

    def self.property_names
      super + %i[
        blurhash
        focalPoint
        height
        width
      ]
    end

    def self.attributes_from hash, parser:
      super.merge(
        blurhash:    hash[:blurhash],
        focal_point: hash[:focalPoint],
        height:      hash[:height],
        width:       hash[:width]
      )
    end

    attr_reader :blurhash,
                :focal_point,
                :height,
                :width

    def initialize blurhash: nil,
                   focal_point: nil,
                   height: nil,
                   width: nil,
                   **object_attributes
      super(**object_attributes)

      @blurhash    = blurhash
      @focal_point = focal_point
      @height      = height
      @width       = width
    end

    private

    def properties
      super.merge(
        blurhash:   blurhash,
        focalPoint: focal_point,
        height:     height,
        width:      width
      )
    end
  end
end
