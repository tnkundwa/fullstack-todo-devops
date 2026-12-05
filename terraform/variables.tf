variable "aws_region" {
    description = "all the regions"
    type = string
    default = "us-east-1"
}

variable "environment" {
    description = "all the regions"
    type = string
    validation {
        condition = contains(["dev", "staging", "prod"])
        error_message = "must be on these dev, staging, prod"
    }
    default = "dev"
}

variable "project_name" {
  description = "Project prefix for naming resources"
  type        = string
  default     = "todo-app"
}

variable "db_name" {
  description = "MySQL database name"
  type        = string
  default     = "todos"
}

variable "db_username" {
  description = "MySQL master username"
  type        = string
  default     = "example"
}

variable "db_password" {
  description = "MySQL master password"
  type        = string
  sensitive   = true
  default     = "password"
}