from http.server import ThreadingHTTPServer, SimpleHTTPRequestHandler
from pathlib import Path
import os

root = Path(__file__).resolve().parent
os.chdir(root)

class Handler(SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()

print("PERFECT Console Engineering")
print("http://127.0.0.1:8796")
print("Serving:", root)

ThreadingHTTPServer(("127.0.0.1", 8796), Handler).serve_forever()
