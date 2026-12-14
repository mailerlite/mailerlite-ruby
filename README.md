<a href="https://www.mailerlite.com"><img src="https://app.mailerlite.com/assets/images/logo-color.png" width="200px"/></a>

# MailerLite Ruby SDK

[![MIT licensed](https://img.shields.io/badge/license-MIT-blue.svg)](./LICENSE)

## Getting started

For more information about MailerLite API, please visit the [following link:](https://developers.mailerlite.com/docs/#mailerlite-api)

### Authentication

API keys are a quick way to implement machine-to-machine authentication without any direct inputs from a human beyond initial setup.

For more information how to obtain an API key visit the [following link](https://developers.mailerlite.com/docs/#mailerlite-api)

## Table of Contents

- [MailerLite Ruby SDK](#mailerlite-ruby-sdk)
  - [Getting started](#getting-started)
    - [Authentication](#authentication)
  - [Table of Contents](#table-of-contents)
  - [Installation](#installation)
  - [Usage](#usage)
    - [MailerLite Client](#mailerlite-client)
  - [Subscribers](#subscribers)
    - [List all subscribers](#list-all-subscribers)
    - [Create a subscriber](#create-a-subscriber)
    - [Update a subscriber](#update-a-subscriber)
    - [Get a subscriber](#get-a-subscriber)
    - [Delete a subscriber](#delete-a-subscriber)
  - [Groups](#groups)
    - [List all groups](#list-all-groups)
    - [Create a group](#create-a-group)
    - [Update a group](#update-a-group)
    - [Delete a group](#delete-a-group)
    - [Get subscribers belonging to a group](#get-subscribers-belonging-to-a-group)
    - [Assign subscriber to a group](#assign-subscriber-to-a-group)
    - [Unassign subscriber from a group](#unassign-subscriber-from-a-group)
  - [Segments](#segments)
    - [List all segments](#list-all-segments)
    - [Update a segment](#update-a-segment)
    - [Delete a segment](#delete-a-segment)
    - [Get subscribers belonging to a segment](#get-subscribers-belonging-to-a-segment)
  - [Fields](#fields)
    - [List all fields](#list-all-fields)
    - [Create a field](#create-a-field)
    - [Update a field](#update-a-field)
    - [Delete a field](#delete-a-field)
  - [Automations](#automations)
    - [List all automations](#list-all-automations)
    - [Get an automation](#get-an-automation)
    - [Get subscribers activity for an automation](#get-subscribers-activity-for-an-automation)
  - [Campaigns](#campaigns)
    - [List all campaigns](#list-all-campaigns)
    - [Get a campaign](#get-a-campaign)
    - [Create a campaign](#create-a-campaign)
    - [Create a campaign with the simple editor](#create-a-campaign-with-the-simple-editor)
    - [Update a campaign](#update-a-campaign)
    - [Schedule a campaign](#schedule-a-campaign)
    - [Cancel a campaign](#cancel-a-campaign)
    - [Start a deliverability check](#start-a-deliverability-check)
    - [Get a deliverability check](#get-a-deliverability-check)
    - [Delete a campaign](#delete-a-campaign)
    - [Get subscribers activity for a campaign](#get-subscribers-activity-for-a-campaign)
  - [Emails](#emails)
    - [Get an email](#get-an-email)
    - [Get the HTML of an email](#get-the-html-of-an-email)
    - [Get a block](#get-a-block)
    - [Insert a block](#insert-a-block)
    - [Update a block](#update-a-block)
    - [Delete a block](#delete-a-block)
    - [Move a block](#move-a-block)
    - [Validate a block](#validate-a-block)
    - [Update the design settings](#update-the-design-settings)
    - [Validate the design settings](#validate-the-design-settings)
    - [Save an email as a template](#save-an-email-as-a-template)
    - [List the versions of an email](#list-the-versions-of-an-email)
    - [Save a version of an email](#save-a-version-of-an-email)
    - [Restore a version of an email](#restore-a-version-of-an-email)
    - [Retry a write with an idempotency key](#retry-a-write-with-an-idempotency-key)
  - [Brand styles](#brand-styles)
    - [Get the brand styles](#get-the-brand-styles)
  - [Files](#files)
    - [List all files](#list-all-files)
  - [Forms](#forms)
    - [List all forms](#list-all-forms)
    - [Get a form](#get-a-form)
    - [Update a form](#update-a-form)
    - [Delete a form](#delete-a-form)
    - [Get subscribers who signed up to a specific form](#get-subscribers-who-signed-up-to-a-specific-form)
  - [Batching](#batching)
    - [Create a new batch](#create-a-new-batch)
  - [Webhooks](#webhooks)
    - [List all webhooks](#list-all-webhooks)
    - [Get a webhook](#get-a-webhook)
    - [Create a webhook](#create-a-webhook)
    - [Update a webhook](#update-a-webhook)
    - [Delete a webhook](#delete-a-webhook)
  - [Timezones](#timezones)
    - [Get a list of timezones](#get-a-list-of-timezones)
  - [Campaign languages](#campaign-languages)
    - [Get a list of languages](#get-a-list-of-languages)
  - [E-commerce](#e-commerce)
    - [Shops](#shops)
    - [Products and variants](#products-and-variants)
    - [Categories](#categories)
    - [Customers, orders and carts](#customers-orders-and-carts)
    - [Imports](#imports)
    - [Revenue reports and settings](#revenue-reports-and-settings)

## Setup

```bash
gem install mailerlite-ruby
```

You will have to initalize it in your Ruby file with `require "mailerlite-ruby"`.

# Usage

This SDK requires that you have the `MAILERLITE_API_TOKEN` environment variable set. You can set this variable in a `.env` file or enable it system-wide (useful for Docker/Kubernetes). The example of how `MAILERLITE_API_TOKEN` should look like is in `.env.example`.

If you want to use `dotenv` to manage your environment variables, you can configure the `mailerlite` gem to load `dotenv`:

```ruby
MailerLite.configure do |config|
  config.use_dotenv = true
end
```

## Subscribers

<a name="subscribers"></a>

### List all subscribers

<a name="get-a-list-of-subscribers"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
subscribers = MailerLite::Subscribers.new

subscribers.fetch(filter: { status: 'active' }, cursor: 'cursor')
```

### Create a subscriber

<a name="create-a-subscriber"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
subscribers = MailerLite::Subscribers.new

subscribers.create(email:'some@email.com', fields: {'name': 'John', 'last_name': 'Doe'}, ip_address:'1.2.3.4', optin_ip:'1.2.3.4')
```

### Update a subscriber

<a name="update-a-subscriber"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
subscribers = MailerLite::Subscribers.new

subscribers.update('some@email.com', fields: {'name': 'John', 'last_name': 'Doe'}, ip_address:'1.2.3.4', optin_ip:'1.2.3.4')
```

### Get a subscriber

<a name="get-a-subscriber"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
subscribers = MailerLite::Subscribers.new

subscribers.get('some@email.com')
```

### Delete a subscriber

<a name="delete-a-subscriber"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
subscribers = MailerLite::Subscribers.new

subscriber_id = 1234567890

subscribers.delete(subscriber_id)
```

## Groups

<a name="groups"></a>

### List all groups

<a name="list-all-groups"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
groups = MailerLite::Groups.new

groups.get(limit:10, page:1, filter:{'name': 'My'}, sort:'name')
```

### Create a group

<a name="create-a-group"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
groups = MailerLite::Groups.new

groups.create(name:'Group Name')
```

### Update a group

<a name="update-a-group"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
groups = MailerLite::Groups.new

groups.update(group_id:1234567, name:'My New Group')
```

### Delete a group

<a name="delete-a-group"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
groups = MailerLite::Groups.new

group_id = 1234567

groups.delete(group_id)
```

### Get subscribers belonging to a group

<a name="get-subscribers-belonging-to-a-group"></a>

```ruby
require "mailerlite-ruby"

# Initialize the class
groups = MailerLite::Groups.new

groups.get_subscribers(group_id: 1234567, cursor: 'cursor', limit: 10, filter: { 'status': 'active' })
```

### Assign subscriber to a group

<a name="assign-subscribers-to-a-group"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
groups = MailerLite::Groups.new

groups.assign_subscriber(subscriber:111222, group_id:1234567)
```

### Unassign subscriber from a group

<a name="unassign-subscribers-from-a-group"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
groups = MailerLite::Groups.new

groups.unassign_subscriber(subscriber:111222, group_id:1234567)
```

## Segments

<a name="segments"></a>

### List all segments

<a name="list-all-segments"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
segments = MailerLite::Segments.new

segments.list(limit:10, page:1)
```

### Update a segment

<a name="update-a-segment"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
segments = MailerLite::Segments.new

segments.update(segment_id: 123456, name:'My New Segment Name')
```

### Delete a segment

<a name="delete-a-segment"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
segments = MailerLite::Segments.new
segment_id = 123456

segments.delete(segment_id)
```

### Get subscribers belonging to a segment

<a name="get-subscribers-belonging-to-a-segment"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
segments = MailerLite::Segments.new

segments.get_subscribers(segment_id:123456, limit:10, filter:{'status': 'active'})
```

## Fields

<a name="fields"></a>

### List all fields

<a name="list-all-fields"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
fields = MailerLite::Fields.new

fields.get(limit:10, page:1, sort:'name', filter:{'keyword': 'abc', 'type': 'text'})
```

### Create a field

<a name="create-a-field"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
fields = MailerLite::Fields.new

fields.create(name:'My Field', type:'text')
```

### Update a field

<a name="update-a-field"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
fields = MailerLite::Fields.new

fields.update(field_id:123345, name:'My New Field')
```

### Delete a field

<a name="delete-a-field"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
fields = MailerLite::Fields.new

field_id = 123456

fields.delete(field_id)
```

## Automations

<a name="automations"></a>

### List all automations

<a name="list-all-automations"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
automations = MailerLite::Automations.new

automations.get(limit:10, page:1, filter:{'status': true, 'name': 'some name', 'group': 123456})
```

### Get an automation

<a name="get-an-automation"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
automations = MailerLite::Automations.new

automation_id = 123456

automations.fetch(automation_id)
```

### Get subscribers activity for an automation

<a name="get-subscribers-activity-for-an-automation"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
automations = MailerLite::Automations.new

automations.get_subscriber_activity(automation_id:123456, page:1, limit:10, filter:{'status': 'active', 'date_from': '2022-12-20', 'date_to': '2022-12-31'})
```

## Campaigns

<a name="campaigns"></a>

### List all campaigns

<a name="list-all-campaigns"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
campaigns = MailerLite::Campaigns.new

campaigns.get(limit:10, page:1, filter:{'status': 'ready', 'type': 'regular'})
```

### Get a campaign

<a name="get-a-campaign"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
campaigns = MailerLite::Campaigns.new

campaigns.fetch(campaign_id:123456)
```

### Create a campaign

<a name="create-a-campaign"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
campaigns = MailerLite::Campaigns.new

campaigns.create(
    name: "Test Campaign",
    language_id: 1,
    type: "regular",
    emails: [{
        "subject": "This is a test campaign",
        "from_name": "Test Man",
        "from": "testuser@mailerlite.com",
        "content": "Hi there, this is a test campaign!"
    }]
  )
```

### Create a campaign with the simple editor

<a name="create-a-campaign-with-the-simple-editor"></a>

To build the email with the simple editor, set `editor` to `MailerLite::Campaigns::EDITOR_SIMPLE`, and do not send `content`. Then edit the email with [the email methods](#emails).

- `template_id` is optional. It is the simple editor template that the email starts from: a template from the shared gallery, or a template that you saved from your own email with [`create_template`](#save-an-email-as-a-template) (the `id` in its response). It needs `editor`. Without it, the email starts from the default blank template. The API copies the template into the new email and does not change the template.
- All emails of a campaign must have the same `editor` and `template_id`.
- Only `create` accepts `editor` and `template_id`. `update` does not.

```ruby
require "mailerlite-ruby"

# Initialize the class
campaigns = MailerLite::Campaigns.new

response = campaigns.create(
  name: "Test Campaign",
  type: "regular",
  emails: [{
    subject: "This is a test campaign",
    from_name: "Test Man",
    from: "testuser@mailerlite.com",
    editor: MailerLite::Campaigns::EDITOR_SIMPLE
  }]
)

email_id = JSON.parse(response.body)['data']['emails'][0]['id']
```

### Update a campaign

<a name="update-a-campaign"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
campaigns = MailerLite::Campaigns.new

campaigns.update(
  campaign_id: 1233455,
  name: "New Campaign Name",
  language_id: 2,
  emails: [{
      "subject": "This is a test campaign",
      "from_name": "Test Man",
      "from": "testuser@mailerlite.com",
      "content": "Hi there, this is a test campaign!"
  }]
  )
```

### Schedule a campaign

<a name="schedule-a-campaign"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
campaigns = MailerLite::Campaigns.new

campaigns.schedule(
  campaign_id: 123456,
  delivery: "scheduled",
  schedule: {
      "date": "2022-12-31",
      "hours": "22",
      "minutes": "00"
  }
)
```

### Cancel a campaign

<a name="cancel-a-campaign"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
campaigns = MailerLite::Campaigns.new

campaign_id = 123456

campaigns.cancel(campaign_id)
```

### Start a deliverability check

<a name="start-a-deliverability-check"></a>

Checks a draft campaign's content and inbox placement before you send it. Content checks finish in seconds, but inbox placement takes a few minutes, so poll the check until `placement.status` is `complete` or `failed`. Starting a check while one is running, or before the email has changed, returns the existing check. You can start 10 checks per hour per account.

```ruby
require "mailerlite-ruby"

campaigns = MailerLite::Campaigns.new

response = campaigns.start_deliverability_check(123456)
check_id = JSON.parse(response.body.to_s)['data']['id']
```

### Get a deliverability check

<a name="get-a-deliverability-check"></a>

`score` is nil until the check is complete. `is_outdated` turns true once the email changes, so start a new check after editing it.

```ruby
require "mailerlite-ruby"

campaigns = MailerLite::Campaigns.new

campaigns.get_deliverability_check(campaign_id: 123456, check_id: check_id)
```

### Delete a campaign

<a name="cancel-a-campaign"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
campaigns = MailerLite::Campaigns.new

campaign_id = 123456

campaigns.delete(campaign_id)
```

### Get subscribers activity for a campaign

<a name="get-subscribers-activity-for-an-campaign"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
campaigns = MailerLite::Campaigns.new

campaign_id = 123456

campaigns.activity(campaign_id)
```

## Emails

<a name="emails"></a>

These methods edit emails built with the simple editor. To create such an email, [create a campaign with the simple editor](#create-a-campaign-with-the-simple-editor). The ID of the email is in `data.emails[0].id` of the response.

- IDs are strings of digits. You can also give them as integers. An empty ID raises `MailerLite::EmptyIdError`, and an ID that does not contain only digits raises `MailerLite::InvalidIdError`. The SDK sends no request in these cases.
- The SDK checks only the IDs in the URL path, and the settings of `update_settings`: they must be a Hash without an `etag` key. The SDK sends all other values as you give them, and the API checks them. For a value that is not valid, the API returns `422` with the `errors` for each field.
- The methods return an `HTTP::Response`, like the other methods. Use `response.code` for the status code, `response.headers` for the headers and `JSON.parse(response.body)` for the body.
- The methods do not raise an error for a `4xx` or `5xx` status. `response.api_error` is `nil` for a `2xx` status. For other statuses, it is a `MailerLite::ApiError` with `status`, `code`, `etag`, `api_message` and `errors`. You can raise it.
- Each write needs the etag from the last response for the email, and returns a new etag. The etag covers the whole email, so send the writes to one email one after another.
- If the email changed after you read it, the write returns `409`, and `response.api_error.code` is `MailerLite::Emails::VERSION_CONFLICT`. Then `response.api_error.etag` is the current etag. Get the email again, and then send the write again with the current etag.
- The keys of `editor_content` are camelCase, for example `textAlign`. The SDK sends them as you give them.

### Get an email

<a name="get-an-email"></a>

Returns the email with its settings and blocks, and the etag of the email.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.get('123456')

body = JSON.parse(response.body)
email = body['data']
etag = body['etag']
```

### Get the HTML of an email

<a name="get-the-html-of-an-email"></a>

Returns the HTML that the email sends. The API can return a temporary `503` error. If it does, try again later.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.get_html('123456')

html = JSON.parse(response.body)['data']['html'] if response.code == 200
```

### Get a block

<a name="get-a-block"></a>

Returns the block and its place in the email: `placement` has the IDs of the blocks `after` and `before` it, or `nil`.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.get_block(email_id: '123456', block_id: '57')

block = JSON.parse(response.body)['data']
```

### Insert a block

<a name="insert-a-block"></a>

Use the block types in `MailerLite::Emails::BlockType`. `editor_content` can be empty. Without `placement`, the API puts the block at the end of the email. The positions are in `MailerLite::Emails::BlockPosition`. The `BEFORE` and `AFTER` positions also need a `block_id`. The SDK sends `placement` as you give it.

The API drops the attributes and the `mobile` keys that the block type does not declare, and the write still succeeds. Then the response has `rejected` with a `message` and the `keys` that the API dropped, for example `editor_content.attrs.onclick`. When the API drops nothing, the response has no `rejected`.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

email_id = '123456'
etag = JSON.parse(emails.get(email_id).body)['etag']

response = emails.create_block(
  email_id: email_id,
  etag: etag,
  type: MailerLite::Emails::BlockType::PARAGRAPH,
  editor_content: { attrs: { textAlign: 'left' }, content: [{ type: 'text', text: 'Hello' }] },
  placement: { position: MailerLite::Emails::BlockPosition::AT_START }
)

body = JSON.parse(response.body)
block_id = body['data']['id']
etag = body['etag']
puts body['rejected']['keys'] if body['rejected']
```

### Update a block

<a name="update-a-block"></a>

The new `editor_content` replaces the whole content of the block. The API removes the keys that you do not send.

The API drops the attributes and the `mobile` keys that the block type does not declare, and the write still succeeds. Then the response has `rejected` with a `message` and the `keys` that the API dropped, for example `editor_content.mobile.onclick`. When the API drops nothing, the response has no `rejected`.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.update_block(
  email_id: '123456',
  block_id: '57',
  etag: 'etag-from-the-last-response',
  editor_content: { attrs: { textAlign: 'center' }, content: [{ type: 'text', text: 'Hello again' }] }
)

body = JSON.parse(response.body)
etag = body['etag']
puts body['rejected']['keys'] if body['rejected']
```

### Delete a block

<a name="delete-a-block"></a>

Also deletes the blocks in it. The response has only the new etag.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.delete_block(email_id: '123456', block_id: '57', etag: 'etag-from-the-last-response')

etag = JSON.parse(response.body)['etag']
```

### Move a block

<a name="move-a-block"></a>

The `BEFORE` and `AFTER` positions also need a `block_id`. The SDK sends `placement` as you give it.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.move_block(
  email_id: '123456',
  block_id: '57',
  etag: 'etag-from-the-last-response',
  placement: { position: MailerLite::Emails::BlockPosition::AFTER, block_id: '12' }
)

etag = JSON.parse(response.body)['etag']
```

### Validate a block

<a name="validate-a-block"></a>

Checks a block before you insert it. It needs no email and no etag. An invalid block is not an error: the response has `valid` set to `false` and the `errors` for each field.

If a valid block has attributes or `mobile` keys that the block type does not declare, the response has `rejected` with a `message` and these `keys`. Insert and update drop these keys. When `valid` is `false`, the response has no `rejected`.

The block in this example is not valid, because `sideways` is not a valid `textAlign`. The response has `valid: false` and `errors`.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.validate_block(
  type: MailerLite::Emails::BlockType::PARAGRAPH,
  editor_content: { attrs: { textAlign: 'sideways' } }
)

body = JSON.parse(response.body)
puts body['errors'] unless body['valid']
```

### Update the design settings

<a name="update-the-design-settings"></a>

Send only the keys to change, in the shape of `settings` in the email. The groups are `brand`, `layout`, `typography`, `button` and `footer`.

- The SDK sends exactly the keys of the Hash. A key that is not in the Hash does not change.
- To unset a brand colour, send an empty string. The API stores the value empty, and the email then uses the account value.
- To unset a footer text, send an empty editor document: `{ editor_content: {} }` or `{ editor_content: { content: [] } }`.
- Other colours, sizes, `button.border_radius` and `brand.style` cannot be empty. An empty string gives a `422` error.
- Send all style values as strings, for example `'16'` and not `16`.
- The API stores each value that you send, also a value that the email inherits from your account. Then the email no longer follows your account for that value.
- `footer.social_links` replaces the whole list. Keep the `link_id` of each link to keep its click history.
- `brand.mode` is one of `MailerLite::Emails::BrandMode`. To apply a preset palette, send its `identifier` from the brand styles in `brand.style`.
- Do not put `etag` in the settings. Use the `etag` argument.
- If the API removed unsafe values, the response has `rejected` with the keys of these values.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.update_settings(
  email_id: '123456',
  etag: 'etag-from-the-last-response',
  settings: {
    brand: { mode: MailerLite::Emails::BrandMode::CUSTOM, background_color: '#f4f4f4' },
    typography: { paragraph: { p1: { size: '18' } } }
  }
)

body = JSON.parse(response.body)
etag = body['etag']
puts body['rejected']['keys'] if body['rejected']
```

### Validate the design settings

<a name="validate-the-design-settings"></a>

Checks a change with the rules of the update, and saves nothing. It needs no etag. Invalid settings are not an error: the response has `valid` set to `false` and the `errors` for each field.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.validate_settings(email_id: '123456', settings: { button: { border_radius: '8' } })

body = JSON.parse(response.body)
puts body['errors'] unless body['valid']
```

### Save an email as a template

<a name="save-an-email-as-a-template"></a>

Copies the email to a new template. The API cannot delete templates.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.create_template(email_id: '123456', name: 'Monthly newsletter')

template_id = JSON.parse(response.body)['data']['id']
```

### List the versions of an email

<a name="list-the-versions-of-an-email"></a>

A version is a saved copy of the content and the settings of an email. The list starts with the newest version. `current` marks the version that the email has now.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.list_versions('123456', page: 1, limit: 10)

versions = JSON.parse(response.body)['data']
```

### Save a version of an email

<a name="save-a-version-of-an-email"></a>

Writes through the API do not save versions. If nothing changed after the last version, the API saves no new version and returns the last version. `response.code` is `201` for a new version and `200` for the last version.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.create_version('123456')

version_id = JSON.parse(response.body)['data']['id']
is_new = response.code == 201
```

### Restore a version of an email

<a name="restore-a-version-of-an-email"></a>

Puts the email back to the version, and returns the full email with the new etag. Before the restore, the API saves the current state as a version, so you can undo the restore.

```ruby
require "mailerlite-ruby"

# Initialize the class
emails = MailerLite::Emails.new

response = emails.restore_version(email_id: '123456', version_id: '901', etag: 'etag-from-the-last-response')

etag = JSON.parse(response.body)['etag']
```

### Retry a write with an idempotency key

<a name="retry-a-write-with-an-idempotency-key"></a>

If a write fails with a network error, you do not know if the API did the write. Give the write an `idempotency_key`, and send it again with the same key and the same arguments. If the first request was a success, the API returns the stored response and does not do the write two times. Then `response.idempotent_replay?` is `true`.

- Use a new key for each write. The API keeps a key for 24 hours.
- The key must be 1 to 255 printable ASCII characters. The SDK sends the key as you give it. For a key that is not valid, the API returns `400`.
- The same key with different arguments returns `422`. If the first request is still running, the API returns `409` without a `code`.
- These methods accept a key: `create_block`, `update_block`, `delete_block`, `move_block`, `update_settings`, `create_template`, `create_version` and `restore_version`.

```ruby
require "mailerlite-ruby"
require "securerandom"

# Initialize the class
emails = MailerLite::Emails.new

args = {
  email_id: '123456',
  etag: 'etag-from-the-last-response',
  type: MailerLite::Emails::BlockType::DIVIDER,
  editor_content: {},
  idempotency_key: SecureRandom.uuid
}

begin
  response = emails.create_block(**args)
rescue HTTP::ConnectionError, HTTP::TimeoutError
  # Network error: send the write again with the same key and the same arguments.
  response = emails.create_block(**args)
end

error = response.api_error
raise error if error

puts JSON.parse(response.body)['data']['id'], response.idempotent_replay?
```

## Brand styles

<a name="brand-styles"></a>

### Get the brand styles

<a name="get-the-brand-styles"></a>

Returns the palettes of your account: `brand` (your brand styles, or `nil` if your account has none), `default` and the `presets`. Match a palette on its `identifier`, not on its `name`. To apply a preset to an email, [update the design settings](#update-the-design-settings) with `{ brand: { style: identifier } }`.

```ruby
require "mailerlite-ruby"

# Initialize the class
brand_styles = MailerLite::BrandStyles.new

response = brand_styles.get

identifiers = JSON.parse(response.body)['data']['presets'].map { |preset| preset['identifier'] }
```

## Files

<a name="files"></a>

### List all files

<a name="list-all-files"></a>

Returns the files of your media library. Use their `url` in image blocks. `width` and `height` are `nil` for files that are not images.

- `filter`: `name` (a part of the file name) and `type` (one of `MailerLite::Files::FileType`).
- `sort`: one of `MailerLite::Files::FileSort`. The default is newest first.
- The SDK does not send `nil` values.

```ruby
require "mailerlite-ruby"

# Initialize the class
files = MailerLite::Files.new

response = files.list(
  filter: { name: 'summer sale', type: MailerLite::Files::FileType::IMAGE },
  sort: MailerLite::Files::FileSort::SIZE_DESC,
  page: 1,
  limit: 25
)

urls = JSON.parse(response.body)['data'].map { |file| file['url'] }
```

## Forms

<a name="forms"></a>

### List all forms

<a name="list-all-forms"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
forms = MailerLite::Forms.new

forms.list(limit:10, page:1, sort:'name', filter:{'name': 'form name'})
```

### Get a form

<a name="get-a-form"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
forms = MailerLite::Forms.new

form_id = 123456

forms.fetch(form_id)
```

### Update a form

<a name="update-a-form"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
forms = MailerLite::Forms.new

forms.update(form_id:123456, name: 'My form Name')
```

### Delete a form

<a name="cancel-a-form"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
forms = MailerLite::Forms.new

form_id = 123456

forms.delete(form_id)
```

### Get subscribers who signed up to a specific form

<a name="get-subscribers-who-signed-up-to-a-specific-form"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
forms = MailerLite::Forms.new

forms.fetch_subscribers(form_id:123345, page:1, limit:10, filter:{'status': 'active'})
```

## Batching

<a name="batching"></a>

### Create a new batch

<a name="create-a-new-batch"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
batch = MailerLite::Batch.new

batch.request(
          requests: [
            { method: 'GET', path: 'api/subscribers/list' },
            { method: 'GET', path: 'api/campaigns/list' }
          ]
        )
```

## Webhooks

<a name="webhooks"></a>

### List all webhooks

<a name="list-all-webhooks"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
subscribers = MailerLite::Subscribers.new

webhooks.list()
```

### Get a webhook

<a name="get-a-webhook"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
subscribers = MailerLite::Subscribers.new

webhook_id = 123456

webhooks.get(webhook_id)
```

### Create a webhook

<a name="create-a-webhook"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
webhooks = MailerLite::Webhooks.new

webhooks.create(
  events:[
    'subscriber.created',
    'subscriber.updated',
    'subscriber.unsubscribed'
  ],
  url:'https://my-url.com',
  name: 'Webhook name'
)
```

### Update a webhook

<a name="update-a-webhook"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
webhooks = MailerLite::Webhooks.new

webhooks.update(
  webhook_id: 123456,
  events:[
    'subscriber.created',
    'subscriber.updated',
    'subscriber.unsubscribed'
  ],
  url:'https://my-url.com',
  name: 'Webhook name',
  enabled: false
)
```

### Delete a webhook

<a name="cancel-a-webhook"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
webhooks = MailerLite::Webhooks.new

webhook_id = 123456

webhooks.delete(webhook_id)
```

## Timezones

<a name="timezones"></a>

### Get a list of timezones

<a name="get-a-list-of-timezones"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
timezones = MailerLite::Timezones.new

timezones.list()
```

## Campaign languages

<a name="languages"></a>

### Get a list of languages

<a name="get-a-list-of-languages"></a>

```ruby
require "mailerlite-ruby"

# Intialize the class
campaigns = MailerLite::Campaigns.new

campaigns.languages()
```

## E-commerce

<a name="e-commerce"></a>

### Shops

```ruby
require "mailerlite-ruby"

shops = MailerLite::Ecommerce::Shops.new

shops.list(limit: 25)
shops.get('shop_id')
shops.create({ name: 'My shop', url: 'https://shop.example.com', currency: 'EUR' })
shops.update(shop_id: 'shop_id', params: { name: 'New name' })
shops.delete('shop_id')
```

### Products and variants

```ruby
products = MailerLite::Ecommerce::Products.new

products.list(shop_id: 'shop_id', filter: { enabled: true }, sort: '-created_at')
products.get(shop_id: 'shop_id', product_id: 'product_id')
products.create(shop_id: 'shop_id', params: { name: 'Red T-shirt', price: 19.99 })
products.update(shop_id: 'shop_id', product_id: 'product_id', params: { price: 24.99 })
products.delete(shop_id: 'shop_id', product_id: 'product_id')
products.change_status(shop_id: 'shop_id', product_id: 'product_id', enabled: false)
products.assign_categories(shop_id: 'shop_id', product_id: 'product_id', category_ids: ['category_id'], replace: true)

variants = MailerLite::Ecommerce::ProductVariants.new

variants.list(shop_id: 'shop_id', product_id: 'product_id')
variants.sync(shop_id: 'shop_id', product_id: 'product_id', variants: [{ name: 'Large', attributes: { size: 'L' }, resource_id: 'variant-l' }])
variants.update(shop_id: 'shop_id', product_id: 'product_id', variant_id: 'variant_id', params: { name: 'Extra large', attributes: { size: 'XL' } })
variants.delete(shop_id: 'shop_id', product_id: 'product_id', variant_id: 'variant_id')
```

### Categories

```ruby
categories = MailerLite::Ecommerce::Categories.new

categories.list(shop_id: 'shop_id')
categories.get(shop_id: 'shop_id', category_id: 'category_id')
categories.create(shop_id: 'shop_id', params: { name: 'Hats' })
categories.update(shop_id: 'shop_id', category_id: 'category_id', params: { name: 'Caps' })
categories.delete(shop_id: 'shop_id', category_id: 'category_id')
categories.products(shop_id: 'shop_id', category_id: 'category_id')
categories.assign_product(shop_id: 'shop_id', category_id: 'category_id', product_id: 'product_id')
categories.unassign_product(shop_id: 'shop_id', category_id: 'category_id', product_id: 'product_id')
```

### Customers, orders and carts

```ruby
customers = MailerLite::Ecommerce::Customers.new
customers.list(shop_id: 'shop_id', filter: { email: 'customer@example.com' })
customers.create(shop_id: 'shop_id', params: { email: 'customer@example.com', create_subscriber: true })
customers.update(shop_id: 'shop_id', customer_id: 'customer_id', params: { name: 'Jane' })
customers.delete(shop_id: 'shop_id', customer_id: 'customer_id')

orders = MailerLite::Ecommerce::Orders.new
orders.list(shop_id: 'shop_id', filter: { attributed: true, email_id: 'email_id' })
orders.create(shop_id: 'shop_id', params: {
  customer: { email: 'customer@example.com' },
  cart: { items: [{ ecommerce_product_id: 'product_id', quantity: 1, price: 19.99 }] },
  status: 'complete'
})
orders.update(shop_id: 'shop_id', order_id: 'order_id', params: { status: 'complete' })
orders.delete(shop_id: 'shop_id', order_id: 'order_id')

carts = MailerLite::Ecommerce::Carts.new
carts.list(shop_id: 'shop_id')
carts.update(shop_id: 'shop_id', cart_id: 'cart_id', params: { checkout_url: 'https://shop.example.com/cart' })

cart_items = MailerLite::Ecommerce::CartItems.new
cart_items.list(shop_id: 'shop_id', cart_id: 'cart_id')
cart_items.update(shop_id: 'shop_id', cart_id: 'cart_id', item_id: 'item_id', params: { quantity: 2 })
cart_items.delete(shop_id: 'shop_id', cart_id: 'cart_id', item_id: 'item_id')
```

### Imports

```ruby
imports = MailerLite::Ecommerce::Imports.new

imports.products(shop_id: 'shop_id', products: [{ name: 'Red T-shirt', price: 19.99 }])
imports.categories(shop_id: 'shop_id', categories: [{ name: 'Hats' }])
imports.customers(shop_id: 'shop_id', customers: [{ email: 'customer@example.com' }])
```

### Revenue reports and settings

```ruby
MailerLite::Ecommerce::Shops.new.stats(shop_id: 'shop_id', start_date: '2026-10-01', end_date: '2026-10-31')

campaigns = MailerLite::Campaigns.new
campaigns.ecommerce_stats(campaign_id: 'campaign_id', shop_id: 'shop_id')
campaigns.ecommerce_orders(campaign_id: 'campaign_id', shop_id: 'shop_id')

subscribers = MailerLite::Subscribers.new
subscribers.ecommerce_stats(subscriber_id: 'subscriber_id', shop_id: 'shop_id')
subscribers.ecommerce_orders(subscriber_id: 'subscriber_id', shop_id: 'shop_id')

automations = MailerLite::Automations.new
automations.ecommerce_stats(automation_id: 'automation_id')
automations.email_ecommerce_stats(automation_id: 'automation_id', email_id: 'email_id')
automations.ecommerce_orders(automation_id: 'automation_id', time_frame: 'all_time')

MailerLite::Ecommerce::Settings.new.get
```

# Testing

```bash
bundle i
bundle exec rspec spec/*rspec.rb
```

To run tests you would need to install gems using bundle and then run rspec via bundle to run all tests.
The fixtures for the test have been recorded using vcr and are available in the ./fixtures directory

# Generate Docs

```bash
bundle i
bundle exec yardoc 'lib/**/*.rb'
```

This will generate html docs in the doc directory which can be opened up in any browser. Navigate to index.html and open it up.
