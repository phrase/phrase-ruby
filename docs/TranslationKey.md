# Phrase::TranslationKey

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**name** | **String** |  | [optional] 
**description** | **String** |  | [optional] 
**name_hash** | **String** |  | [optional] 
**plural** | **Boolean** |  | [optional] 
**use_ordinal_rules** | **Boolean** |  | [optional] 
**max_characters_allowed** | **Integer** | Max. number of characters translations for this key can have. | [optional] 
**tags** | **Array&lt;String&gt;** |  | [optional] 
**data_type** | **String** |  | [optional] 
**created_at** | **Time** |  | [optional] 
**updated_at** | **Time** |  | [optional] 
**linked_key** | [**TranslationKeyLinkedKey**](TranslationKeyLinkedKey.md) |  | [optional] 

## Code Sample

```ruby
require 'phrase'

instance = Phrase::TranslationKey.new(id: nil,
                                 name: nil,
                                 description: nil,
                                 name_hash: nil,
                                 plural: nil,
                                 use_ordinal_rules: nil,
                                 max_characters_allowed: nil,
                                 tags: nil,
                                 data_type: nil,
                                 created_at: nil,
                                 updated_at: nil,
                                 linked_key: nil)
```


