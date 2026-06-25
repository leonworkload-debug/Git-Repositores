# GitRepositories
 
 I've spent about 6-7 hours on this project.
 
    I've spent most of my time with the UI and UIKit's layout and logic since my UIKit knowledge has more rust than i thought.
    I tried to keep the code clean and maintainable.
    I used MVVM and I hope i did an okay job with the separation of the logic between ViewController and the ViewModel.
    
    It's important to note that I've used AI for these parts of the code:
    - Animations
    - DesignStyle elements
    - Layout debugging
    - Mock data generation
    
    My observations for improvements: 
    - Error handling on the Domain/Data level. 
    - Cancellation logic should've been based on sha instead of cell index.
    - DI should've been protocol based (for future testing)
    - View layouts
    - Wrong binding causing perfromance issue
    
Thank you for reading this, looking forward to discuss the details.
        
---

## Features

- **Repository List** — Displays a list of GitHub repositories fetched from the GitHub API.

- **Latest Commit Info** — Fetches and displays the most recent commit for each repository (author, message, and relative date).

- **Shimmer and Loading Effect** — Shows animated shimmer placeholders while commit data is being loaded. And a custom loading indicator for the tableview.

- **Prefetching & Cancellation** — I've tried to make out something of the use of  'UITableViewDataSourcePrefetching' funtionality to start loading data before it's actually appearing i choose to do this to add a little performance into it and i also added a cancel mechanism in case the user changes scroll direction.

- **Error Handling** — Basic error handling for fetching repos and fetching commits. Added a retry button, but it' functionality hasn't been implemented. 

- **Design System** — I've tried to add meaningful reusable UI components and custom styles for colors and texts'

---
