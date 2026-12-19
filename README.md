# IBM PBEL Internship: Learning & Implementation

**Intern:** Nandini Kashyap  
**Program:** IBM Project-Based Experiential Learning (PBEL) Virtual Internship (via AKTU Skills Network / NASSCOM)  
**Focus:** Cognitive AI, IBM Cloud, Watson Text to Speech & Speech to Text, IBM Cloudant, and Postman API Testing  
**Repository:** `nan-kash/IBM-PBEL-internship`

This repository documents my IBM PBEL internship step by step—from Cognitive AI concepts and IBM Cloud setup to Watson speech services, IBM Cloudant NoSQL databases, and verifying database/document APIs in Postman.

## Table of Contents

- [1. Cognitive AI Overview](#1-cognitive-ai-overview)
- [2. Accessing IBM Cloud](#2-accessing-ibm-cloud)
- [3. IBM Watson Text to Speech](#3-ibm-watson-text-to-speech)
- [4. IBM Watson Speech to Text](#4-ibm-watson-speech-to-text)
- [5. Creating an IBM Cloudant Instance](#5-creating-an-ibm-cloudant-instance)
- [6. Creating a Database & Documents in Cloudant](#6-creating-a-database--documents-in-cloudant)
  - [6.1 Creating a Database](#61-creating-a-database)
  - [6.2 Creating Documents](#62-creating-documents)
- [7. Implementing & Testing Cloudant in Postman](#7-implementing--testing-cloudant-in-postman)
  - [7.1 Step 1: Generate an IBM IAM Access Token](#71-step-1-generate-an-ibm-iam-access-token)
  - [7.2 Step 2: Run Database Requests in Postman](#72-step-2-run-database-requests-in-postman)
  - [7.3 Step 3: Run Document Requests in Postman](#73-step-3-run-document-requests-in-postman)
- [8. Security Notes](#8-security-notes)

## 1. Cognitive AI Overview

Cognitive AI systems simulate human-like perception and reasoning—understanding speech, text, and context—by combining machine learning, natural language processing (NLP), and cloud APIs. In this internship, Cognitive AI was applied using **IBM Watson** speech services to convert text into natural audio (Text to Speech) and transcribe spoken audio back into structured JSON (Speech to Text).

Steps to login in Cognitive AI-
1. Register using email id.
2. Add a password ( 12 characters long with a number).
3. Create an account.

(<img width="1470" height="840" alt="Screenshot 2026-12-19 at 12 51 23 PM" src="https://github.com/user-attachments/assets/50cb63bb-f4aa-42f8-8e50-998906c2f4b3" />  


## 2. Accessing IBM Cloud

1. Go to [cloud.ibm.com](https://cloud.ibm.com) and sign in with your IBMid.
2. Verify your active account, resource group (e.g., `Default`), and target region on the dashboard.
3. Optional CLI check on macOS (`zsh`): run `ibmcloud login` (or `ibmcloud login --sso`), then verify your target environment with `ibmcloud target`.

(<<img width="1470" height="846" alt="Screenshot 2026-12-19 at 12 42 08 PM" src="https://github.com/user-attachments/assets/312e30ad-df62-450b-8be7-9b01db3ebc65" />


## 3. IBM Watson Text to Speech

1. Open the **IBM Cloud Catalog**, search for **Text to Speech**, choose a region and plan, and create the instance.
2. Under **Manage / Service credentials**, copy your **API key** and **Service URL** locally (never commit them).
3. Run [`text-to-speech/ibm_speech.sh`](text-to-speech/ibm_speech.sh) using `curl` to send text to `/v1/synthesize` and generate [`text-to-speech/audio/tts_output.wav`](text-to-speech/audio/tts_output.wav).
4. Confirm `tts_output.wav` exists and has a non-zero file size.

![Text to Speech Execution](assets/screenshots/02-tts-execution-audio.png)

## 4. IBM Watson Speech to Text

1. Provision **Speech to Text** from the **IBM Cloud Catalog** and note its **API key** and **Service URL** locally.
2. Run [`speech-to-text/speech_to_text.sh`](speech-to-text/speech_to_text.sh) against `/v1/recognize` with `Content-Type: audio/wav`, passing `tts_output.wav`.
3. Save and verify the JSON transcription in [`speech-to-text/stt_output.json`](speech-to-text/stt_output.json).

![Speech to Text Output](assets/screenshots/03-stt-output-json.png)

## 5. Creating an IBM Cloudant Instance

1. In the **IBM Cloud Catalog**, search for **Cloudant** and open **IBM Cloudant**.
2. Select your region, resource group, and plan (Lite/free tier if available for learning), set authentication to **IAM** (recommended), and click **Create**.
3. Open your new Cloudant resource → **Service credentials** → create credentials if none exist, and copy the **URL** (`https://<account>.cloudantnosqldb.appdomain.cloud` or `https://$ACCOUNT.cloudant.com`) and **API key** locally.
4. Click **Launch Dashboard** to open the Cloudant web UI.

![Cloudant Instance](assets/screenshots/04-cloudant-instance.png)

## 6. Creating a Database & Documents in Cloudant

### 6.1 Creating a Database

- **Via Dashboard:** Go to **Databases** → **Create Database**, enter a lowercase database name (e.g., `internship_db`), select **Partitioned** or **Non-partitioned** (this cannot be changed later), and click **Create**.
- **Via API:** Send a `PUT` request to `/$DATABASE?partitioned=false` (or `true`).

![Cloudant Database](assets/screenshots/05-cloudant-database.png)

### 6.2 Creating Documents

1. Open your database in the Cloudant Dashboard and click **Create Document**.
2. Add your JSON payload (see sanitized example in [`cloudant/sample-doc.json`](cloudant/sample-doc.json)). Note that Cloudant assigns `_id` and `_rev` to track each document revision.
3. Click **Create Document** / **Save** and confirm it appears in **All Documents**.

![Cloudant Document](assets/screenshots/06-cloudant-document.png)

## 7. Implementing & Testing Cloudant in Postman

Use Postman to authenticate via IBM IAM and interact with your Cloudant database and documents via REST APIs.

### 7.1 Step 1: Generate an IBM IAM Access Token

1. Create a new request in Postman:
   - **Method:** `POST`
   - **URL:** `https://iam.cloud.ibm.com/identity/token`
2. Go to **Body** → select **`x-www-form-urlencoded`** and add:
   - `grant_type` = `urn:ibm:params:oauth:grant-type:apikey`
   - `apikey` = `<YOUR_CLOUDANT_API_KEY>` (never include real keys in screenshots)
3. Click **Send** and copy the `access_token` value from the JSON response.

![Postman IAM Token](assets/screenshots/07-postman-iam-token.png)

### 7.2 Step 2: Run Database Requests in Postman

For each request below, open the **Authorization** tab, choose **Bearer Token**, and paste your `access_token`:

- **List all databases:** `GET {{CLOUDANT_URL}}/_all_dbs`
- **Get database details** (document count, size): `GET {{CLOUDANT_URL}}/{{DATABASE}}`
- **Create a database (optional):** `PUT {{CLOUDANT_URL}}/{{NEW_DATABASE}}?partitioned=false`

![Postman Database](assets/screenshots/08-postman-database.png)

### 7.3 Step 3: Run Document Requests in Postman

Keep **Authorization → Bearer Token** set, and for `POST`/`PUT` add header `Content-Type: application/json`:

- **List all documents in a database:** `GET {{CLOUDANT_URL}}/{{DATABASE}}/_all_docs`
- **Get a specific document:** `GET {{CLOUDANT_URL}}/{{DATABASE}}/{{DOC_ID}}`
- **Create a new document:** `POST {{CLOUDANT_URL}}/{{DATABASE}}` with a raw JSON body (e.g., `{"task": "IBM PBEL", "status": "completed"}`)
- **Update a document:** `PUT {{CLOUDANT_URL}}/{{DATABASE}}/{{DOC_ID}}` with the latest `_rev` included in the JSON body

![Postman Document](assets/screenshots/09-postman-document.png)

## 8. Security Notes

> **Security Note:** Never commit real IBM Cloud API keys, IAM `access_token` values, or private service URLs. Crop or blur them in every screenshot before uploading to GitHub.
