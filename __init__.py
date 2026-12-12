# Makes the sibling `data_layer/` package importable when running from the repo
# (locally: <repo>/data_layer; in Docker it is copied next to `app/`).
import sys
from pathlib import Path

_root = Path(__file__).resolve().parents[2]
if (_root / "data_layer").is_dir() and str(_root) not in sys.path:
    sys.path.insert(0, str(_root))
