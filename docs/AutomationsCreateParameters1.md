# Phrase::AutomationsCreateParameters1

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** | name of the automation | [optional] 
**trigger** | **String** |  | [optional] 
**project_ids** | **Array&lt;String&gt;** | List of project IDs to associate with the automation. Providing more than one project ID requires the &#x60;advanced_job_automation&#x60; plan feature; accounts without this feature receive a 422 response with error field &#x60;project_ids&#x60;.  | [optional] 
**job_template_id** | **String** | id of job template that the automation uses to create jobs from | [optional] 
**status_filters** | **Array&lt;String&gt;** | translation key statuses used to filter keys that are added to jobs | [optional] 
**tags** | **Array&lt;String&gt;** | used to filter which keys are added to jobs | [optional] 
**cron_schedule** | **String** | along with time_zone, specifies when the scheduled automation is supposed to run | [optional] 
**minimum_key_count** | **Integer** | Only for &#x60;schedule&#x60; automations. A scheduled run that would add fewer keys than this to a job is skipped; its event has &#x60;skip_reason: below_minimum_key_count&#x60;. Between 1 and 500000. Defaults to 1.  | [optional] 
**time_zone** | **String** | along with cron_schedule, specifies when the scheduled automation is supposed to run | [optional] 
**job_owner_id** | **String** | User ID of the job owner that newly created jobs are assigned to.  | [optional] 
**include_only_updated_locales** | **Boolean** | When &#x60;true&#x60;, the automation only acts on locales that changed since its last run.  | [optional] 
**include_branches** | **Boolean** | When true, the automation also runs against branches of the configured projects. The designated job owner must have permission to create jobs in branches for every configured project; otherwise the request is rejected with 403.  | [optional] 

## Code Sample

```ruby
require 'phrase'

instance = Phrase::AutomationsCreateParameters1.new(name: 'Scheduled Job Automation - Hourly',
                                 trigger: nil,
                                 project_ids: ["abcd1234cdef1234abcd1234cdef1234"],
                                 job_template_id: 'abcd1234cdef1234abcd1234cdef1234',
                                 status_filters: nil,
                                 tags: ["myTag"],
                                 cron_schedule: '00 13 * * 1,2',
                                 minimum_key_count: 10,
                                 time_zone: 'GMT',
                                 job_owner_id: 'abcd1234abcd1234abcd1234abcd1234',
                                 include_only_updated_locales: false,
                                 include_branches: nil)
```


