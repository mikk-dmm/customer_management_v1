# frozen_string_literal: true

class CreateCutstomers < ActiveRecord::Migration[7.2]
  def change
    create_table :cutstomers do |t|
      t.string :name
      t.string :email
      t.string :phone
      t.string :address
      t.text :note

      t.timestamps
    end
  end
end
