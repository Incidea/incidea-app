ALTER TABLE clients
ADD COLUMN name VARCHAR(60);

UPDATE clients
SET name = 'Sin nombre'
WHERE name IS NULL;

ALTER TABLE clients
ALTER COLUMN name SET NOT NULL;

CREATE TABLE
    invitations (
        invitation_id UUID PRIMARY KEY DEFAULT gen_random_uuid (),
        email TEXT NOT NULL,
        code_hash TEXT NOT NULL,
        expires_at TIMESTAMPTZ NOT NULL,
        used_at TIMESTAMPTZ,
        role TEXT NOT NULL CHECK (role in ('CLIENT', 'MANAGER', 'TECHNICIAN')),
        organization_id UUID REFERENCES organizations (organization_id) NOT NULL,
        created_by UUID REFERENCES users (user_id) NOT NULL
    );

CREATE INDEX invitations_organization_id_idx ON invitations (organization_id);

CREATE UNIQUE INDEX invitations_code_hash_uidx ON invitations (code_hash);

CREATE INDEX invitations_expires_at_unused_idx ON invitations (expires_at)
WHERE
    used_at IS NULL;

CREATE UNIQUE INDEX invitations_org_email_pending_uidx ON invitations (organization_id, lower(email))
WHERE
    used_at IS NULL;

CREATE UNIQUE INDEX users_one_org_admin_uidx ON users (organization_id)
WHERE
    role = 'ORGANIZATION_ADMIN';

CREATE UNIQUE INDEX users_email_uidx ON users (lower(email));

CREATE INDEX user_sites_site_id_idx ON user_sites (site_id);

CREATE UNIQUE INDEX clients_organization_id_name_uidx ON clients (organization_id, name);
