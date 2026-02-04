# nginx-dev

Windows-ready Nginx dev helper with a custom config and start/stop scripts.

## Quick start

1) Make sure `nginx.exe` exists in one of these locations:
   - `./nginx/nginx.exe` (recommended)
   - `C:\nginx\nginx.exe`
   - `C:\Program Files\nginx\nginx.exe`
   - `C:\Program Files (x86)\nginx\nginx.exe`

2) Update paths in `nginx.dev.conf` if needed:
   - `root   D:/Dreamwork/dist;` -> your static build output
   - `include D:/Dreamwork/nginx-dev/nginx/conf/mime.types;` -> this repo path
   - `proxy_pass http://192.168.1.200:8080;` -> your backend

3) Start Nginx:

```bat
start-nginx.bat
```

Then open `http://localhost:8081`.

4) Stop Nginx:

```bat
stop-nginx.bat
```

## Example

If your front-end build is at `D:/Dreamwork/dist` and your API is at
`http://192.168.1.200:8080`, you can run:

```bat
start-nginx.bat
```

Then visit `http://localhost:8081` and `/api/` will proxy to your backend.

## Notes

- Logs are created under `nginx/logs`.
- The PowerShell scripts start/stop Nginx using `nginx.dev.conf`.
# nginx-dev
