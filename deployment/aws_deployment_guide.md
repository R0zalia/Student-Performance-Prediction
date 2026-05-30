# AWS Deployment Guide

## Project Deployment Workflow

This project follows an end-to-end machine learning deployment pipeline:

Streamlit Frontend → FastAPI Backend → Random Forest Model → Docker → AWS ECR → Elastic Beanstalk

---

# Technologies Used

* Streamlit (Frontend UI)
* FastAPI (Backend API)
* Random Forest Classifier
* Joblib Serialization
* Docker Containerization
* AWS Elastic Container Registry (ECR)
* AWS Elastic Beanstalk
* GitHub Version Control

---

# Deployment Steps

## Step 1: Build Docker Image

```bash
docker build -t student-performance .
```

## Step 2: Tag Docker Image

```bash
docker tag student-performance:latest 163742041878.dkr.ecr.us-east-1.amazonaws.com/student-performance-app
```

## Step 3: Login to AWS ECR

```bash
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin 163742041878.dkr.ecr.us-east-1.amazonaws.com
```

## Step 4: Push Docker Image

```bash
docker push 163742041878.dkr.ecr.us-east-1.amazonaws.com/student-performance-app
```

## Step 5: Deploy on Elastic Beanstalk

```bash
eb deploy
```

---

# Model Deployment

The trained Random Forest model, scaler, and label encoder are serialized using Joblib and loaded through the FastAPI backend for inference.

---

# Cloud Deployment

The application is deployed on AWS Elastic Beanstalk using Docker containerization and integrated with AWS Elastic Container Registry (ECR).

---

# Author

Student Performance Prediction System
Machine Learning Project
Information Technology University (ITU), Lahore
