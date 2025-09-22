require "posthog"

$posthog = PostHog::Client.new(
    api_key: Rails.application.credentials.posthog_api_key || ENV["POSTHOG_API_KEY"],
    host: Rails.application.credentials.posthog_host || ENV["POSTHOG_HOST"],
    on_error: Proc.new { |status, msg| print msg }
)
