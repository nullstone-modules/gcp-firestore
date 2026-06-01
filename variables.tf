variable "point_in_time_recovery" {
  type        = bool
  default     = false
  description = <<EOF
Enable Point-In-Time Recovery (PITR) to retain a rolling window of versions of your data.
This allows you to recover data from a point in the past.
EOF
}

variable "delete_protection" {
  type        = bool
  default     = false
  description = <<EOF
Enable delete protection to guard the database against accidental deletion.
While enabled, the database cannot be deleted until protection is removed.
EOF
}
