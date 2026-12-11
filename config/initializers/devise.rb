Devise.setup do |config|
  # The e-mail address that mail will appear to be sent from.
  config.mailer_sender = "please-change-me@example.com"

  require "devise/orm/active_record"

  # Keys that should be case-insensitive / stripped of whitespace.
  config.case_insensitive_keys = [:email]
  config.strip_whitespace_keys = [:email]

  # Skip storing the session for these authentication methods.
  config.skip_session_storage = [:http_auth]

  # BCrypt stretches: higher is slower/more secure. Low in tests so specs run fast.
  config.stretches = Rails.env.test? ? 1 : 12

  config.reconfirmable = true
  config.expire_all_remember_me_on_sign_out = true

  config.password_length = 6..128
  config.email_regexp = /\A[^@\s]+@[^@\s]+\z/

  config.reset_password_within = 6.hours
  config.sign_out_via = :delete

  config.responder.error_status = :unprocessable_entity
  config.responder.redirect_status = :see_other
end
