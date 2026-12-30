import subprocess
import sys

result = subprocess.run([sys.executable, "-m", "FemlyMusic"])
sys.exit(result.returncode)
