ActiveAdmin.register Product do
  # Дозволяємо змінювати параметри
  permit_params :title, :description, :price, :stock, :category_id

  # Налаштування таблиці (що ми бачимо у списку)
  index do
    selectable_column
    id_column
    column :title
    column :price
    column :stock
    column :category
    column :created_at
    actions
  end

  # Фільтри збоку (прибираємо фільтр по reviews, якщо він там був)
  filter :title
  filter :price
  filter :stock
  filter :category
  filter :created_at

  # Форма редагування
  form do |f|
    f.inputs do
      f.input :category
      f.input :title
      f.input :description
      f.input :price
      f.input :stock
    end
    f.actions
  end
end