class Api::NotesController < ApplicationController
  skip_before_action :verify_authenticity_token
  def index
    render json: Note.all
  end

  def show
    render json: Note.find(params[:id])
  end

  def create
    render json: Note.create(note_params)
  end

  def update
    note = Note.find(params[:id])
    if note.update(note_params)
      render json: note
    else
      render status: :unprocessable_entity
    end
  end

  def destroy
    note = Note.find(params[:id])
    note.destroy()
    head :no_content
  end

  private
  def note_params
    params.require(:note).permit(:title, :body)
  end
end
