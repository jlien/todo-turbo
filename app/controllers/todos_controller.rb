class TodosController < ApplicationController
  before_action :set_todo, only: [ :update, :destroy ]
  def index
    @todo = Todo.new
    @todos = Todo.all
  end

  def create
    @todo = Todo.new(todo_params)
    @todo.save
    respond_to do |format|
      format.turbo_stream
    end
  end

  def update
    @todo.update(todo_params)
    respond_to do |format|
      format.turbo_stream
    end
  end

  def destroy
    @todo.destroy
    respond_to do |format|
      format.turbo_stream
    end
  end

  private

  def todo_params
    params.require(:todo).permit(:id, :title, :completed)
  end

  def set_todo
    @todo = Todo.find(params[:id])
  end
end
