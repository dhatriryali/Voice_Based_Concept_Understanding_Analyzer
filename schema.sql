-- Voice-Based Concept Understanding Analyzer (VBCUA)
-- Database Schema

CREATE TABLE USER (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    role VARCHAR(20),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE REFERENCE_CONCEPT (
    ref_concept_id INTEGER PRIMARY KEY AUTOINCREMENT,
    concept_title VARCHAR(255) NOT NULL,
    concept_text TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE AUDIO_FILE (
    audio_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    file_name VARCHAR(255),
    file_path VARCHAR(255),
    duration_sec FLOAT,
    uploaded_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES USER(user_id)
);

CREATE TABLE TRANSCRIPT (
    transcript_id INTEGER PRIMARY KEY AUTOINCREMENT,
    audio_id INTEGER,
    transcript_text TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (audio_id) REFERENCES AUDIO_FILE(audio_id)
);

CREATE TABLE SEMANTIC_SIMILARITY (
    similarity_id INTEGER PRIMARY KEY AUTOINCREMENT,
    transcript_id INTEGER,
    ref_concept_id INTEGER,
    similarity_score FLOAT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (transcript_id) REFERENCES TRANSCRIPT(transcript_id),
    FOREIGN KEY (ref_concept_id) REFERENCES REFERENCE_CONCEPT(ref_concept_id)
);

CREATE TABLE FILLER_WORD_STATS (
    filler_id INTEGER PRIMARY KEY AUTOINCREMENT,
    transcript_id INTEGER,
    filler_word_count INTEGER,
    total_words INTEGER,
    filler_ratio FLOAT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (transcript_id) REFERENCES TRANSCRIPT(transcript_id)
);

CREATE TABLE AUDIO_FEATURE (
    feature_id INTEGER PRIMARY KEY AUTOINCREMENT,
    audio_id INTEGER,
    pause_ratio FLOAT,
    rms_energy FLOAT,
    zero_crossing_rate FLOAT,
    duration_sec FLOAT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (audio_id) REFERENCES AUDIO_FILE(audio_id)
);

CREATE TABLE EVALUATION_RESULT (
    result_id INTEGER PRIMARY KEY AUTOINCREMENT,
    audio_id INTEGER,
    ref_concept_id INTEGER,
    overall_score FLOAT,
    understanding_level VARCHAR(20),
    notes TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (audio_id) REFERENCES AUDIO_FILE(audio_id),
    FOREIGN KEY (ref_concept_id) REFERENCES REFERENCE_CONCEPT(ref_concept_id)
);

CREATE TABLE REPORT (
    report_id INTEGER PRIMARY KEY AUTOINCREMENT,
    result_id INTEGER,
    pdf_path VARCHAR(255),
    generated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    file_size_kb INTEGER,
    FOREIGN KEY (result_id) REFERENCES EVALUATION_RESULT(result_id)
);

CREATE TABLE SESSION (
    session_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    started_at DATETIME,
    ended_at DATETIME,
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES USER(user_id)
);
