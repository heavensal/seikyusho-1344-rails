module Auth
  class PasswordsController < ApplicationController
    allow_unauthenticated_access
    before_action :set_user_by_token, only: %i[ edit update ]

    def new
    end

    def edit
    end

    def update
      if @user.update(params.permit(:password, :password_confirmation))
        @user.sessions.destroy_all
        redirect_to new_auth_session_path, notice: "Mot de passe mis à jour."
      else
        redirect_to edit_auth_password_path(params[:token]), alert: "Les mots de passe ne correspondent pas."
      end
    end

    private

      def set_user_by_token
        @user = User.find_by_password_reset_token!(params[:token])
      rescue ActiveSupport::MessageVerifier::InvalidSignature
        redirect_to new_auth_password_path, alert: "Lien de réinitialisation invalide ou expiré."
      end
  end
end
