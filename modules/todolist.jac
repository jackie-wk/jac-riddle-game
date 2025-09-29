import litellm

node Task {
    has string title;
    has bool done;
}

walker TodoList {
    can add_task(string title) {
        spawn here --> Task(title=title, done=false);
        report("Task added: " + title);
    }

    can view_tasks {
        report("Your To-Do List:");
        with t = here.out_nodes {
            if t::Task {
                report("- " + t.title + (t.done ? " [YES]" : " [ ]"));
            }
        }
    }

    can mark_done(string title) {
        with t = here.out_nodes {
            if t::Task && t.title == title {
                t.done = true;
                report("Marked done: " + title);
            }
        }
    }

    # AI suggestion using OpenAI
    can ai_suggest {
        # Example prompt: "Suggest 3 tasks for my day based on these tasks..."
        let prompt = "I have these tasks: ";
        with t = here.out_nodes {
            if t::Task {
                prompt = prompt + t.title + ", ";
            }
        }
        prompt = prompt + "Suggest one more task I should do next.";

        # Call the AI
        let response = litellm.completion(
            model="gpt-4o-mini", 
            prompt=prompt, 
            max_tokens=50
        );
        report("AI Suggestion: " + response.text);
    }
}

with entry {
    spawn -> TodoList;

    # Add some initial tasks
    TodoList.add_task("Reading 4-6 AM");
    TodoList.add_task("Prepare kids & breakfast 6:30-7:30 AM");
    TodoList.add_task("Morning class 9-11 AM");

    # View tasks
    TodoList.view_tasks;

    # AI suggests next task automatically
    TodoList.ai_suggest;
}

