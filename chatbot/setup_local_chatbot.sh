#!/bin/bash

echo "🚀 Setting up Local LLM Chatbot..."

# Check if Python 3 is available
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3.8+ first."
    exit 1
fi

# Check if pip is available
if ! command -v pip3 &> /dev/null; then
    echo "❌ pip3 is not installed. Please install pip first."
    exit 1
fi

echo "✅ Python and pip found"

# Create virtual environment if it doesn't exist
if [ ! -d "venv_local" ]; then
    echo "📦 Creating virtual environment for local chatbot..."
    python3 -m venv venv_local
fi

# Activate virtual environment
echo "🔧 Activating virtual environment..."
source venv_local/bin/activate

# Upgrade pip
echo "⬆️  Upgrading pip..."
pip install --upgrade pip

# Install local LLM requirements
echo "📚 Installing local LLM dependencies..."
pip install -r local_llm_requirements.txt

# Download SpaCy model
echo "🤖 Downloading SpaCy English model..."
python -m spacy download en_core_web_sm

# Download NLTK data
echo "📖 Downloading NLTK data..."
python -c "import nltk; nltk.download('punkt'); nltk.download('stopwords'); nltk.download('wordnet')"

# Create necessary directories
echo "📁 Creating necessary directories..."
mkdir -p ./local_vector_db
mkdir -p ./models
mkdir -p ./data

# Download a small local model (optional)
echo "🤖 Setting up local models..."
python -c "
import os
from transformers import AutoTokenizer, AutoModelForCausalLM

# Download a small model for local use
model_name = 'microsoft/DialoGPT-small'
print(f'Downloading {model_name}...')

try:
    tokenizer = AutoTokenizer.from_pretrained(model_name)
    model = AutoModelForCausalLM.from_pretrained(model_name)
    
    # Save locally
    os.makedirs('./models', exist_ok=True)
    tokenizer.save_pretrained('./models/dialogpt-small')
    model.save_pretrained('./models/dialogpt-small')
    print('✅ Model downloaded and saved locally')
except Exception as e:
    print(f'⚠️  Could not download model: {e}')
    print('🔄 Will use fallback text processing')
"

echo "✅ Local chatbot setup complete!"
echo ""
echo "🎯 To run the local chatbot:"
echo "   1. Activate the virtual environment: source venv_local/bin/activate"
echo "   2. Run the chatbot: python local_llm_chatbot.py"
echo ""
echo "🌐 The chatbot will be available at: http://localhost:8080"
echo "💡 This runs completely locally - no API keys needed!"
echo ""
echo "📋 Available endpoints:"
echo "   - Home: http://localhost:8080/"
echo "   - Health: http://localhost:8080/health"
echo "   - Chat: http://localhost:8080/chat/send"
echo "   - Status: http://localhost:8080/admin/status" 