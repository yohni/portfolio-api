class Api::V1::TagsController < ApplicationController
  def index
    @tags = Tag.all
    render json: { data: TagSerializer.collection(@tags) }, status: :ok
  end
  def create
    name = tag_params[:name].to_s.downcase.strip
    if name.blank?
      render json: { errors: [ "name is required" ] }, status: :unprocessable_entity and return
    end

    @tag = Tag.find_or_create_by(name: name)

    if @tag.persisted?
      render json: { data: TagSerializer.one(@tag) }, status: :created
    else
      render json: { errors: @tag.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @tag = Tag.find(params[:id])
    if @tag.destroy
      head :no_content
    else
      render json: { errors: @tag.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def tag_params
    params.permit(:name)
  end
end
