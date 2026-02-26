class TaskStatisticsService

    def initialize(user)
        @user = user
        @tasks = user.admin? ? Task.all : user.tasks
    end

    def call
        {
            total_tasks: total_tasks, 
            completed_tasks: completed_tasks,
            pending_tasks: pending_tasks,
            overdue_tasks: overdue_tasks
        } 
    end

    private

    attr_reader :tasks
    def total_tasks
        tasks.count
    end

    def completed_tasks
        tasks.completed.count
    end

    def pending_tasks
     tasks.pending.count
    end

    def overdue_tasks
        tasks.pending.where("due_date < ?", Time.current).count
    end
end