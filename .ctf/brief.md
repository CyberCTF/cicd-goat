## Your accounts

| Service | Username | Password |
| --- | --- | --- |
| Jenkins | `alice` | `alice` |
| Gitea | `thealice` | `thealice` |
| GitLab | `alice` | `ali12345` |

Each service has its own account: Gitea's user is `thealice` (not `alice`), and GitLab's password
is `ali12345` (not `alice`). The machines' addresses (`jenkins-server`, `gitea`, `gitlab`)
are on the lab page once it's running; GitLab takes 10 to 15 minutes to come up on first start.

Clone Gitea's private repositories over HTTP, e.g.
`git clone http://thealice:thealice@<gitea address>/Wonderland/white-rabbit.git`. When you fork a
repository, keep its name. Each challenge stands on its own; no challenge needs the Jenkins or Gitea
admin accounts or a CVE.
