# Phrase::FigmaAttachmentKeysCreateParameters

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | ID of the key to attach the Figma attachment to. | 
**branch** | **String** | specify the branch to use | [optional] 

## Code Sample

```ruby
require 'phrase'

instance = Phrase::FigmaAttachmentKeysCreateParameters.new(id: 'abcd1234abcd1234abcd1234abcd1234',
                                 branch: 'my-feature-branch')
```


