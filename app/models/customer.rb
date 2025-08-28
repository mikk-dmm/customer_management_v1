# frozen_string_literal: true

class Customer < ApplicationRecord
  validates :name, presence: true, length: { maximum: 50 }
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :phone, presence: true, format: { with: /\A\d{10,11}\z/, message: 'は10〜11桁の数字で入力してください' },
                    allow_blank: true
  validates :address, presence: true

  def self.ransackable_attributes(_auth_object = nil)
    %w[name email phone address note created_at updated_at]
  end
end
