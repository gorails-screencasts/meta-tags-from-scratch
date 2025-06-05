class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  def to_meta_tags
    {
      title: name,
      description: "#{name} Profile"
    }
  end

  def name
    "Chris Oliver"
  end
end
