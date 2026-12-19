# StartTech application delivery

I organized the MuchToDo full-stack application into the delivery shape required for the StartTech assessment. `frontend/` is the Vite React client and `backend/` is the Go API. The browser uses relative `/api` requests, so the same build works behind the CloudFront distribution without a hard-coded external domain.

## Delivery design

I run frontend checks with `npm ci`, `npm audit`, and `npm run build`, then sync the generated `dist/` files to the private S3 bucket and invalidate CloudFront. The backend workflow runs `go test ./...`, builds an immutable image tagged with the commit SHA, scans it with Trivy, pushes it to `starttech-backend-api`, updates the EKS deployment, and waits for the rollout to complete. Both workflows use GitHub OIDC and repository variables/secrets rather than stored AWS keys.

The Kubernetes deployment has two replicas and a zero-downtime rolling update (`maxSurge: 1`, `maxUnavailable: 0`). It listens on port 8080, has readiness and liveness checks, and is exposed internally through a ClusterIP service. The ALB ingress controller handles the internet-facing backend ALB. The API exposes both `/health` and `/api/v1/health`; runtime configuration is supplied through `MONGO_URI` and `REDIS_HOST` secrets.

## Operations

I use `scripts/deploy-frontend.sh` for a manual frontend release, `scripts/deploy-backend.sh` for a manual EKS release, `scripts/health-check.sh` to verify the CloudFront API health response, and `scripts/rollback.sh` to undo the last deployment revision. I keep runtime secrets outside Git and use the infrastructure repository outputs to populate the GitHub environment variables.

## Repository hand-off

The infrastructure implementation is in the companion `starttech-infra` repository. I submit both public repository links and the separately generated read-only grader credentials through the assessment’s requested submission channel; no credential is stored in this repository.
