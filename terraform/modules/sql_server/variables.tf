variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "project_prefix" {
  type = string
}

variable "admin_login" {
  type = string
}

variable "admin_password" {
  type = string
  sensitive = true
}
