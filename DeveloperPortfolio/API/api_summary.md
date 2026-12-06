# API Summary

## What is a REST API?
_Write 2-3 sentences in your own words._

## HTTP status codes observed
- **200**: the request succeeded and the server returned the data.
- **404**: the server could not find the requested resource.

## jq filter used
```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```
- `cat ... |` sends the saved JSON into jq.
- `jq '{...}'` builds a new JSON object containing only the fields listed.
- `name:.name` takes the `name` field and keeps the key name `name`.
- `repos:.public_repos` takes `public_repos` and renames it to `repos`.
- `followers:.followers` takes the follower count.
- `joined:.created_at` takes the account creation date and renames it to `joined`.
