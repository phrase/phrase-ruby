require 'date'

module Phrase
  class Automation
    attr_accessor :id

    attr_accessor :name

    attr_accessor :status

    attr_accessor :trigger

    # translation key statuses used to filter keys that are added to jobs
    attr_accessor :status_filters

    attr_accessor :project_id

    # All project IDs the automation applies to. Returned alongside the singular `project_id` for backwards compatibility.
    attr_accessor :project_ids

    attr_accessor :job_template_id

    # User ID of the job owner that newly created jobs are assigned to.
    attr_accessor :job_owner_id

    # When `true`, the automation only acts on locales that changed since its last run.
    attr_accessor :include_only_updated_locales

    # When true, the automation targets branches of the configured projects in addition to the main project. Requires the designated job owner to have permission to create jobs in branches for every configured project. 
    attr_accessor :include_branches

    attr_accessor :tags

    attr_accessor :cron_schedule

    attr_accessor :time_zone

    # Minimum number of keys a scheduled run needs to create a job. Only set for `schedule` automations.
    attr_accessor :minimum_key_count

    attr_accessor :created_at

    attr_accessor :updated_at

    class EnumAttributeValidator
      attr_reader :datatype
      attr_reader :allowable_values

      def initialize(datatype, allowable_values)
        @allowable_values = allowable_values.map do |value|
          case datatype.to_s
          when /Integer/i
            value.to_i
          when /Float/i
            value.to_f
          else
            value
          end
        end
      end

      def valid?(value)
        !value || allowable_values.include?(value)
      end
    end

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'id' => :'id',
        :'name' => :'name',
        :'status' => :'status',
        :'trigger' => :'trigger',
        :'status_filters' => :'status_filters',
        :'project_id' => :'project_id',
        :'project_ids' => :'project_ids',
        :'job_template_id' => :'job_template_id',
        :'job_owner_id' => :'job_owner_id',
        :'include_only_updated_locales' => :'include_only_updated_locales',
        :'include_branches' => :'include_branches',
        :'tags' => :'tags',
        :'cron_schedule' => :'cron_schedule',
        :'time_zone' => :'time_zone',
        :'minimum_key_count' => :'minimum_key_count',
        :'created_at' => :'created_at',
        :'updated_at' => :'updated_at'
      }
    end

    # Attribute type mapping.
    def self.openapi_types
      {
        :'id' => :'String',
        :'name' => :'String',
        :'status' => :'String',
        :'trigger' => :'String',
        :'status_filters' => :'Array<String>',
        :'project_id' => :'String',
        :'project_ids' => :'Array<String>',
        :'job_template_id' => :'String',
        :'job_owner_id' => :'String',
        :'include_only_updated_locales' => :'Boolean',
        :'include_branches' => :'Boolean',
        :'tags' => :'Array<String>',
        :'cron_schedule' => :'String',
        :'time_zone' => :'String',
        :'minimum_key_count' => :'Integer',
        :'created_at' => :'DateTime',
        :'updated_at' => :'DateTime'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
        :'job_owner_id',
        :'minimum_key_count',
      ])
    end

    # Initializes the object
    # @param [Hash] attributes Model attributes in the form of hash
    def initialize(attributes = {})
      if (!attributes.is_a?(Hash))
        fail ArgumentError, "The input argument (attributes) must be a hash in `Phrase::Automation` initialize method"
      end

      # check to see if the attribute exists and convert string to symbol for hash key
      attributes = attributes.each_with_object({}) { |(k, v), h|
        if (!self.class.attribute_map.key?(k.to_sym))
          fail ArgumentError, "`#{k}` is not a valid attribute in `Phrase::Automation`. Please check the name to make sure it's valid. List of attributes: " + self.class.attribute_map.keys.inspect
        end
        h[k.to_sym] = v
      }

      if attributes.key?(:'id')
        self.id = attributes[:'id']
      end

      if attributes.key?(:'name')
        self.name = attributes[:'name']
      end

      if attributes.key?(:'status')
        self.status = attributes[:'status']
      end

      if attributes.key?(:'trigger')
        self.trigger = attributes[:'trigger']
      end

      if attributes.key?(:'status_filters')
        if (value = attributes[:'status_filters']).is_a?(Array)
          self.status_filters = value
        end
      end

      if attributes.key?(:'project_id')
        self.project_id = attributes[:'project_id']
      end

      if attributes.key?(:'project_ids')
        if (value = attributes[:'project_ids']).is_a?(Array)
          self.project_ids = value
        end
      end

      if attributes.key?(:'job_template_id')
        self.job_template_id = attributes[:'job_template_id']
      end

      if attributes.key?(:'job_owner_id')
        self.job_owner_id = attributes[:'job_owner_id']
      end

      if attributes.key?(:'include_only_updated_locales')
        self.include_only_updated_locales = attributes[:'include_only_updated_locales']
      end

      if attributes.key?(:'include_branches')
        self.include_branches = attributes[:'include_branches']
      end

      if attributes.key?(:'tags')
        if (value = attributes[:'tags']).is_a?(Array)
          self.tags = value
        end
      end

      if attributes.key?(:'cron_schedule')
        self.cron_schedule = attributes[:'cron_schedule']
      end

      if attributes.key?(:'time_zone')
        self.time_zone = attributes[:'time_zone']
      end

      if attributes.key?(:'minimum_key_count')
        self.minimum_key_count = attributes[:'minimum_key_count']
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
      status_validator = EnumAttributeValidator.new('String', ["inactive", "active", "error"])
      return false unless status_validator.valid?(@status)
      trigger_validator = EnumAttributeValidator.new('String', ["schedule", "upload", "upload_batch"])
      return false unless trigger_validator.valid?(@trigger)
      true
    end

    # Custom attribute writer method checking allowed values (enum).
    # @param [Object] status Object to be assigned
    def status=(status)
      validator = EnumAttributeValidator.new('String', ["inactive", "active", "error"])
      unless validator.valid?(status)
        fail ArgumentError, "invalid value for \"status\", must be one of #{validator.allowable_values}."
      end
      @status = status
    end

    # Custom attribute writer method checking allowed values (enum).
    # @param [Object] trigger Object to be assigned
    def trigger=(trigger)
      validator = EnumAttributeValidator.new('String', ["schedule", "upload", "upload_batch"])
      unless validator.valid?(trigger)
        fail ArgumentError, "invalid value for \"trigger\", must be one of #{validator.allowable_values}."
      end
      @trigger = trigger
    end

    # Checks equality by comparing each attribute.
    # @param [Object] Object to be compared
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          id == o.id &&
          name == o.name &&
          status == o.status &&
          trigger == o.trigger &&
          status_filters == o.status_filters &&
          project_id == o.project_id &&
          project_ids == o.project_ids &&
          job_template_id == o.job_template_id &&
          job_owner_id == o.job_owner_id &&
          include_only_updated_locales == o.include_only_updated_locales &&
          include_branches == o.include_branches &&
          tags == o.tags &&
          cron_schedule == o.cron_schedule &&
          time_zone == o.time_zone &&
          minimum_key_count == o.minimum_key_count &&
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
      [id, name, status, trigger, status_filters, project_id, project_ids, job_template_id, job_owner_id, include_only_updated_locales, include_branches, tags, cron_schedule, time_zone, minimum_key_count, created_at, updated_at].hash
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
