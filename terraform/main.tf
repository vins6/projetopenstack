#Creation d'une version personnaliser de flavor
resource "openstack_compute_flavor_v2" "managerflav" {
  name  = "manag"
  ram   = "1536"
  vcpus = "1"
  disk  = "10"
  }
resource "openstack_compute_flavor_v2" "workflav" {
  name  = "work"
  ram   = "1024"
  vcpus = "1"
  disk  = "10"
  }

# Create worker et manager
resource "openstack_compute_instance_v2" "manager" {

  name = "swarm-mgr-01"
  image_id ="b7655cb4-cb5d-4f39-a081-22755048dd9d"
  flavor_name ="manag"

 network {
    name = "private"     # ← le nom exact vu dans "openstack network list"
  }
  
}
resource "openstack_compute_instance_v2" "worker1" {

  name = "swarm-wk-01"
  image_id ="b7655cb4-cb5d-4f39-a081-22755048dd9d"
  flavor_name ="work"

 network {
    name = "private"     # ← le nom exact vu dans "openstack network list"
  }
  
}

resource "openstack_compute_instance_v2" "worker2" {

  name = "swarmwk-02"
  image_id ="b7655cb4-cb5d-4f39-a081-22755048dd9d"
  flavor_name ="work"

 network {
    name = "private"     # ← le nom exact vu dans "openstack network list"
  }
  
}


