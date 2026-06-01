# gcp-firestore
Creates a Google Cloud Firestore database as a Nullstone datastore.

This module provisions a single Firestore database (Native mode) and nothing
else. Firestore is schemaless, so collections and documents are created by your
application at write time. To provision a collection with a TTL policy and grant
an app access, attach the `gcp-firestore-collection` capability.

## Location

The database is created in the region configured for the Nullstone environment
(injected via the provider configuration). This cannot be changed after the
database is created.

## Data protection

- `delete_protection` (default `false`) guards the database against accidental
  deletion. While enabled, the database cannot be deleted until protection is
  removed.
- `point_in_time_recovery` (default `false`) retains a rolling window of
  versions so you can recover data from a point in the past.
