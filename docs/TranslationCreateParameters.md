# Phrase::TranslationCreateParameters

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**branch** | **String** | specify the branch to use | [optional] 
**locale_id** | **String** | Locale. Can be the name or id of the locale. Preferred is id | [optional] 
**key_id** | **String** | Key | [optional] 
**content** | **String** | Translation content. Send an empty string or &#x60;null&#x60; to create the translation with empty content. The Phrase CLI drops &#x60;null&#x60; values before sending, so use an empty string there. | [optional] 
**plural_suffix** | **String** | Plural suffix. Can be one of: zero, one, two, few, many, other. Must be specified if the key associated to the translation is pluralized. | [optional] 
**unverified** | **Boolean** | Indicates whether translation is unverified. Part of the [Advanced Workflows](https://support.phrase.com/hc/en-us/articles/5784094755484) feature. | [optional] 
**excluded** | **Boolean** | Indicates whether translation is excluded. | [optional] 
**autotranslate** | **Boolean** | Indicates whether the translation should be auto-translated. Responses with status 422 if provided for translation within a non-default locale or the project does not have the Autopilot feature enabled. | [optional] 
**minor_change** | **Boolean** | When &#x60;true&#x60;, the translation is marked as a minor edit and does not trigger downstream re-verification on the linked locales&#39; translations.  | [optional] 
**reviewed** | **Boolean** | When &#x60;true&#x60; and the project&#39;s review workflow is enabled, the translation is created in the &#x60;reviewed&#x60; state.  | [optional] 

## Code Sample

```ruby
require 'phrase'

instance = Phrase::TranslationCreateParameters.new(branch: 'my-feature-branch',
                                 locale_id: 'abcd1234cdef1234abcd1234cdef1234',
                                 key_id: 'abcd1234cdef1234abcd1234cdef1234',
                                 content: 'My translation',
                                 plural_suffix: nil,
                                 unverified: nil,
                                 excluded: nil,
                                 autotranslate: nil,
                                 minor_change: false,
                                 reviewed: false)
```


