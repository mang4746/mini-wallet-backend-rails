class HardenUsersConstraints < ActiveRecord::Migration[8.1]
  def change
    # NOT NULL
    change_column_null :users, :email, false
    change_column_null :users, :password_digest, false
    change_column_null :users, :first_name, false
    change_column_null :users, :last_name, false
    change_column_null :users, :username, false
    change_column_null :users, :birth_date, false

    # Límites de longitud
    change_column :users, :email, :string, limit: 255
    change_column :users, :password_digest, :string, limit: 255
    change_column :users, :first_name, :string, limit: 100
    change_column :users, :last_name, :string, limit: 100
    change_column :users, :username, :string, limit: 50

    # Índice único email (si no existe)
    add_index :users, :email, unique: true unless index_exists?(:users, :email)
  end
end
