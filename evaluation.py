# Store the reviews and sentiment labels
reviews = [
    {
        "review": "Works fine but the battery died in a week.",
        "reference": "mixed",
        "llm": "positive"
    },
    {
        "review": "Exactly what I needed, five stars!",
        "reference": "positive",
        "llm": "positive"
    },
    {
        "review": "Arrived broken, waste of money.",
        "reference": "negative",
        "llm": "negative"
    },
    {
        "review": "It's okay, nothing special.",
        "reference": "neutral",
        "llm": "positive"
    }
]

# Count correct and incorrect predictions
correct = 0
incorrect = 0

for review in reviews:
    if review["reference"] == review["llm"]:
        correct += 1
    else:
        incorrect += 1

# Calculate accuracy
total = len(reviews)
accuracy = (correct / total) * 100

# Display evaluation results
print("Sentiment Evaluation Results")
print("Total reviews:", total)
print("Correct predictions:", correct)
print("Incorrect predictions:", incorrect)
print(f"Accuracy: {accuracy:.2f}%")

# Display incorrectly classified reviews
print("\nIncorrectly Classified Reviews:")

for review in reviews:
    if review["reference"] != review["llm"]:
        print("\nReview:", review["review"])
        print("Reference:", review["reference"])
        print("LLM prediction:", review["llm"])