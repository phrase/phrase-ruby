require 'date'

module Phrase
  class LocaleDetails
    attr_accessor :id

    attr_accessor :name

    attr_accessor :code

    attr_accessor :default

    attr_accessor :main

    attr_accessor :rtl

    attr_accessor :plural_forms

    attr_accessor :ordinal_plural_forms

    attr_accessor :source_locale

    attr_accessor :fallback_locale

    attr_accessor :language_ai_profile

    # Indicates that new translations for this locale are marked as unverified. Only applies to locales using the basic verification workflow. Part of the [Advanced Workflows](https://support.phrase.com/hc/en-us/articles/5784094755484) feature.
    attr_accessor :unverify_new_translations

    # Indicates that updated translations for this locale are marked as unverified. Only applies to locales using the basic verification workflow. Part of the [Advanced Workflows](https://support.phrase.com/hc/en-us/articles/5784094755484) feature.
    attr_accessor :unverify_updated_translations

    # Indicates that translations for this locale are marked as unverified when the source language has been changed.
    attr_accessor :unverify_on_source_changes

    attr_accessor :created_at

    attr_accessor :updated_at

    attr_accessor :statistics

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'id' => :'id',
        :'name' => :'name',
        :'code' => :'code',
        :'default' => :'default',
        :'main' => :'main',
        :'rtl' => :'rtl',
        :'plural_forms' => :'plural_forms',
        :'ordinal_plural_forms' => :'ordinal_plural_forms',
        :'source_locale' => :'source_locale',
        :'fallback_locale' => :'fallback_locale',
        :'language_ai_profile' => :'language_ai_profile',
        :'unverify_new_translations' => :'unverify_new_translations',
        :'unverify_updated_translations' => :'unverify_updated_translations',
        :'unverify_on_source_changes' => :'unverify_on_source_changes',
        :'created_at' => :'created_at',
        :'updated_at' => :'updated_at',
        :'statistics' => :'statistics'
      }
    end

    # Attribute type mapping.
    def self.openapi_types
      {
        :'id' => :'String',
        :'name' => :'String',
        :'code' => :'String',
        :'default' => :'Boolean',
        :'main' => :'Boolean',
        :'rtl' => :'Boolean',
        :'plural_forms' => :'Array<String>',
        :'ordinal_plural_forms' => :'Array<String>',
        :'source_locale' => :'LocalePreview',
        :'fallback_locale' => :'LocalePreview',
        :'language_ai_profile' => :'String',
        :'unverify_new_translations' => :'Boolean',
        :'unverify_updated_translations' => :'Boolean',
        :'unverify_on_source_changes' => :'Boolean',
        :'created_at' => :'DateTime',
        :'updated_at' => :'DateTime',
        :'statistics' => :'LocaleStatistics'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
      ])
    end

    # List of class defined in allOf (OpenAPI v3)
    def self.openapi_all_of
      [
      :'Locale'
      ]
    end

    # Initializes the object
    # @param [Hash] attributes Model attributes in the form of hash
    def initialize(attributes = {})
      if (!attributes.is_a?(Hash))
        fail ArgumentError, "The input argument (attributes) must be a hash in `Phrase::LocaleDetails` initialize method"
      end

      # check to see if the attribute exists and convert string to symbol for hash key
      attributes = attributes.each_with_object({}) { |(k, v), h|
        if (!self.class.attribute_map.key?(k.to_sym))
          fail ArgumentError, "`#{k}` is not a valid attribute in `Phrase::LocaleDetails`. Please check the name to make sure it's valid. List of attributes: " + self.class.attribute_map.keys.inspect
        end
        h[k.to_sym] = v
      }

      if attributes.key?(:'id')
        self.id = attributes[:'id']
      end

      if attributes.key?(:'name')
        self.name = attributes[:'name']
      end

      if attributes.key?(:'code')
        self.code = attributes[:'code']
      end

      if attributes.key?(:'default')
        self.default = attributes[:'default']
      end

      if attributes.key?(:'main')
        self.main = attributes[:'main']
      end

      if attributes.key?(:'rtl')
        self.rtl = attributes[:'rtl']
      end

      if attributes.key?(:'plural_forms')
        if (value = attributes[:'plural_forms']).is_a?(Array)
          self.plural_forms = value
        end
      end

      if attributes.key?(:'ordinal_plural_forms')
        if (value = attributes[:'ordinal_plural_forms']).is_a?(Array)
          self.ordinal_plural_forms = value
        end
      end

      if attributes.key?(:'source_locale')
        self.source_locale = attributes[:'source_locale']
      end

      if attributes.key?(:'fallback_locale')
        self.fallback_locale = attributes[:'fallback_locale']
      end

      if attributes.key?(:'language_ai_profile')
        self.language_ai_profile = attributes[:'language_ai_profile']
      end

      if attributes.key?(:'unverify_new_translations')
        self.unverify_new_translations = attributes[:'unverify_new_translations']
      end

      if attributes.key?(:'unverify_updated_translations')
        self.unverify_updated_translations = attributes[:'unverify_updated_translations']
      end

      if attributes.key?(:'unverify_on_source_changes')
        self.unverify_on_source_changes = attributes[:'unverify_on_source_changes']
      end

      if attributes.key?(:'created_at')
        self.created_at = attributes[:'created_at']
      end

      if attributes.key?(:'updated_at')
        self.updated_at = attributes[:'updated_at']
      end

      if attributes.key?(:'statistics')
        self.statistics = attributes[:'statistics']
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
          code == o.code &&
          default == o.default &&
          main == o.main &&
          rtl == o.rtl &&
          plural_forms == o.plural_forms &&
          ordinal_plural_forms == o.ordinal_plural_forms &&
          source_locale == o.source_locale &&
          fallback_locale == o.fallback_locale &&
          language_ai_profile == o.language_ai_profile &&
          unverify_new_translations == o.unverify_new_translations &&
          unverify_updated_translations == o.unverify_updated_translations &&
          unverify_on_source_changes == o.unverify_on_source_changes &&
          created_at == o.created_at &&
          updated_at == o.updated_at &&
          statistics == o.statistics
    end

    # @see the `==` method
    # @param [Object] Object to be compared
    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    # @return [Integer] Hash code
    def hash
      [id, name, code, default, main, rtl, plural_forms, ordinal_plural_forms, source_locale, fallback_locale, language_ai_profile, unverify_new_translations, unverify_updated_translations, unverify_on_source_changes, created_at, updated_at, statistics].hash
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
