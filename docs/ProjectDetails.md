# Phrase::ProjectDetails

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**name** | **String** |  | [optional] 
**slug** | **String** |  | [optional] 
**main_format** | **String** |  | [optional] 
**project_image_url** | **String** |  | [optional] 
**media** | **String** |  | [optional] 
**account** | [**Account**](Account.md) |  | [optional] 
**space** | [**Space1**](Space1.md) |  | [optional] 
**point_of_contact** | [**UserPreview**](UserPreview.md) |  | [optional] 
**created_at** | **Time** |  | [optional] 
**updated_at** | **Time** |  | [optional] 
**shares_translation_memory** | **Boolean** |  | [optional] 
**machine_translation_enabled** | **Boolean** |  | [optional] 
**zero_plural_form_enabled** | **Boolean** |  | [optional] 
**enable_all_data_type_translation_keys_for_translators** | **Boolean** |  | [optional] 
**enable_icu_message_format** | **Boolean** |  | [optional] 
**enable_branching** | **Boolean** |  | [optional] 
**protect_master_branch** | **Boolean** |  | [optional] 
**autotranslate_enabled** | **Boolean** |  | [optional] 
**autotranslate_check_new_translation_keys** | **Boolean** |  | [optional] 
**autotranslate_check_new_uploads** | **Boolean** |  | [optional] 
**autotranslate_check_new_locales** | **Boolean** |  | [optional] 
**autotranslate_mark_as_unverified** | **Boolean** |  | [optional] 
**autotranslate_use_machine_translation** | **Boolean** |  | [optional] 
**autotranslate_use_translation_memory** | **Boolean** |  | [optional] 
**autotranslate_overwrite_unverified_translations** | **Boolean** |  | [optional] 
**fallback_for_unverified_translations** | **Boolean** |  | [optional] 
**autocomplete_job_enabled** | **Boolean** |  | [optional] 
**default_encoding** | **String** |  | [optional] 
**cldr_version** | **String** |  | [optional] 
**translation_keys_sort_collation** | **String** |  | [optional] 
**job_locking_enabled** | **Boolean** |  | [optional] 
**placeholder_styles** | **Array&lt;String&gt;** |  | [optional] 
**branch** | [**Branch**](Branch.md) |  | [optional] 
**note** | [**Note**](Note.md) |  | [optional] 
**content_group_id** | **String** | Identifier of the Content group connected to this project. Returns null when no content group is set. For branch projects, the value is inherited from the main project.  | [optional] 

## Code Sample

```ruby
require 'phrase'

instance = Phrase::ProjectDetails.new(id: nil,
                                 name: nil,
                                 slug: nil,
                                 main_format: nil,
                                 project_image_url: nil,
                                 media: nil,
                                 account: nil,
                                 space: nil,
                                 point_of_contact: nil,
                                 created_at: nil,
                                 updated_at: nil,
                                 shares_translation_memory: nil,
                                 machine_translation_enabled: true,
                                 zero_plural_form_enabled: true,
                                 enable_all_data_type_translation_keys_for_translators: false,
                                 enable_icu_message_format: false,
                                 enable_branching: false,
                                 protect_master_branch: false,
                                 autotranslate_enabled: false,
                                 autotranslate_check_new_translation_keys: false,
                                 autotranslate_check_new_uploads: false,
                                 autotranslate_check_new_locales: false,
                                 autotranslate_mark_as_unverified: false,
                                 autotranslate_use_machine_translation: false,
                                 autotranslate_use_translation_memory: true,
                                 autotranslate_overwrite_unverified_translations: false,
                                 fallback_for_unverified_translations: false,
                                 autocomplete_job_enabled: false,
                                 default_encoding: 'UTF-8',
                                 cldr_version: 'legacy',
                                 translation_keys_sort_collation: 'unicode_ci',
                                 job_locking_enabled: false,
                                 placeholder_styles: ["rails_i18n","java_properties"],
                                 branch: nil,
                                 note: nil,
                                 content_group_id: 'b4f1e2a3-1234-5678-abcd-ef0123456789')
```


