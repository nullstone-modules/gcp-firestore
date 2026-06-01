output "database_name" {
  value       = google_firestore_database.this.name
  description = "string ||| The id/name of the Firestore database."
}

output "database_id" {
  value       = google_firestore_database.this.id
  description = "string ||| The fully-qualified resource id of the Firestore database."
}

output "database_location" {
  value       = google_firestore_database.this.location_id
  description = "string ||| The location where the Firestore database resides."
}

output "project_id" {
  value       = local.project_id
  description = "string ||| The project that owns the Firestore database."
}

output "db_protocol" {
  value       = "firestore"
  description = "string ||| The protocol used to connect to the datastore."
}
