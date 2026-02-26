class TasksController < ApplicationController
    before_action :set_task , only: [:show, :update, :destroy]
    
    def index 
        cache_key = "tasks_#{current_user.id}_#{params[:page]}"
        tasks = Rails.cache.fetch(cache_key, expires_in: 5.minutes) do 
            if current_user.admin?
                Task.includes(:user)
            else
                current_user.tasks
            end.page(params[:user])
        end
        render json: tasks
    end

    def show 
        render jsons: @tasks
    end

    def create
        task = current_user.admin? ? Task.new(task_params) : current_user.new(task_params)
      if task.save
       render json: task 
      else
        render json: task.errors , status: :unprocessable_entity 
    end

    def update
        return unauthorized unless allowed?
        if @task.update(task_params)
            render json: @task
        else
            render json: @task.errors
        end
    end

    def destroy
        return unauthorized unless current_user.admin?
        @task.destroy
        render json: {message: "Deleted"}
    end

    def stats
     stats = TaskStatisticsService.new(current_user).call
     json: stats
    end
    private
     

    def set_task 
      @task = Task.find(params[:id])
    end

    def allowed?
        current_user.admin? || @task.user_id == current_user.id
    end

    def unauthorized
      render json: {error: "forbidden"}, status: :forbidden
    end
     
    def task_params 
        params.permit(:title, :description, :status, :due_date, :user_id)
    end
end

