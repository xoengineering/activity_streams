require 'json'

module ActivityStreams
  # The ActivityStreams 2.0 Link type: a qualified reference to a resource.
  #
  # Link is not an Object, but it serializes and parses the same way.
  #
  # @see https://www.w3.org/TR/activitystreams-vocabulary/#dfn-link
  class Link
    TYPE = 'Link'.freeze

    # Build a link from a JSON-shaped hash with symbol keys.
    # Most callers want ActivityStreams.parse instead.
    def self.from_h hash, parser: Parser.new
      new(**attributes_from(hash, parser:))
    end

    # JSON property names this class understands. Anything else goes in additional_properties.
    def self.property_names
      %i[
        @context
        height
        href
        hreflang
        id
        mediaType
        name
        nameMap
        preview
        rel
        type
        width
      ]
    end

    # Keyword arguments for `new`, read from a JSON-shaped hash.
    # Subclasses add their own with `super.merge(...)`.
    def self.attributes_from hash, parser:
      {
        additional_properties: hash.except(*property_names),
        height:                hash[:height],
        href:                  hash[:href],
        hreflang:              hash[:hreflang],
        id:                    hash[:id],
        json_ld_context:       hash[:@context],
        media_type:            hash[:mediaType],
        name:                  hash[:name],
        name_map:              hash[:nameMap],
        preview:               parser.parse_value(hash[:preview]),
        rel:                   hash[:rel],
        type:                  hash[:type] || self::TYPE,
        width:                 hash[:width]
      }
    end

    attr_reader :additional_properties,
                :height,
                :href,
                :hreflang,
                :id,
                :json_ld_context,
                :media_type,
                :name,
                :name_map,
                :preview,
                :rel,
                :type,
                :width

    def initialize additional_properties: {},
                   height: nil,
                   href: nil,
                   hreflang: nil,
                   id: nil,
                   json_ld_context: nil,
                   media_type: nil,
                   name: nil,
                   name_map: nil,
                   preview: nil,
                   rel: nil,
                   type: self.class::TYPE,
                   width: nil
      @additional_properties = additional_properties
      @height                = height
      @href                  = href
      @hreflang              = hreflang
      @id                    = id
      @json_ld_context       = json_ld_context
      @media_type            = media_type
      @name                  = name
      @name_map              = name_map
      @preview               = preview
      @rel                   = rel
      @type                  = type
      @width                 = width
    end

    # Additional properties keep their nils (they're written back as given).
    def to_h
      serialized_additional_properties = additional_properties.transform_values { serializer.serialize it }

      leading_properties
        .merge(properties.sort.to_h)
        .transform_values { serializer.serialize it }
        .compact
        .merge(serialized_additional_properties)
    end

    def to_json(*)
      to_h.to_json(*)
    end

    def == other
      other.class == self.class && other.to_h == to_h
    end
    alias eql? ==

    def hash = to_h.hash

    private

    def leading_properties
      {
        '@context': json_ld_context,
        id:         id,
        type:       type
      }
    end

    # JSON property names and values, excluding @context, id, and type.
    # Subclasses add their own with `super.merge(...)`.
    def properties
      {
        height:    height,
        href:      href,
        hreflang:  hreflang,
        mediaType: media_type,
        name:      name,
        nameMap:   name_map,
        preview:   preview,
        rel:       rel,
        width:     width
      }
    end

    def serializer = Serializer.new
  end
end
