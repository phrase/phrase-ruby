# Phrase::RepoSyncCreateParameters

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**project_id** | **String** | ID of the project to connect the Repo Sync to. | 
**name** | **String** | Optional custom display name for this repo sync. Defaults to null; when null the project name is used as the display name.  | [optional] 
**git_provider** | **String** | The Git provider to use. | [optional] [default to &#39;github&#39;]
**connection_type** | **String** | The authentication method used to connect to the Git provider. Defaults to &#x60;token&#x60; if not specified.  Valid values: - &#x60;token&#x60; — Personal access token stored on the Repo Sync. Supported by all providers. - &#x60;github_app&#x60; — Authenticate via the Phrase GitHub App installation on your account. GitHub only. The account must already have the GitHub App installed; if not, the response will include a &#x60;github_app_installation_url&#x60;. - &#x60;self_hosted&#x60; — Token-based auth for self-hosted Git instances. Requires &#x60;custom_api_endpoint&#x60;. | 
**repo_name** | **String** | Full repository name including the owner, e.g. &#x60;my-org/my-repo&#x60;. | 
**base_branch** | **String** | The default branch to use for imports and exports. | [optional] 
**pr_branch** | **String** | Branch that translations are exported to before opening a pull request. If omitted, exports go directly to &#x60;base_branch&#x60;. | [optional] 
**auto_import** | **Boolean** | Enable automatic import of translations triggered by pushes to the repository. | [optional] 
**access_token** | **String** | Personal access token for the git provider. Required when &#x60;connection_type&#x60; is &#x60;token&#x60; or &#x60;self_hosted&#x60;; not used for &#x60;github_app&#x60;. Accepted only when the request is authenticated via an &#x60;Authorization: Bearer&#x60; header or HTTP Basic credentials. When the request is authenticated via the &#x60;access_token&#x60; query or body parameter, this field is not accepted and the request returns &#x60;422&#x60;. This parameter is deprecated. Please use &#x60;git_access_token&#x60; instead.  | [optional] 
**git_access_token** | **String** | Git access token for the repository. Always used as the git credential, regardless of how the request is authenticated. When both &#x60;access_token&#x60; and &#x60;git_access_token&#x60; are supplied, &#x60;git_access_token&#x60; takes precedence.  | [optional] 
**custom_api_endpoint** | **String** | Custom API endpoint URL for self-hosted Git instances. Required when &#x60;connection_type&#x60; is &#x60;self_hosted&#x60;. | [optional] 
**owner_id** | **String** | Code of the user who will own this repo sync. Automated actions run as this user. Defaults to the account owner when not set.  | [optional] 
**export_triggers** | **Array&lt;String&gt;** | Events that should trigger an automatic export. Requires the automatic export feature to be enabled for the account; returns &#x60;422&#x60; otherwise. Accepted values: &#x60;schedule&#x60;, &#x60;branch_merged&#x60;, &#x60;job_completed&#x60;.  | [optional] 
**export_schedule** | [**RepoSyncCreateParametersExportSchedule**](RepoSyncCreateParametersExportSchedule.md) |  | [optional] 

## Code Sample

```ruby
require 'phrase'

instance = Phrase::RepoSyncCreateParameters.new(project_id: 'abcd1234abcd1234abcd1234abcd1234',
                                 name: nil,
                                 git_provider: 'github',
                                 connection_type: 'github_app',
                                 repo_name: 'my-org/my-repo',
                                 base_branch: 'main',
                                 pr_branch: 'phrase-translations',
                                 auto_import: false,
                                 access_token: 'ghp_xxxxxxxxxxxxxxxxxxxx',
                                 git_access_token: 'ghp_xxxxxxxxxxxxxxxxxxxx',
                                 custom_api_endpoint: 'https://git.example.com/api/v4',
                                 owner_id: nil,
                                 export_triggers: nil,
                                 export_schedule: nil)
```


