# Database Design

## Overview

The Voice-Based Concept Understanding Analyzer (VBCUA) uses a relational database to store user information, uploaded audio files, transcripts, extracted audio features, semantic similarity scores, evaluation results, reports, and session details.

---

## Tables

### USER
Stores user details such as name, email, role, and account creation date.

Primary Key:
- user_id

---

### AUDIO_FILE
Stores uploaded audio files and their metadata.

Primary Key:
- audio_id

Foreign Key:
- user_id → USER.user_id

---

### REFERENCE_CONCEPT
Stores predefined reference concepts used for semantic comparison.

Primary Key:
- ref_concept_id

---

### TRANSCRIPT
Stores the text generated from uploaded audio using speech-to-text.

Primary Key:
- transcript_id

Foreign Key:
- audio_id → AUDIO_FILE.audio_id

---

### SEMANTIC_SIMILARITY
Stores similarity scores between the transcript and the reference concept.

Primary Key:
- similarity_id

Foreign Keys:
- transcript_id → TRANSCRIPT.transcript_id
- ref_concept_id → REFERENCE_CONCEPT.ref_concept_id

---

### AUDIO_FEATURE
Stores extracted audio features such as pause ratio, RMS energy, zero crossing rate, and duration.

Primary Key:
- feature_id

Foreign Key:
- audio_id → AUDIO_FILE.audio_id

---

### FILLER_WORD_STATS
Stores filler word analysis results.

Primary Key:
- filler_id

Foreign Key:
- transcript_id → TRANSCRIPT.transcript_id

---

### EVALUATION_RESULT
Stores the final evaluation score, understanding level, and feedback.

Primary Key:
- result_id

Foreign Keys:
- audio_id → AUDIO_FILE.audio_id
- ref_concept_id → REFERENCE_CONCEPT.ref_concept_id

---

### REPORT
Stores generated PDF report information.

Primary Key:
- report_id

Foreign Key:
- result_id → EVALUATION_RESULT.result_id

---

### SESSION
Stores user session information.

Primary Key:
- session_id

Foreign Key:
- user_id → USER.user_id

---

## Relationships

- One user can upload many audio files.
- One audio file generates one transcript.
- One transcript is compared with one reference concept.
- One transcript has one filler word analysis.
- One audio file has one audio feature record.
- One evaluation result generates one report.
- One user can have multiple sessions.
