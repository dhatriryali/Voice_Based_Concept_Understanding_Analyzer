import speech_recognition as sr
import pyttsx3

# initialize voice engine
engine = pyttsx3.init()

# initialize recognizer
recognizer = sr.Recognizer()

print("Speak something...")

with sr.Microphone() as source:
    print("Adjusting for noise...")
    recognizer.adjust_for_ambient_noise(source, duration=1)
    print("Speak now...")
    audio = recognizer.listen(source, timeout=5, phrase_time_limit=10)

try:
    text = recognizer.recognize_google(audio)
    print("You said:", text)

    with open("speech.txt", "a") as file:
        file.write(text + "\n")

    engine.say("You said " + text)
    engine.runAndWait()

except Exception as e:
    print("Error:", e)
