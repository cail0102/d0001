class User < ApplicationRecord
  # Habilita autenticación segura con bcrypt
  has_secure_password

  # Validación de correo electrónico
  validates :email,
            presence: true,
            uniqueness: true,
            format: {
              with: URI::MailTo::EMAIL_REGEXP,
              message: "debe tener un formato válido"
            }

  # Validación de contraseña
  validates :password,
            presence: true,
            confirmation: true,
            length: { minimum: 6, message: "debe tener al menos 6 caracteres" }

  # Validación de confirmación de contraseña
  validates :password_confirmation,
            presence: true
end
