import base64
import hashlib
import hmac
import json
import sys
import time
import urllib.error
import urllib.request

AUDIENCE = "https://canton.network.global"
SECRET = b"unsafe"


def b64(data: bytes) -> bytes:
    return base64.urlsafe_b64encode(data).rstrip(b"=")


def token(user: str) -> str:
    header = b64(json.dumps({"alg": "HS256", "typ": "JWT"}).encode())
    payload = b64(json.dumps({"sub": user, "aud": AUDIENCE}).encode())
    sig = b64(hmac.new(SECRET, header + b"." + payload, hashlib.sha256).digest())
    return (header + b"." + payload + b"." + sig).decode()


def call(base: str, tok: str, path: str, data: dict | None = None) -> dict:
    req = urllib.request.Request(
        base + path,
        data=None if data is None else json.dumps(data).encode(),
        headers={"Authorization": "Bearer " + tok, "Content-Type": "application/json"},
        method="GET" if data is None else "POST",
    )
    try:
        with urllib.request.urlopen(req) as resp:
            return json.load(resp)
    except urllib.error.HTTPError as e:
        return {"status": e.code, "body": e.read().decode()[:300]}


def main() -> None:
    user = sys.argv[1] if len(sys.argv) > 1 else "app-user"
    port = sys.argv[2] if len(sys.argv) > 2 else "2903"
    base = f"http://localhost:{port}/api/validator/v0/wallet"
    tok = token(user)
    print("before", json.dumps(call(base, tok, "/balance")))
    print("tap", json.dumps(call(base, tok, "/tap", {"amount": "100.0"})))
    time.sleep(5)
    print("after", json.dumps(call(base, tok, "/balance")))


if __name__ == "__main__":
    main()
