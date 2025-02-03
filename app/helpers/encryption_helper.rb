require "openssl"
require "base64"

module EncryptionHelper
  ALGORITHM = "aes-256-cbc"
  ENCRYPTION_KEY = ENV["ENCRYPTION_KEY"]

  def encrypt(data)
    cipher = OpenSSL::Cipher.new(ALGORITHM)
    cipher.encrypt
    iv = cipher.random_iv
    cipher.key = Digest::SHA256.digest(ENCRYPTION_KEY)
    encrypted = cipher.update(data) + cipher.final
    Base64.encode64(iv + encrypted)
  end

  def decrypt(encrypted_data)
    decoded_data = Base64.decode64(encrypted_data)
    cipher = OpenSSL::Cipher.new(ALGORITHM)
    cipher.decrypt
    cipher.key = Digest::SHA256.digest(ENCRYPTION_KEY)
    iv = decoded_data[0..15]
    encrypted = decoded_data[16..-1]
    cipher.iv = iv
    cipher.update(encrypted) + cipher.final
  end
end
