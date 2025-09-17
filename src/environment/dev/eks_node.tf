module "eks_node1" {
    source = "../../../modules/eks/node_group"
    environment = var.environment
    name = "almeida-node"
    cluster_name = module.eks_cluster1.name
    instance_type = "t3.medium"
    subnet_ids = var.private_subnets
    /*capacity_type          = "SPOT"*/
    min_size = 1
    max_size = 9
    desired_size = 2 // DO NOT UPDATE
    tags = {
      Name = "almeida-node" 
    }
    labels = {
        name = "almeida-node",
    }
}

