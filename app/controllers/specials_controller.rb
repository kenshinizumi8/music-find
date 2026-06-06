class SpecialsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create, :edit, :update, :destroy]
  before_action :require_admin, only: [:new, :create, :edit, :update, :destroy]

  def index
        @specials = Special.all

         @specials = Special.includes(:user, :tags)

    @genre_tags = Tag.where(category: "genre")
    @mood_tags = Tag.where(category: "mood")

    if params[:tag_ids]
      @specials = []

      params[:tag_ids].each do |key, value|
        if value == "1"
          tag_specials = Tag.find_by(name: key).specials
          @specials = @specials.empty? ? tag_specials : @specials & tag_specials
        end
      end
    end
    if params[:search].present?
      @specials = @specials.joins(:user).where(
       "specials.name LIKE ? OR specials.image LIKE ? OR users.username LIKE ?OR specials.about LIKE ?",
       "%#{params[:search]}%",
       "%#{params[:search]}%",
       "%#{params[:search]}%",
       "%#{params[:search]}%"
        )
    end
  end

  def new
    @special = Special.new
    @genre_tags = Tag.where(category: "genre")
    @mood_tags = Tag.where(category: "mood")
  end




  def show
    @special = Special.find(params[:id])
  end


  def create
      @special = current_user.specials.create(special_params)
      redirect_to specials_path
  end


  def edit
      @special = current_user.specials.find(params[:id])
      @genre_tags = Tag.where(category: "genre")
      @mood_tags = Tag.where(category: "mood")
   end

   def destroy
    special = current_user.specials.find(params[:id])
    special.destroy
    redirect_to action: :index
   end

   def update
    special = current_user.specials.find(params[:id])
    if special.update(special_params)
      redirect_to specials_path
    else
      redirect_to :action => "new"
    end
   end
  


  private
   def require_admin
    redirect_to specials_path, alert:"管理者のみが投稿できます" unless current_user.admin?
   end

  def special_params
    params.require(:special).permit(:name, :about, :link, :image, tag_ids: [])
  end
end
