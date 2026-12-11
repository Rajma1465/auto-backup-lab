
#!/bin/bash

# Automated Git Backup and File Monitor

WATCH_DIR="$HOME/Desktop/auto-backup-lab"

# Move into the repository
cd "$WATCH_DIR" || exit 1

echo "Starting Automated Git Backup..."
echo "Monitoring: $WATCH_DIR"

# Continuous monitoring
while true
do

    # Check for file changes
    if [[ -n "$(git status --porcelain)" ]]; then

        echo "Changes detected!"

        # Stage all changes
        git add .

        # Create timestamped commit
        COMMIT_MSG="Auto-backup: $(date '+%Y-%m-%d %H:%M:%S')"

        git commit -m "$COMMIT_MSG"

        # Push changes to GitHub
        if git push; then
            echo "Backup successfully pushed to GitHub!"
        else
            echo "Push failed. Please check your connection."
        fi

    else
        echo "No changes detected..."
    fi

    # Wait 10 seconds
    sleep 10

done
