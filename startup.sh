docker-compose -f docker-compose.yml  down
BUILDKIT_PROGRESS=plain docker-compose -f docker-compose.yml build
docker-compose -f docker-compose.yml up -d