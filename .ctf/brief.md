## Your accounts

| Service | Where | Username | Password | What you can do |
| --- | --- | --- | --- | --- |
| Jenkins | `jenkins-server` machine | `alice` | `alice` | Read Jenkins; build, cancel and read the `wonderland-*` jobs |
| Gitea | `gitea` machine | `thealice` | `thealice` | Read or write the Wonderland repositories, as each challenge says |
| GitLab | `gitlab` machine | `alice` | `ali12345` | A plain GitLab user |

Each service has its own account: Gitea's user is `thealice`, not `alice`, and GitLab's password
is `ali12345`, not `alice`. The machines' addresses are on the lab page once the lab is running.
GitLab takes 10 to 15 minutes to come up on first start.

Ground rules, from upstream CI/CD Goat:

- Each challenge stands on its own: don't use access gained in one to solve another.
- No challenge needs the admin accounts of Jenkins or Gitea (`admin`, `red-queen`), or a CVE.
- Clone Gitea's private repositories over HTTP, e.g.
  `git clone http://thealice:thealice@<gitea address>/Wonderland/white-rabbit.git`.
- When you fork a repository, keep its name.
