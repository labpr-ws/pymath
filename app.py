import ollama

response = ollama.chat(
    model='llama3.2:1b',
    messages=[
        {
            'role': 'user',
            'content': 'Write a Python function to check if a number is prime.',
        },
    ],
)

print(response['message']['content'])