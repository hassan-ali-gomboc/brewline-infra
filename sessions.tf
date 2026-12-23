# Session store for the web app (logged-in customers' carts)
resource "aws_security_group" "sessions" {
  name        = "sessions-sg"
  description = "Redis session store"

  ingress {
    from_port   = 6379
    to_port     = 6379
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_elasticache_replication_group" "sessions" {
  replication_group_id       = "brewline-sessions"
  description                = "Web session store"
  engine                     = "redis"
  node_type                  = "cache.t3.micro"
  num_cache_clusters         = 1
  automatic_failover_enabled = true
  port                       = 6380
  security_group_ids         = [aws_security_group.sessions.id]
  transit_encryption_enabled = false
  auth_token                 = "brewline-redis-2024"
}

output "sessions_endpoint" {
  value = aws_elasticache_replication_group.sessions.primary_endpoint_addres
}
