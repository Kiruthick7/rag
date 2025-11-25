# RAG - QA

This repository contains a Retrieval Augmented Generation (RAG) application. This application allows you to ingest data and then interact with it through a user-friendly interface.

## Prerequisites

## Clone the repository or Download as zip file

`git clone https://github.com/Kiruthick7/rag.git`

## Environment Setup

# Automatic Setup

`make setup`

# Manual Setup

### Create a Virual Environment

`make venv`

#### Activate the environment

`source .venv/bin/activate`

#### Install Dependencies

`make install`

## Running the Application

### 1. Data Ingestion

Run the data ingestion script to prepare your data:
`make ingest`

### 2. Start the Application

Add your Groq API key in the .env file
You can get your Groq API Key here: https://console.groq.com/keys
Launch the Streamlit application:
`make run`

## Note:

- Make sure you have the required data files in place before running the ingestion script and change the `config.py` accordingly.
- The application will be available in your browser once Streamlit starts.
- To deactivate the virtual environment simply run `deactivate`.
- To clean up the environment simply run `make clean`
