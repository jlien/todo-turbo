class TodosController < ApplicationController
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

  private

  def todo_params
    params.require(:todo).permit(:id, :title, :completed)
  end
end
