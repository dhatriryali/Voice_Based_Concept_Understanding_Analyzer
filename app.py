import streamlit as st
from collections import Counter
import re

# Page Title
st.set_page_config(page_title="Voice-Based Concept Understanding Analyzer")

st.title("🎤 Voice-Based Concept Understanding Analyzer")

# User Input
text = st.text_area("Enter Converted Voice Text:")

if st.button("Analyze Concept"):

    if text.strip() == "":
        st.warning("Please enter some text.")
    else:

        # Word Count
        words = text.split()
        word_count = len(words)

        # Sentence Count
        sentences = re.split(r'[.!?]+', text)
        sentence_count = len([s for s in sentences if s.strip()])

        # Keywords
        stop_words = {
            "the", "is", "am", "are", "was", "were",
            "a", "an", "and", "or", "of", "to", "in",
            "for", "on", "with", "at", "by"
        }

        filtered_words = [
            word.lower()
            for word in re.findall(r'\b\w+\b', text)
            if word.lower() not in stop_words
        ]

        keywords = Counter(filtered_words).most_common(5)

        # Understanding Score
        if word_count >= 100:
            score = 95
        elif word_count >= 70:
            score = 85
        elif word_count >= 40:
            score = 75
        else:
            score = 60

        # Summary
        summary = " ".join(words[:30])

        # Results
        st.subheader("📊 Analysis Results")

        st.write("*Word Count:*", word_count)
        st.write("*Sentence Count:*", sentence_count)
        st.write("*Understanding Score:*", f"{score}/100")

        st.write("*Extracted Keywords:*")
        for word, count in keywords:
            st.write(f"• {word}")

        st.write("*Concept Summary:*")
        st.success(summary)

        # Feedback
        if score >= 90:
            st.success("Excellent Concept Understanding!")
        elif score >= 75:
            st.info("Good Understanding of the Concept.")
        else:
            st.warning("Needs More Detailed Explanation.")
