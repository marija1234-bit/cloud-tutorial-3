# Tutorial 3 – Independent activity: a configurable greeting

Goal: change the app, build a **new version** of the image, pass a setting in with an
**environment variable**, and deploy the same change to Vercel.

## 1. Read the message from an environment variable

In `app.py`, replace the `MESSAGE = ...` line with:

```python
MESSAGE = os.environ.get("GREETING", "Hello from Cloud Computing Tutorial 3!")
```

If `GREETING` is not set, the old text is used.

## 2. Add a new route

Add this under the `/api/info` route (above `if __name__ == "__main__":`):

```python
@app.route("/api/hello/<name>")
def hello(name):
    return jsonify({"greeting": f"Hello, {name}!", "running_in": where_am_i()})
```

## 3. Build version 2 and run it with a setting

```bash
docker build -t cloud-tutorial-3:v2 .
docker run --rm --name t3 -p 8080:5000 -e GREETING="Greetings from my container" cloud-tutorial-3:v2
```

Check:

- <http://localhost:8080> shows your greeting
- <http://localhost:8080/api/hello/Ana> returns `{"greeting": "Hello, Ana!", ...}`
- `docker images` lists both `latest` and `v2`

## 4. Deploy the change

1. `git add .` → `git commit -m "Add greeting and hello route"` → `git push`
2. Vercel → your project → **Settings → Environment Variables** → add `GREETING` with your text
3. **Deployments → ⋯ → Redeploy** (a variable added after a deployment needs a redeploy)
4. Open `https://<your-project>.vercel.app/api/hello/YourName`

## Submit

- Your `…vercel.app` link
- Your GitHub repository link
- A screenshot of `docker images` showing the `v2` tag

## Stretch (optional)

- Add `/api/time` that returns only the server time.
- Run two containers from the same image at once: `-p 8080:5000` and `-p 8081:5000`.
  Open both. Why do they show different hostnames?
