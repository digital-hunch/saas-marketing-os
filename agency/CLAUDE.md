# Agency folder

This folder is for an agency that runs this workspace for several companies. Each company becomes its own `CL-<Client>/` repository shaped like `marketing/` at the root, and the scripts here sync them.

- `agency/client-structure-canon.md` - the client repository tree, placement rules and boundaries.
- `agency/client-inventory-template.md` - template for inventorying a client folder (sections, types, owners).
- `agency/client-launch/` - protocol and templates for launching a new client (see its `CLAUDE.md`).
- `agency/scripts/sync.sh` - clone missing repos, commit and push yours, pull others'.
- `agency/scripts/setup.sh` - first-time setup of the wrapper and repositories.
- `agency/scripts/new-client.sh` - create a `CL-<Client>` repository and add it to `CLIENT_REPOS`.
- `agency/scripts/lib-sync.sh` - shared sync functions used by the other scripts.
- `agency/scripts/repos.env.example` - config template; copy to agency/scripts/repos.env.

