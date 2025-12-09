class RenameSkuToCode < ActiveRecord::Migration[8.1]
  def change
    rename_column :products, :sku, :code
  end
end
