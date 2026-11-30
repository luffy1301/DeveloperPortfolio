# API Integration Summary 

## 1. GitHub API

- API: GitHub REST API
- Endpoint: https://api.github.com/users/luffy1301
- Method: GET 
- Tool: curl
- JSON parser: jq
- Output: github_profile.json

This API retrieves public GitHub profile information,
including username, public repositories, followers,
following, and profile details.

## 2. JSONPlaceholder API

- API: JSONPlaceholder
- Endpoint: https://jsonplaceholder.typicode.com/posts
- Method: GET
- Tool: curl
- JSON parser: jq
- Output: sample-posts.json

This API provides sample post data for testing.
I retrieved the first five posts, including their 
user IDs, post IDs, titles, and body content.

## 3. Commands Used

### Github Profile
curl -s https://api.github.com/users/luffy1301 | jq '.'

### Sample Posts
curl -s https://jsonplaceholder.typicode.com/posts | jq '.[0:5]'

## 4. Learning Outcomes
- Learning how REST APIs work
- Practiced making GET requests using curl.
- Learned to read and format JSON using jq.
- Saved API responses into JSON files.

