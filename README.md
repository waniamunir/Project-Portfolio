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

![Screenshot of assignmentone.py](Screenshot1.png)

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
When creating a branch it is important to check which directory and branch you are on,so you create a branch in the right area.
Once created it is important to know how to switch branches in order to add files and information to the correct branches.

These screenshots demonstrate what it looks like when *git branch*, *git checkout -b*, and *git switch* are used:

![Screenshot of assignmentone.py](Screenshot2.png)

![Screenshot of assignmentone.py](Screenshot3.png)

**Adding files to a branch**





