require "posthog"

api_key = Rails.application.credentials.posthog_api_key
host = Rails.application.credentials.posthog_host

if api_key.present? && host.present?
    $posthog = PostHog::Client.new(
        api_key: api_key,
        host: host,
        on_error: Proc.new { |status, msg| print msg }
    )
end
