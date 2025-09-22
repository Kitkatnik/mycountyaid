require "posthog"

$posthog = PostHog::Client.new(
    api_key: Rails.application.credentials.posthog_api_key,
    host: Rails.application.credentials.posthog_host,
    on_error: Proc.new { |status, msg| print msg }
)
