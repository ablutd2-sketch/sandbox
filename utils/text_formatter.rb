# Narzedzie do formatowania tekstu i generowania slugow w Ruby
module TextFormatter
  def self.to_slug(text)
    text.downcase
        .strip
        .gsub(/[^a-z0-9\s-]/, '')
        .gsub(/[\s_]+/, '-')
  end

  def self.mask_secret(secret, visible_chars = 4)
    return '*' * secret.length if secret.length <= visible_chars
    masked_len = secret.length - visible_chars
    ('*' * masked_len) + secret[-visible_chars, visible_chars]
  end
end

# Szybki test w sandboxie
title = "Nowy Modul Sandboxa v1.3!"
token = "sbx_live_9876543210"

puts "Oryginal: #{title}"
puts "Slug URL: #{TextFormatter.to_slug(title)}"
puts "Token:    #{TextFormatter.mask_secret(token)}"
