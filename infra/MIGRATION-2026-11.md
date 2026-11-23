# Migration 2026-11-23 — DemocracyWatch wireframes

Moved from AWS 944599182879 to 472542740583 (eu-north-1) as S3 + CloudFront (OAC), Terraform module
`static-site` (skill aws-infra). Content copied object by object with its Content-Type and Cache-Control.

| | |
|---|---|
| Old URL | https://d382q2f6rsemc6.cloudfront.net/ |
| New URL | https://djdulak1gdxzr.cloudfront.net/ |
| New bucket | `democracywatch-prod-web-472542740583` |
| New CloudFront | `E1ZZ7K71K1DITE` |



## Left in 944599182879 (delete later; CloudFront cannot be disabled/deleted there until AWS lifts the block)

- S3 website bucket `democracywatch-wireframes-944599182879` (us-east-1), CloudFront `E3ERQKGOQGK9WH`
- The old URL keeps answering with the old copy until its distribution is deleted. Documents and e-mails that
  link to the old URL should be switched to the new one.
