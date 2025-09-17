# Assignment 1 
## Git and GitHub 

My name is Wania Munir and a little bit about me is that I enjoy coding and learning about new things especially when 
it comes to technology. I have completed the CFG Mooc sprint course for python coding. 


In this assignment I use GitHub to create a remote repository, a README.md file using git and its commands. I also 
create branches, check the status, add files to the branch, add commits, open pull requests and merge and deploy to my 
main branch. In this README.md document I will also explain what a .gitignore and a requirements.txt file is. 

**How to check the status**

It is important to check the status beforehand as it shows you any untracked files that have not been added to Git, if there is 
any new commits, and allows you to check which branch you are on.

```
# Check the current status
git status
```

When *git status* is used as will display something like this:

![Screenshot of assignmentone.py](Screenshots/Screenshot1.png)

This screenshot shows me any files that have not been staged for commits and any untracked files. Git status is useful 
when checking if any files have been changed, added or ignored. 

**Creating a branch**

Branches are created for the purpose to allow you to work on any changes independently away from the main, which can be
merged after. This allows multiple people to work simultaneously using their own branch allowing it to be reviewed and 
merged into the main once ready. 

```
# Checking which branch you are on
git branch

# Creating a new branch
git branch branch-name

# Creating and switching to a new branch 
git checkout -b branch-name     # or
git switch -c branch-name

# Switch between branches 
git switch branch-name       # or
git checkout branch-name
```
When creating a branch it is important to check which directory and branch you are on, so that you create a branch in the right area.
Once created it is important to know how to switch branches in order to add files and information to the correct branches.

These screenshots demonstrate what it looks like when *git branch*, *git checkout -b*, and *git switch* are used:

![Screenshot of assignmentone.py](Screenshots/Screenshot2.png)

![Screenshot of assignmentone.py](Screenshots/Screenshot3.png)

**Adding files to a branch**

Files are added to be committed. You are able to add specific files, or you can add all the files in a branch using the following commands:

```
# Adding a specific file 
git add filename

# Adding multiple files 
git add filename1 filename2

# Add all the files in a branch 
git add .
```

**Adding commits with meaningful messages**

Once files have been staged, the next step is to commit which creates a snapshot of the file in that point in time. Doing this also allows you to look back at previous versions and creates a history of your work. You can do this with the following commands:

```
# Commit staged file with meaningful message 
git commit -m "meaningful message"
```

When these commands are used it will display something like this:

![Screenshot of assignmentone.py](Screenshots/Screenshot4.png)

This screenshot shows that I have added a README.md file and a Screenshot3.png file to be staged, and have committed those stages with a meaningful message so the next time I look back at it, I am aware why that commit was made.

**Opening a pull request**

Pull requests enable you to propose changes in between branches which give collaborators the opportunity to review and approve the changes before merging it into the main branch.

1. Go into your repository on GitHub and select the correct branch.
2. Click the *compare & pull request* button.
3. Once clicked, add a title and description and click pull request.
4. Once created, reviews can be carried out by collaborators, and merging and deploying to the main branch can be done.

The screenshots below demonstrates the steps:
1. ![Screenshot of assignmentone.py](Screenshots/Screenshot5.png)

2. ![Screenshot of assignmentone.py](Screenshots/Screenshot7.png)

3. ![Screenshot of assignmentone.py](Screenshots/Screenshot8.png)

**Merging and deploying to the main branch**

Once pull requests are completed and reviews have been carried out, you are able to merge those changes onto your main branch.

1. Click *merge pull request* 
2. Confirm merge 

You should see something like this:

![Screenshot of assignmentone.py](Screenshots/Screenshot6.png)

Once merged, you need to make changes to your local repository with the following commands:

```
# Switch to main
git switch main 

# Update local repository with merges
git pull origin main
```
Once these changes have been made you have the option to delete your branch.

**What is a .gitignore?**

A .gitignore file is a file which contains folders that should not be added and tracked in the remote repository. This prevents any private and temporary files from being added and keeps the remote repository from having irrelevant files, maintaining a tidy repository.

*Some examples could include*
- .idea/
- pycache/

**What is a requirements.txt?**

A requirements.txt file contains a list of libraries your project uses. This makes it easier as you have a list all in one place, which allows you to install the same libraries when multiple people are working on the same project. 

*Some examples could include*
- pandas
- numpy 






