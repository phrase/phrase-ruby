require 'date'

module Phrase
  class TranslationOrder
    attr_accessor :id

    attr_accessor :name

    attr_accessor :lsp

    attr_accessor :amount_in_cents

    attr_accessor :currency

    attr_accessor :message

    attr_accessor :state

    attr_accessor :translation_type

    attr_accessor :progress_percent

    attr_accessor :source_locale

    attr_accessor :target_locales

    # Name of the tag whose keys are included in the order.
    attr_accessor :tag_name

    attr_accessor :styleguide

    attr_accessor :unverify_translations_upon_delivery

    attr_accessor :quality

    attr_accessor :priority

    attr_accessor :created_at

    attr_accessor :updated_at

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'id' => :'id',
        :'name' => :'name',
        :'lsp' => :'lsp',
        :'amount_in_cents' => :'amount_in_cents',
        :'currency' => :'currency',
        :'message' => :'message',
        :'state' => :'state',
        :'translation_type' => :'translation_type',
        :'progress_percent' => :'progress_percent',
        :'source_locale' => :'source_locale',
        :'target_locales' => :'target_locales',
        :'tag_name' => :'tag_name',
        :'styleguide' => :'styleguide',
        :'unverify_translations_upon_delivery' => :'unverify_translations_upon_delivery',
        :'quality' => :'quality',
        :'priority' => :'priority',
        :'created_at' => :'created_at',
        :'updated_at' => :'updated_at'
      }
    end

    # Attribute type mapping.
    def self.openapi_types
      {
        :'id' => :'String',
        :'name' => :'String',
        :'lsp' => :'String',
        :'amount_in_cents' => :'Integer',
        :'currency' => :'String',
        :'message' => :'String',
        :'state' => :'String',
        :'translation_type' => :'String',
        :'progress_percent' => :'Integer',
        :'source_locale' => :'LocalePreview',
        :'target_locales' => :'Array<LocalePreview>',
        :'tag_name' => :'String',
        :'styleguide' => :'StyleguidePreview',
        :'unverify_translations_upon_delivery' => :'Boolean',
        :'quality' => :'Boolean',
        :'priority' => :'Boolean',
        :'created_at' => :'DateTime',
        :'updated_at' => :'DateTime'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
      ])
    end

    # Initializes the object
    # @param [Hash] attributes Model attributes in the form of hash
    def initialize(attributes = {})
      if (!attributes.is_a?(Hash))
        fail ArgumentError, "The input argument (attributes) must be a hash in `Phrase::TranslationOrder` initialize method"
      end

      # check to see if the attribute exists and convert string to symbol for hash key
      attributes = attributes.each_with_object({}) { |(k, v), h|
        if (!self.class.attribute_map.key?(k.to_sym))
          fail ArgumentError, "`#{k}` is not a valid attribute in `Phrase::TranslationOrder`. Please check the name to make sure it's valid. List of attributes: " + self.class.attribute_map.keys.inspect
        end
        h[k.to_sym] = v
      }

      if attributes.key?(:'id')
        self.id = attributes[:'id']
      end

      if attributes.key?(:'name')
        self.name = attributes[:'name']
      end

      if attributes.key?(:'lsp')
        self.lsp = attributes[:'lsp']
      end

      if attributes.key?(:'amount_in_cents')
        self.amount_in_cents = attributes[:'amount_in_cents']
      end

      if attributes.key?(:'currency')
        self.currency = attributes[:'currency']
      end

      if attributes.key?(:'message')
        self.message = attributes[:'message']
      end

      if attributes.key?(:'state')
        self.state = attributes[:'state']
      end

      if attributes.key?(:'translation_type')
        self.translation_type = attributes[:'translation_type']
      end

      if attributes.key?(:'progress_percent')
        self.progress_percent = attributes[:'progress_percent']
      end

      if attributes.key?(:'source_locale')
        self.source_locale = attributes[:'source_locale']
      end

      if attributes.key?(:'target_locales')
        if (value = attributes[:'target_locales']).is_a?(Array)
          self.target_locales = value
        end
      end

      if attributes.key?(:'tag_name')
        self.tag_name = attributes[:'tag_name']
      end

      if attributes.key?(:'styleguide')
        self.styleguide = attributes[:'styleguide']
      end

      if attributes.key?(:'unverify_translations_upon_delivery')
        self.unverify_translations_upon_delivery = attributes[:'unverify_translations_upon_delivery']
      end

      if attributes.key?(:'quality')
        self.quality = attributes[:'quality']
      end

      if attributes.key?(:'priority')
        self.priority = attributes[:'priority']
      end

      if attributes.key?(:'created_at')
        self.created_at = attributes[:'created_at']
      end

      if attributes.key?(:'updated_at')
        self.updated_at = attributes[:'updated_at']
      end
    end

    # Show invalid properties with the reasons. Usually used together with valid?
    # @return Array for valid properties with the reasons
    def list_invalid_properties
      invalid_properties = Array.new
      if @id.nil?
        invalid_properties.push('invalid value for "id", id cannot be nil.')
      end

      invalid_properties
    end

    # Check to see if the all the properties in the model are valid
    # @return true if the model is valid
    def valid?
      return false if @id.nil?
      true
    end

    # Checks equality by comparing each attribute.
    # @param [Object] Object to be compared
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          id == o.id &&
          name == o.name &&
          lsp == o.lsp &&
          amount_in_cents == o.amount_in_cents &&
          currency == o.currency &&
          message == o.message &&
          state == o.state &&
          translation_type == o.translation_type &&
          progress_percent == o.progress_percent &&
          source_locale == o.source_locale &&
          target_locales == o.target_locales &&
          tag_name == o.tag_name &&
          styleguide == o.styleguide &&
          unverify_translations_upon_delivery == o.unverify_translations_upon_delivery &&
          quality == o.quality &&
          priority == o.priority &&
          created_at == o.created_at &&
          updated_at == o.updated_at
    end

    # @see the `==` method
    # @param [Object] Object to be compared
    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    # @return [Integer] Hash code
    def hash
      [id, name, lsp, amount_in_cents, currency, message, state, translation_type, progress_percent, source_locale, target_locales, tag_name, styleguide, unverify_translations_upon_delivery, quality, priority, created_at, updated_at].hash
    end

    # Builds the object from hash
    # @param [Hash] attributes Model attributes in the form of hash
    # @return [Object] Returns the model itself
    def self.build_from_hash(attributes)
      new.build_from_hash(attributes)
    end

    # Builds the object from hash
    # @param [Hash] attributes Model attributes in the form of hash
    # @return [Object] Returns the model itself
    def build_from_hash(attributes)
      return nil unless attributes.is_a?(Hash)
      self.class.openapi_types.each_pair do |key, type|
        if type =~ /\AArray<(.*)>/i
          # check to ensure the input is an array given that the attribute
          # is documented as an array but the input is not
          if attributes[self.class.attribute_map[key]].is_a?(Array)
            self.send("#{key}=", attributes[self.class.attribute_map[key]].map { |v| _deserialize($1, v) })
          end
        elsif !attributes[self.class.attribute_map[key]].nil?
          self.send("#{key}=", _deserialize(type, attributes[self.class.attribute_map[key]]))
        end # or else data not found in attributes(hash), not an issue as the data can be optional
      end

      self
    end

    # Deserializes the data based on type
    # @param string type Data type
    # @param string value Value to be deserialized
    # @return [Object] Deserialized data
    def _deserialize(type, value)
      case type.to_sym
      when :DateTime
        DateTime.parse(value)
      when :Date
        Date.parse(value)
      when :Time
        Time.parse(value)
      when :String
        value.to_s
      when :Integer
        value.to_i
      when :Float
        value.to_f
      when :Boolean
        if value.to_s =~ /\A(true|t|yes|y|1)\z/i
          true
        else
          false
        end
      when :Object
        # generic object (usually a Hash), return directly
        value
      when /\AArray<(?<inner_type>.+)>\z/
        inner_type = Regexp.last_match[:inner_type]
        value.map { |v| _deserialize(inner_type, v) }
      when /\AHash<(?<k_type>.+?), (?<v_type>.+)>\z/
        k_type = Regexp.last_match[:k_type]
        v_type = Regexp.last_match[:v_type]
        {}.tap do |hash|
          value.each do |k, v|
            hash[_deserialize(k_type, k)] = _deserialize(v_type, v)
          end
        end
      else # model
        Phrase.const_get(type).build_from_hash(value)
      end
    end

    # Returns the string representation of the object
    # @return [String] String presentation of the object
    def to_s
      to_hash.to_s
    end

    # to_body is an alias to to_hash (backward compatibility)
    # @return [Hash] Returns the object in the form of hash
    def to_body
      to_hash
    end

    # Returns the object in the form of hash
    # @return [Hash] Returns the object in the form of hash
    def to_hash
      hash = {}
      self.class.attribute_map.each_pair do |attr, param|
        value = self.send(attr)
        if value.nil?
          is_nullable = self.class.openapi_nullable.include?(attr)
          next if !is_nullable || (is_nullable && !instance_variable_defined?(:"@#{attr}"))
        end

        hash[param] = _to_hash(value)
      end
      hash
    end

    # Outputs non-array value in the form of hash
    # For object, use to_hash. Otherwise, just return the value
    # @param [Object] value Any valid value
    # @return [Hash] Returns the value in the form of hash
    def _to_hash(value)
      if value.is_a?(Array)
        value.compact.map { |v| _to_hash(v) }
      elsif value.is_a?(Hash)
        {}.tap do |hash|
          value.each { |k, v| hash[k] = _to_hash(v) }
        end
      elsif value.respond_to? :to_hash
        value.to_hash
      else
        value
      end
    end
  end
end
