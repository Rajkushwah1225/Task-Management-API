class User < ApplicationRecord
    has_secure_password

    has_many: tasks , dependent: :destroy
    enum role:{user: 0 , admin: 1 }
    validates :email, presense: true , uniqeness: true
    validate :name, presense: true
end
