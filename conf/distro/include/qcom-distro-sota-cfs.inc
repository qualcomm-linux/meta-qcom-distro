# Boot a signed composefs root enforced with fs-verity, using development keys
INHERIT += "cfs-signed"

DISTRO_NAME:append = " (composefs)"
