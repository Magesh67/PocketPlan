
# PocketPlan – Navigation Map

## Navigation Flow

```mermaid
flowchart TD
    A([App Launch]) --> B[Home Screen]

    B -->|Tap Add Button| C[Add Task Screen]
    C -->|Save New Task| B
    C -->|Cancel or Back| B

    B -->|Tap Edit Button| C
    C -->|Save Updated Task| B

    B -->|Tap Delete Button| D{Confirm Delete?}
    D -->|Yes| B
    D -->|No| B

    B -->|Select Subject Filter| B
    B -->|Mark Task Completed| B
```

## Screen Details

### 1. Home Screen
- Displays all study tasks.
- Shows task progress.
- Allows filtering by subject.
- Allows marking tasks as completed.
- Provides Add, Edit and Delete actions.

### 2. Add Task Screen
- Allows users to enter a task title.
- Select a subject.
- Select a planned day.
- Saves a new task and returns to Home Screen.
- Also supports editing an existing task.

### 3. Delete Confirmation
- Asks the user to confirm before deleting a task.
- Confirming deletes the selected task.
- Cancelling keeps the task unchanged.

## Back Navigation

| Current Screen | Back Action |
|---|---|
| Home Screen | Exit or follow Android system back behaviour |
| Add Task Screen | Return to Home Screen without saving |

## Navigation Summary

PocketPlan uses simple navigation between the Home Screen and the Add Task Screen. The same form screen supports both adding and editing tasks. After saving or cancelling, users return to the Home Screen.
