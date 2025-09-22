require "posthog"

$posthog = PostHog::Client.new(
    api_key: Rails.application.credentials.posthog[:api_key],
    host: Rails.application.credentials.posthog[:host],
    on_error: Proc.new { |status, msg| print msg }
)
