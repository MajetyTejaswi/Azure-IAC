variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "project_prefix" {
  type = string
}

variable "node_count" {
  type    = number
  default = 2
}

variable "node_vm_size" {
  type    = string
  default = "Standard_DS2_v2"
}
