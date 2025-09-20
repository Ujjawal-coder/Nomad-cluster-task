HashiCorp Nomad Cluster on AWS (Terraform)

Architecture & Design

- Cloud: AWS, provisioned via Terraform
- Services: HashiCorp Nomad (clustered), Consul (for service discovery)
- Scalability: Easily adjust number of Nomad clients via Terraform variables
- Security: Nomad UI is only accessible from trusted IPs (see `security-group-nomad-ui.tf`)
- Observability: Nomad telemetry enabled by default (see [Nomad docs](https://www.nomadproject.io/docs/telemetry)); use `docker logs` for the sample app.

Step-by-Step Deployment

1. Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- AWS CLI configured with sufficient privileges
- SSH key pair for EC2

2. Deploy the Infrastructure

```sh
terraform init
terraform apply
```
- You’ll need to provide your AWS region, VPC/subnet IDs, and SSH key as variables (see `variables.tf`).

3. Access the Nomad UI

1. Find the public IP of the Nomad server node in AWS EC2 console.
2. Use SSH port forwarding from your trusted IP (the same one whitelisted in the Nomad UI security group):

   ```sh
   ssh -i /path/to/key.pem -L 4646:localhost:4646 ec2-user@<NOMAD_SERVER_PUBLIC_IP>
   ```

3. Open [http://localhost:4646](http://localhost:4646) in your browser.

4. Deploy the Sample "Hello World" App

1. SSH into the Nomad server or any client that has the Nomad CLI:

   ```sh
   ssh -i /path/to/key.pem ec2-user@<NOMAD_CLIENT_OR_SERVER_IP>
   ```

2. Run the following to deploy the job:

   ```sh
   nomad job run hello-world.nomad
   ```

3. Check the Nomad UI for job status and allocation.

4. To access the app, port-forward from a client node:

   ```sh
   ssh -i /path/to/key.pem -L 5678:localhost:5678 ec2-user@<NOMAD_CLIENT_IP>
   ```
   Then open [http://localhost:5678](http://localhost:5678) and see `Hello, Nomad!`.

5. Credentials for Testing

- Default SSH user: `ec2-user`
- SSH Key: The key you specified in Terraform
- Nomad UI: No auth by default (secure by IP restriction); for production, enable ACLs or OIDC

6. Observability

- Nomad telemetry: Enabled by default, see [Nomad Telemetry Docs](https://www.nomadproject.io/docs/telemetry).
- Sample app: Check with `docker logs` on the client node.

7. Destroy Resources

```sh
terraform destroy
```

Additional Notes

- Security: Never expose the Nomad UI to `0.0.0.0/0` in production.
- Scaling: Modify `nomad_client_count` variable for more clients.
- Custom Jobs: Use the Nomad job spec as a template for deploying your own workloads.

---

CI/CD :

A GitHub Actions workflow (`.github/workflows/terraform.yml`) is included for Terraform plan/apply automation (manual apply recommended for safety).
