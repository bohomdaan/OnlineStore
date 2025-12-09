class ApplicationController < ActionController::Base
  # Вмикаємо перемикач мов для кожної дії
  around_action :switch_locale

  private

  def switch_locale(&action)
    # Беремо мову з URL або використовуємо українську за замовчуванням
    locale = params[:locale] || I18n.default_locale
    I18n.with_locale(locale, &action)
  end

  # Додає ?locale=... до всіх посилань автоматично
  def default_url_options
    { locale: I18n.locale }
  end
end