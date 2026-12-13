class UsersController < ApplicationController
  before_action :set_user, only: %i[ edit update ]
  before_action :load_recent_users, only: %i[ new create ]

  def new
    @user = User.new
    @html_form = params[:version] == "html"
  end

  def create
    # First version, used with the bare HTML form before the fields were nested:
    # @user = User.new(username: params[:username], email: params[:email], password: params[:password])
    @user = User.new(user_params)

    if @user.save
      redirect_to new_user_path, notice: "Saved #{@user.username}."
    else
      @html_form = params[:version] == "html"
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to new_user_path, notice: "Updated #{@user.username}."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private
    def set_user
      @user = User.find(params[:id])
    end

    def load_recent_users
      @recent_users = User.order(created_at: :desc).limit(10)
    end

    def user_params
      params.expect(user: [ :username, :email, :password ])
    end
end
