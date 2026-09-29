variable "instances" {
    default = ["mongodb", "redis" ]
    # default = {
    #     mongodb = "t3.micro"
    #     redis = "t3.micro"
    # }
}

variable "zone_id" {
    default = "Z05232722IHIOL04DZJK7" 
}

variable "domain_name" {
    default = "iamsudeep.in"
}
