variable "bucket_name" {
  type    = string
  default = "sample"
}
variable "region" {
  type    = string
  default = "us-east-2"
}
variable "access_key" {
  type = string
}
variable "secret_key" {
  type = string
}
variable "environment" {
  type    = string
  default = "dev"
}