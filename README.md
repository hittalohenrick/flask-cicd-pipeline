# Flask API with CI/CD Pipeline 🚀

> ℹ️ **Note:** This project is a practical implementation of the tutorial **[Deploy com Flask, Docker e GitHub Actions](https://www.rocketseat.com.br/blog/artigos/post/deploy-flask-docker-github-actions)** published on the Rocketseat blog.

## 📖 About the Project

This repository serves as a study guide and reference for setting up a DevOps pipeline for Python applications. It demonstrates how to containerize a simple **Flask API** and automate the deployment process using **GitHub Actions**.

The workflow automatically builds a Docker image and pushes it to Docker Hub whenever code is pushed to the `main` branch.

## 🛠 Technologies

* **Python 3.11:** The programming language used.
* **Flask:** Micro-framework for the API.
* **Gunicorn:** WSGI HTTP Server for production.
* **Docker:** For containerization and environment isolation.
* **GitHub Actions:** For CI/CD automation.

## 📂 Project Structure

```bash
flask-cicd-pipeline/
├── .github/
│   └── workflows/
│       └── deploy.yml   # GitHub Actions Workflow definition
├── app.py               # Main Flask application
├── Dockerfile           # Instructions to build the Docker image
└── requirements.txt     # Python dependencies

```

## 💻 Running Locally

You can run this project on your local machine using Python directly or via Docker.

### With Python

1. **Clone the repository:**
```bash
git clone https://github.com/hittalohenrick/flask-cicd-pipeline.git
cd flask-cicd-pipeline

```


2. **Create a virtual environment (optional):**
```bash
python -m venv .venv
source .venv/bin/activate  # Windows: venv\Scripts\activate

```


3. **Install dependencies:**
```bash
pip install -r requirements.txt

```


4. **Run the application:**
```bash
python app.py

```


Access the API at `http://localhost:5000`.

### With Docker

1. **Build the image:**
```bash
docker build -t flask-api-cicd .

```


2. **Run the container:**
```bash
docker run -p 5000:5000 flask-api-cicd

```


Access the API at `http://localhost:5000`.

## ⚙️ CI/CD Pipeline Configuration

The project uses GitHub Actions to automate the deployment process.

### Workflow Triggers

* **Push to `main`:** Builds the Docker image and pushes it to Docker Hub.
* **Pull Request to `main`:** Builds the Docker image (test only) to ensure the PR doesn't break the build.

### Setup Instructions

To make the pipeline work in your own repository, you need to configure **GitHub Secrets**:

1. Go to your repository **Settings** > **Secrets and variables** > **Actions**.
2. Click **New repository secret**.
3. Add the following secrets:
* `DOCKERHUB_USERNAME`: Your Docker Hub username.
* `DOCKERHUB_TOKEN`: Your Docker Hub Access Token (Create this in Docker Hub Settings > Personal Access Tokens).



Once configured, any push to the `main` branch will trigger the workflow defined in `.github/workflows/deploy.yml`.

## 📡 API Endpoints

### `GET /`

Returns a JSON status message used to verify the deployment.

**Response:**

```json
{
  "message": "Automated deployment working! 🚀",
  "status": "success"
}

```