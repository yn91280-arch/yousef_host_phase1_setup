#!/usr/bin/env python3
"""
YOUSEF Bot Setup Script
"""

import os
import sys
import subprocess
from pathlib import Path

def print_header(text):
    print(f"\n{'='*50}")
    print(f"  {text}")
    print(f"{'='*50}\n")

def print_success(text):
    print(f"✓ {text}")

def print_error(text):
    print(f"✗ {text}")
    sys.exit(1)

def print_info(text):
    print(f"→ {text}")

def main():
    print_header("YOUSEF Bot - Automated Setup")
    
    # Check Python version
    if sys.version_info < (3, 8):
        print_error("Python 3.8+ is required")
    
    print_success(f"Python {sys.version_info.major}.{sys.version_info.minor} detected")
    
    # Create virtual environment
    if not Path('venv').exists():
        print_info("Creating virtual environment...")
        subprocess.run([sys.executable, '-m', 'venv', 'venv'], check=True)
        print_success("Virtual environment created")
    else:
        print_success("Virtual environment already exists")
    
    # Upgrade pip
    print_info("Upgrading pip...")
    pip_path = Path('venv/bin/pip' if os.name != 'nt' else 'venv\\Scripts\\pip.exe')
    subprocess.run([str(pip_path), 'install', '--upgrade', 'pip'], check=True)
    print_success("Pip upgraded")
    
    # Install requirements
    print_info("Installing main requirements...")
    subprocess.run([str(pip_path), 'install', '-r', 'requirements.txt'], check=True)
    print_success("Main requirements installed")
    
    print_info("Installing backend requirements...")
    subprocess.run([str(pip_path), 'install', '-r', 'backend/requirements.txt'], check=True)
    print_success("Backend requirements installed")
    
    # Check .env files
    if not Path('.env').exists():
        print_error(".env file not found. Please create it with your BOT_TOKEN")
    print_success(".env file exists")
    
    print_header("Setup Complete!")
    print_info("To start the application:")
    print("  - On Linux/macOS: bash run.sh")
    print("  - On Windows: run.bat")
    print("  - Or manually: python main.py (in one terminal) and cd backend && uvicorn app.main:app (in another)")

if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        print("\n\nSetup cancelled by user.")
        sys.exit(1)
    except Exception as e:
        print_error(f"Setup failed: {e}")
