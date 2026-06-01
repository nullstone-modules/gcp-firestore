resource "google_firestore_database" "this" {
  name        = local.resource_name
  location_id = local.region
  type        = "FIRESTORE_NATIVE"

  concurrency_mode            = "OPTIMISTIC"
  app_engine_integration_mode = "DISABLED"

  point_in_time_recovery_enablement = var.point_in_time_recovery ? "POINT_IN_TIME_RECOVERY_ENABLED" : "POINT_IN_TIME_RECOVERY_DISABLED"
  delete_protection_state           = var.delete_protection ? "DELETE_PROTECTION_ENABLED" : "DELETE_PROTECTION_DISABLED"

  // Allow `terraform destroy` to remove the database along with the workspace
  deletion_policy = "DELETE"

  depends_on = [google_project_service.firestore]
}
