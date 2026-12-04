# API Summary

## What is a REST API?
A REST API lets software request and exchange information over the web using HTTP. It often returns data in JSON format. For this project, I used `curl` to make GET requests.

## HTTP status codes
- **200 OK:** The request succeeded. The GitHub profile and JSONPlaceholder posts were fetched successfully.
- **404 Not Found:** The requested user or resource could not be found at that URL.

## jq filter
Filter used: `{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}`

The braces create a new JSON object. Each label on the left becomes an output field, and the value after the colon reads that field from the response. The dot (`.`) refers to the response object.

The filter extracts the profile name, public repository count, follower count, and account creation date.
