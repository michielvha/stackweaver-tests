# Article rehearsals

Each published Stackweaver article that runs a playbook has a `rehearsal/<example>` branch here.
The branch holds the article's example files, copied unchanged from the article's code explorer
in the public site repository, laid out as the article's repository: the playbook and its
`requirements.yml` at the root. The article rehearsals register these playbooks in Stackweaver
through the GitHub App connection and run them against disposable lab hosts, so the screenshots
in the articles show real job results.

| Branch | Article |
| --- | --- |
| `rehearsal/ansistrano` | Deploy and roll back with Ansistrano |
| `rehearsal/compose-deployment` | Deploy Docker Compose with Ansible |
| `rehearsal/docker-role` | Install Docker with the geerlingguy role |
| `rehearsal/restic-backup-restore` | Schedule restic backup and restore checks |

The inventories keep the documentation address `192.0.2.10`. A rehearsal points its Stackweaver
inventory at the lab host itself.
