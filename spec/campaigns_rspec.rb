# frozen_string_literal: true

# Import the RSpec and VCR gems
require 'spec_helper'
require 'vcr'
require 'json'
require 'webmock/rspec'
require_relative 'support/json_fixture'

# require "webmock/rspec"
# Import the `Campaigns` class

# Configure VCR to save and replay HTTP requests
VCR.configure do |config|
  config.cassette_library_dir = './fixtures'
  config.hook_into :webmock
  config.filter_sensitive_data('<AUTH>') do |interaction|
    interaction.request.headers['Authorization'][0]
  end
end

# Set up the test for the `Campaigns` class
RSpec.describe MailerLite::Campaigns do
  let(:client) { MailerLite::Client.new }
  let(:campaigns) { described_class.new(client: client) }

  describe '#get' do
    # Use VCR to record and replay the HTTP request
    it 'returns a list of Campaigns' do
      VCR.use_cassette('campaigns/get') do
        response = campaigns.get(
          filter: {
            status: 'sent',
            type: 'regular'
          }
        )
        body = JSON.parse(response.body)
        expect(response.status).to eq 200
        expect(body['data']).to be_an Array
      end
    end
  end

  describe '#create' do
    # Use VCR to record and replay the HTTP request
    it 'creates a new campaign' do
      VCR.use_cassette('campaigns/create') do
        response = campaigns.create(name: 'test_campaign',
                                    type: 'regular',
                                    emails: [{
                                      subject: 'test subject',
                                      from: 'sdk@mailerlite.com',
                                      from_name: 'user'
                                    }])
        body = JSON.parse(response.body)
        expect(response.status).to eq 201
        expect(Integer(body['data']['id'])).to be_a Integer
      end
    end
  end
  describe '#update' do
    # Use VCR to record and replay the HTTP request
    it 'updates a new campaign' do
      VCR.use_cassette('campaigns/update') do
        response = campaigns.update(
          campaign_id: 74_917_804_992_628_332,
          name: 'test_campaign1',
          type: 'regular',
          emails: [{
            subject: 'testsubject1',
            from: 'sdk@mailerlite.com',
            from_name: 'user',
            content: '<!DOCTYPE html>
            <html>
                <body>
                    This is a test email
                </body>
            </html>'
          }]
        )
        body = JSON.parse(response.body)
        expect(response.status).to eq 200
        expect(Integer(body['data']['id'])).to be_a Integer
      end
    end
  end

  describe '#fetch' do
    # Use VCR to record and replay the HTTP request
    it 'fetches a campaign' do
      VCR.use_cassette('campaigns/fetch') do
        response = campaigns.fetch(74_917_804_992_628_332)
        body = JSON.parse(response.body)
        expect(response.status).to eq 200
        expect(Integer(body['data']['id'])).to be_a Integer
        expect(Integer(body['data']['account_id'])).to be_a Integer
      end
    end
  end

  describe '#schedule' do
    # Use VCR to record and replay the HTTP request
    it 'schedules a campaign' do
      VCR.use_cassette('campaigns/schedule') do
        response = campaigns.schedule(
          campaign_id: 75_323_121_649_846_116,
          delivery: 'scheduled',
          schedule: { date: '2022-12-31', hours: '22', minutes: '00' }
        )
        body = JSON.parse(response.body)
        expect(response.status).to eq 200
        expect(body['data']['status']).to eq 'ready'
        expect(Integer(body['data']['account_id'])).to be_a Integer
        expect(Integer(body['data']['id'])).to be_a Integer
      end
    end
  end

  describe '#activity' do
    # Use VCR to record and replay the HTTP request
    it 'gets subscriber activity of a campaign' do
      VCR.use_cassette('campaigns/activity') do
        response = campaigns.activity(
          campaign_id: 75_037_917_434_611_569,
          filter: {
            type: 'opened'
          }
        )
        body = JSON.parse(response.body)
        expect(response.status).to eq 200
        expect(body['data']).to be_a Array
      end
    end
  end

  describe '#languages' do
    # Use VCR to record and replay the HTTP request
    it 'gets subscriber languages of a campaign' do
      VCR.use_cassette('campaigns/languages') do
        response = campaigns.languages
        body = JSON.parse(response.body)
        expect(response.status).to eq 200
        expect(body['data']).to be_a Array
      end
    end
  end

  describe '#delete' do
    # Use VCR to record and replay the HTTP request
    it 'deletes a campaign' do
      VCR.use_cassette('campaigns/delete') do
        response = campaigns.delete(74_917_804_992_628_332)
        expect(response.status).to eq 204
      end
    end
  end

  describe '#create with the simple editor' do
    include_context 'with the dummy API token'

    let(:url) { "#{MAILERLITE_API_URL}/campaigns" }

    def stub_create(body)
      stub_request(:post, url)
        .with(headers: { 'Authorization' => 'Bearer dummy_token' }) { |req| req.body == body }
        .to_return(status: 201, body: load_fixture('campaign_simple_editor').to_json, headers: { 'Content-Type' => 'application/json' })
    end

    it 'has the value of the simple editor' do
      expect(MailerLite::Campaigns::EDITOR_SIMPLE).to eq 'simple'
    end

    it 'sends editor, template_id and reply_to, and no content' do
      stub = stub_create('{"name":"Simple editor campaign","type":"regular","emails":[{"subject":"Hello","from_name":"Sender",' \
                         '"from":"sender@example.com","reply_to":"reply@example.com","editor":"simple","template_id":789}]}')

      response = campaigns.create(name: 'Simple editor campaign', type: 'regular',
                                  emails: [{ subject: 'Hello', from_name: 'Sender', from: 'sender@example.com',
                                             reply_to: 'reply@example.com', editor: MailerLite::Campaigns::EDITOR_SIMPLE, template_id: 789 }])

      expect(stub).to have_been_requested
      email = JSON.parse(response.body.to_s)['data']['emails'][0]
      expect(email['id']).to eq '123'
      expect(email['type']).to eq 'builder_inline_email'
    end

    it 'sends the same body as before without editor' do
      stub = stub_create('{"name":"HTML campaign","type":"regular","emails":[{"subject":"Hello","from_name":"Sender",' \
                         '"from":"sender@example.com","content":"<p>Hi</p>"}]}')

      campaigns.create(name: 'HTML campaign', type: 'regular',
                       emails: [{ subject: 'Hello', from_name: 'Sender', from: 'sender@example.com', content: '<p>Hi</p>' }])

      expect(stub).to have_been_requested
    end
  end

  describe 'deliverability checks' do
    include_context 'with the dummy API token'

    let(:url) { "#{MAILERLITE_API_URL}/campaigns/42/deliverability-checks" }

    it 'starts a check' do
      stub = stub_request(:post, url)
             .with(headers: { 'Authorization' => 'Bearer dummy_token' })
             .to_return(status: 202, body: load_fixture('deliverability_check_started').to_json,
                        headers: { 'Content-Type' => 'application/json' })

      response = campaigns.start_deliverability_check(42)

      expect(stub).to have_been_requested
      check = JSON.parse(response.body.to_s)['data']
      expect(check['status']).to eq 'pending'
      expect(check['score']).to be_nil
    end

    it 'gets a check' do
      stub = stub_request(:get, "#{url}/1")
             .to_return(status: 200, body: load_fixture('deliverability_check').to_json,
                        headers: { 'Content-Type' => 'application/json' })

      response = campaigns.get_deliverability_check(campaign_id: '42', check_id: '1')

      expect(stub).to have_been_requested
      check = JSON.parse(response.body.to_s)['data']
      expect(check['score']).to eq 82
      expect(check['checks'][0]['findings'][0]['phrase']).to eq 'act now'
    end

    it 'rejects an ID that is not a number' do
      expect { campaigns.start_deliverability_check('42/cancel') }.to raise_error(MailerLite::InvalidIdError)
      expect { campaigns.get_deliverability_check(campaign_id: '42', check_id: '../1') }
        .to raise_error(MailerLite::InvalidIdError)
      expect { campaigns.get_deliverability_check(campaign_id: '', check_id: '1') }
        .to raise_error(MailerLite::EmptyIdError)
    end
  end
end
