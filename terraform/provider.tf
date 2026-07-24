# Define required providers
terraform {
required_version = ">= 0.14.0"
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 3.0"
    }
  }
}

# Configure the OpenStack Provider
provider "openstack" {
  cloud = "devstack-admin"
}

  data "openstack_images_image_v2" "cirros" {
  name        = "cirros-0.6.3-aarch64-disk"
}