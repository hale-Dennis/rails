class User < ApplicationRecord
  has_secure_password
  has_many :reviews
  before_save :downcase_email

  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, if: -> { new_record? || !password.nil? }

  def downcase_email
    self.email = email.downcase
  end

end
