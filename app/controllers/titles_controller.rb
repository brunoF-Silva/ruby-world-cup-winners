class TitlesController < ApplicationController
  before_action :set_title, only: %i[ show edit update destroy ]

  def index
    @titles = Title.order(:year)
  end

  def show
  end

  def new
    @title = Title.new
  end

  def edit
  end

  def create
    @title = Title.new(title_params)

    respond_to do |format|
      if @title.save
        format.html { redirect_to @title, notice: "Title was successfully created." }
        format.json { render :show, status: :created, location: @title }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @title.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @title.update(title_params)
        format.html { redirect_to @title, notice: "Title was successfully updated." }
        format.json { render :show, status: :ok, location: @title }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @title.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @title.destroy!

    respond_to do |format|
      format.html { redirect_to titles_path, status: :see_other, notice: "Title was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private


    def set_title
      @title = Title.find(params[:id])
    end

    def title_params
      params.require(:title).permit(:year, :host_country, :top_scorer, :country_id, :image_url)
    end
end
