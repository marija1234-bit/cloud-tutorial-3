# 1. Start from an official, small Python image (same Python version as Vercel's default)
FROM python:3.12-slim

# 2. Tell our app it is running in Docker (app.py reads this)
ENV APP_RUNTIME=docker \
    PYTHONUNBUFFERED=1

# 3. All the next commands run in the /app folder inside the image
WORKDIR /app

# 4. Copy only the list of libraries first, then install them.
#    Docker caches this layer, so rebuilding after a code change is fast.
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy the rest of the project (files in .dockerignore are skipped)
COPY . .

# 6. Do not run as the all-powerful root user
RUN useradd --create-home appuser
USER appuser

# 7. Document the port the app listens on inside the container
EXPOSE 5000

# 8. The command that runs when a container starts
CMD ["python", "app.py"]
