variable "admin_cidr" {
  description = "Allowed SSH source"
  type        = string
}

variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/hw4_ed25519.pub"
}