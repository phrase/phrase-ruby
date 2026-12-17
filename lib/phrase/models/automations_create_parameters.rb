require 'date'

module Phrase
  class AutomationsCreateParameters
    # name of the automation
    attr_accessor :name

    attr_accessor :trigger

    # List of project IDs to associate with the automation. Providing more than one project ID requires the `advanced_job_automation` plan feature; accounts without this feature receive a 422 response with error field `project_ids`. 
    attr_accessor :project_ids

    # id of job template that the automation uses to create jobs from
    attr_accessor :job_template_id

    # Translation states used when selecting keys for a job.  States are derived from associated translations, not the keys themselves.  When review workflow is enabled, `ready_for_review` is internally treated as `translated`. 
    attr_accessor :status_filters

    # used to filter which keys are added to jobs
    attr_accessor :tags

    # along with time_zone, specifies when the scheduled automation is supposed to run
    attr_accessor :cron_schedule

    # Only for `schedule` automations. A scheduled run that would add fewer keys than this to a job is skipped; its event has `skip_reason: below_minimum_key_count`. Between 1 and 500000. Defaults to 1. 
    attr_accessor :minimum_key_count

    # along with cron_schedule, specifies when the scheduled automation is supposed to run
    attr_accessor :time_zone

    # User ID of the job owner that newly created jobs are assigned to. 
    attr_accessor :job_owner_id

    # When `true`, the automation only acts on locales that changed since its last run. Defaults to `false`. 
    attr_accessor :include_only_updated_locales

    # When true, the automation also runs against branches of the configured projects. The designated job owner must have permission to create jobs in branches for every configured project; otherwise the request is rejected with 403. 
    attr_accessor :include_branches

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
        :'name' => :'name',
        :'trigger' => :'trigger',
        :'project_ids' => :'project_ids',
        :'job_template_id' => :'job_template_id',
        :'status_filters' => :'status_filters',
        :'tags' => :'tags',
        :'cron_schedule' => :'cron_schedule',
        :'minimum_key_count' => :'minimum_key_count',
        :'time_zone' => :'time_zone',
        :'job_owner_id' => :'job_owner_id',
        :'include_only_updated_locales' => :'include_only_updated_locales',
        :'include_branches' => :'include_branches'
      }
    end

    # Attribute type mapping.
    def self.openapi_types
      {
        :'name' => :'String',
        :'trigger' => :'String',
        :'project_ids' => :'Array<String>',
        :'job_template_id' => :'String',
        :'status_filters' => :'Array<String>',
        :'tags' => :'Array<String>',
        :'cron_schedule' => :'String',
        :'minimum_key_count' => :'Integer',
        :'time_zone' => :'String',
        :'job_owner_id' => :'String',
        :'include_only_updated_locales' => :'Boolean',
        :'include_branches' => :'Boolean'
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
        fail ArgumentError, "The input argument (attributes) must be a hash in `Phrase::AutomationsCreateParameters` initialize method"
      end

      # check to see if the attribute exists and convert string to symbol for hash key
      attributes = attributes.each_with_object({}) { |(k, v), h|
        if (!self.class.attribute_map.key?(k.to_sym))
          fail ArgumentError, "`#{k}` is not a valid attribute in `Phrase::AutomationsCreateParameters`. Please check the name to make sure it's valid. List of attributes: " + self.class.attribute_map.keys.inspect
        end
        h[k.to_sym] = v
      }

      if attributes.key?(:'name')
        self.name = attributes[:'name']
      end

      if attributes.key?(:'trigger')
        self.trigger = attributes[:'trigger']
      end

      if attributes.key?(:'project_ids')
        if (value = attributes[:'project_ids']).is_a?(Array)
          self.project_ids = value
        end
      end

      if attributes.key?(:'job_template_id')
        self.job_template_id = attributes[:'job_template_id']
      end

      if attributes.key?(:'status_filters')
        if (value = attributes[:'status_filters']).is_a?(Array)
          self.status_filters = value
        end
      end

      if attributes.key?(:'tags')
        if (value = attributes[:'tags']).is_a?(Array)
          self.tags = value
        end
      end

      if attributes.key?(:'cron_schedule')
        self.cron_schedule = attributes[:'cron_schedule']
      end

      if attributes.key?(:'minimum_key_count')
        self.minimum_key_count = attributes[:'minimum_key_count']
      end

      if attributes.key?(:'time_zone')
        self.time_zone = attributes[:'time_zone']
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
    end

    # Show invalid properties with the reasons. Usually used together with valid?
    # @return Array for valid properties with the reasons
    def list_invalid_properties
      invalid_properties = Array.new
      if @name.nil?
        invalid_properties.push('invalid value for "name", name cannot be nil.')
      end

      if @trigger.nil?
        invalid_properties.push('invalid value for "trigger", trigger cannot be nil.')
      end

      if @project_ids.nil?
        invalid_properties.push('invalid value for "project_ids", project_ids cannot be nil.')
      end

      if @status_filters.nil?
        invalid_properties.push('invalid value for "status_filters", status_filters cannot be nil.')
      end

      if !@minimum_key_count.nil? && @minimum_key_count > 500000
        invalid_properties.push('invalid value for "minimum_key_count", must be smaller than or equal to 500000.')
      end

      if !@minimum_key_count.nil? && @minimum_key_count < 1
        invalid_properties.push('invalid value for "minimum_key_count", must be greater than or equal to 1.')
      end

      invalid_properties
    end

    # Check to see if the all the properties in the model are valid
    # @return true if the model is valid
    def valid?
      return false if @name.nil?
      return false if @trigger.nil?
      trigger_validator = EnumAttributeValidator.new('String', ["schedule", "upload", "upload_batch"])
      return false unless trigger_validator.valid?(@trigger)
      return false if @project_ids.nil?
      return false if @status_filters.nil?
      return false if !@minimum_key_count.nil? && @minimum_key_count > 500000
      return false if !@minimum_key_count.nil? && @minimum_key_count < 1
      true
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

    # Custom attribute writer method with validation
    # @param [Object] minimum_key_count Value to be assigned
    def minimum_key_count=(minimum_key_count)
      if !minimum_key_count.nil? && minimum_key_count > 500000
        fail ArgumentError, 'invalid value for "minimum_key_count", must be smaller than or equal to 500000.'
      end

      if !minimum_key_count.nil? && minimum_key_count < 1
        fail ArgumentError, 'invalid value for "minimum_key_count", must be greater than or equal to 1.'
      end

      @minimum_key_count = minimum_key_count
    end

    # Checks equality by comparing each attribute.
    # @param [Object] Object to be compared
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          name == o.name &&
          trigger == o.trigger &&
          project_ids == o.project_ids &&
          job_template_id == o.job_template_id &&
          status_filters == o.status_filters &&
          tags == o.tags &&
          cron_schedule == o.cron_schedule &&
          minimum_key_count == o.minimum_key_count &&
          time_zone == o.time_zone &&
          job_owner_id == o.job_owner_id &&
          include_only_updated_locales == o.include_only_updated_locales &&
          include_branches == o.include_branches
    end

    # @see the `==` method
    # @param [Object] Object to be compared
    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    # @return [Integer] Hash code
    def hash
      [name, trigger, project_ids, job_template_id, status_filters, tags, cron_schedule, minimum_key_count, time_zone, job_owner_id, include_only_updated_locales, include_branches].hash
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
