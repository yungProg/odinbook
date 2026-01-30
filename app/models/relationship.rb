class Relationship < ApplicationRecord
  belongs_to :follower, class_name: "User", foreign_key: :following_id
  belongs_to :following, class_name: "User", foreign_key: :follower_id

  enum :status, { rejected: 0, accepted: 1, pending: 2 }

  before_create :set_default_status

  private

  def set_default_status
    self.pending!
  end
end
