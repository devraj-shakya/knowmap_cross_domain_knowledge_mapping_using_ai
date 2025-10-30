# Step 1: Base image
FROM python:3.9

# Step 2: Working directory
WORKDIR /app

# Step 3: Copy project files
COPY . /app

# Step 4: Install dependencies
RUN pip install --no-cache-dir -r requirements.txt
RUN python -m spacy download en_core_web_sm

# Step 5: Expose Streamlit port
EXPOSE 8501

# Step 6: Default command to run Streamlit frontend
CMD ["streamlit", "run", "streamlit_app.py", "--server.port=8501", "--server.address=0.0.0.0"]
