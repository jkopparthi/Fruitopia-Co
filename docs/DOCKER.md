# Running Fruitopia Co. with Docker

Build the image:

    docker build -t fruitopia .

Run it (the volume keeps the SQLite database and uploaded images):

    docker run -d --name fruitopia -p 3000:80 \
      -e SECRET_KEY_BASE=$(openssl rand -hex 64) \
      -v fruitopia_data:/rails/storage \
      fruitopia

Load the data (provinces, categories, products, admin user):

    docker exec fruitopia ./bin/rails db:seed

Then open http://localhost:3000 (admin panel at /admin).

Stop and remove the container:

    docker rm -f fruitopia
