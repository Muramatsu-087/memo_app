class Users::RegistrationsController < Devise::RegistrationsController
  protected

  # 新規登録後（メール認証なし）
  def after_sign_up_path_for(resource)
    new_memo_path
  end

  # メール認証あり設定だとこっちが呼ばれる
  def after_inactive_sign_up_path_for(resource)
    new_memo_path
  end
end
