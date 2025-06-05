module Admin
  class UsersController < Admin::BaseController

    before_action :set_user, only: %i[ show edit update destroy ]

    def index
      @users = User.all
    end

    # GET /users/1 or /users/1.json
    def show
    end

    # GET /users/new
    def new
      @user = User.new
    end

    # GET /users/1/edit
    def edit
    end

    # POST /users or /users.json
    def create
      @user = User.new(user_params)

      respond_to do |format|
        if @user.save
          start_new_session_for(@user)
          format.html { redirect_to edit_admin_user_path(@user), notice: "User created." }
          format.json { render :show, status: :created, location: @user }
        else
          format.html { render :new, status: :unprocessable_entity }
          format.json { render json: @user.errors, status: :unprocessable_entity }
        end
      end
    end

    # PATCH/PUT /users/1 or /users/1.json
    def update
      respond_to do |format|
        if @user.update(user_params)
          format.html { redirect_to edit_admin_user_path(@user), notice: "User updated." }
          format.json { render :show, status: :ok, location: @user }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @user.errors, status: :unprocessable_entity }
        end
      end
    end

    # DELETE /users/1 or /users/1.json
    def destroy
      @user.destroy!

      respond_to do |format|
        format.html { redirect_to admin_users_path, status: :see_other, notice: "User destroyed." }
        format.json { head :no_content }
      end
    end

    def deactivate
      @user.discard
      flash[:notice] = "User deactivated."
      redirect_to admin_users_path
    end

    def reactivate
      if @user.undiscard
        flash[:notice] = "User reactivated."
        redirect_to admin_users_path
      else
        flash[:error] = error_message @user
        redirect_to admin_users_path, status: :unprocessable_entity
      end
    end

    private

    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def user_params
      params.expect(user: [ :first_name, :last_name, :birth_date, :email_address, :password, :password_confirmation ])
    end
  end
end
