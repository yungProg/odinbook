class AddStatusToRelationship < ActiveRecord::Migration[8.1]
  def change
    add_column :relationships, :status, :integer
  end
end
