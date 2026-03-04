# Create directories
mkdir -p cipher plain

# Initialise encrypted directory (prompts for passphrase)
docker run --rm -it -v "$PWD":/work gocryptfs-encrypt gocryptfs -init /work/cipher

# Mount, copy data in, unmount
docker run --rm -it --privileged -v "$PWD":/work gocryptfs-encrypt \
    bash -c '
        gocryptfs /work/cipher /work/plain
        cp /work/msm_hiv_for_practical.dta /work/plain/
        ls -la /work/plain/
        fusermount -u /work/plain
    '
