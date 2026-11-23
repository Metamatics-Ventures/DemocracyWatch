# DemocracyWatch wireframes

## Provoz / Operations

- **DemocracyWatch wireframes** — app `democracywatch`, env `prod`.
- AWS account **472542740583** (profile `startups`), region **eu-north-1**; resource group `app-democracywatch` (tag `app=democracywatch`).
- Terraform here (`main.tf`, state bucket `tfstate-472542740583`).
- Bucket `democracywatch-prod-web-472542740583` (private, CloudFront OAC), CloudFront `E1ZZ7K71K1DITE`.
- URL: https://djdulak1gdxzr.cloudfront.net/
- Deploy: `terraform init && terraform apply`, then `./deploy.sh` uploads `site/` (copy of the old bucket: index.html, wireframes.html, app.html; these differ from `../screens/`).
- Check: `~/.claude/skills/aws-infra/scripts/aws-infra-audit --profile startups --region eu-north-1 --app democracywatch` prints PASS.
