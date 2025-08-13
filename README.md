# My Web Application

This is a web application deployed using AWS CI/CD Pipeline.

## Architecture

- **Source**: GitHub Repository
- **Build**: AWS CodeBuild
- **Deploy**: AWS CodeDeploy to EC2
- **Pipeline**: AWS CodePipeline

## Files

- `index.html` - Main web application
- `buildspec.yml` - Build instructions for CodeBuild
- `appspec.yml` - Deployment instructions for CodeDeploy
- `scripts/` - Deployment lifecycle scripts

## Deployment

Any push to the main branch will automatically trigger the CI/CD pipeline and deploy the application.

## Local Development

Simply edit `index.html` and push your changes. The pipeline will handle the rest!
