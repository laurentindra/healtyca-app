---
description: How to push this project to GitHub
---

Follow these steps to push your project to a new GitHub repository:

1.  **Create a Repository on GitHub**
    *   Go to [github.com/new](https://github.com/new).
    *   Name your repository (e.g., `healtyca-app`).
    *   Do **NOT** initialize with README, .gitignore, or License (you already have them).
    *   Click "Create repository".

2.  **Initialize Git locally**
    Open your terminal in the project folder and run:

    ```bash
    git init
    git add .
    git commit -m "Initial commit of Healtyca App"
    ```

3.  **Link to GitHub**
    Replace `YOUR_USERNAME` with your actual GitHub username in the command below:

    ```bash
    git branch -M main
    git remote add origin https://github.com/YOUR_USERNAME/healtyca-app.git
    git push -u origin main
    ```

    *If you use SSH, use the SSH URL instead: `git@github.com:YOUR_USERNAME/healtyca-app.git`*
