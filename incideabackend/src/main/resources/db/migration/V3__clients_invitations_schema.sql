ALTER TABLE clients
ADD COLUMN name VARCHAR(60) NOT NULL;

CREATE TABLE
    invitations (
        invitation_id UUID PRIMARY KEY DEFAULT gen_random_uuid (),
        email TEXT NOT NULL,
        code_hast TEXT NOT NULL,
        expires_at TIMESTAMPTZ NOT NULL,
        used_at TIMESTAMPTZ,
        role TEXT NOT NULL CHECK (role in ('CLIENT', 'MANAGER', 'TECHNICIAN')),
        organization_id UUID REFERENCES organizations (organization_id) NOT NULL,
        created_by UUID REFERENCES users (user_id) NOT NULL,
    );

CREATE INDEX invitations_organization_id_idx ON invitations (organization_id);