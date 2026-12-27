# blood

New world of AI programming — a Hello World & HTTP server built with [Blood](https://blood-lang.org) (`anomalyco/blood`), "A stupidly fast language for building anything."

## Live Deployment (Fly.io)

- **App:** https://blood-hello-rifat.fly.dev/
- **Why Blood in the Age of AI:** https://blood-hello-rifat.fly.dev/why-ai
- **JSON Endpoint:** https://blood-hello-rifat.fly.dev/api/hello
- **Health Check:** https://blood-hello-rifat.fly.dev/health

## Run Locally

```bash
blood check
blood test
blood build hello.main -o ./server
PORT=30081 ./server
```

Then open http://localhost:30081 in Google Chrome.

## Deploy to Fly.io

```bash
fly deploy --remote-only
```
