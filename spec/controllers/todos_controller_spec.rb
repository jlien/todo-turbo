require 'rails_helper'

RSpec.describe TodosController, type: :controller do
  describe "index" do
    let(:todo_1) { create(:todo, completed: false) }
    let(:todo_2) { create(:todo, completed: true) }
    before do
      todo_1
      todo_2
    end
    it "returns the list of TODOs" do
      get :index
      expect(response).to render_template(:index)
    end
  end

  describe "create" do
    context "with valid data" do
      let (:valid_params) { { todo: { title: 'test' } } }
      it "creates the model and renders the turbo stream" do
        expect  { post :create, params: valid_params, as: :turbo_stream }.to change { Todo.count }.by(1)
        expect(response).to render_template(:create)
      end
    end
  end

  describe "update" do
    context "with valid data" do
      let(:todo) { create(:todo, completed: false) }
      let(:valid_params) { { todo: { completed: true } } }
      it "updates the model and renders the turbo stream" do
        patch :update, params: { id: todo.id, todo: valid_params }, as: :turbo_stream
        expect(response).to render_template(:update)
      end
    end
  end

  describe "destroy" do
    context "with a valid todo" do
      let(:todo) { create(:todo, completed: false) }
      it "deletes the todo" do
        delete :destroy, params: { id: todo.id }, as: :turbo_stream
        expect(response).to render_template(:destroy)
        expect(Todo.count).to be(0)
      end
    end
  end
end
