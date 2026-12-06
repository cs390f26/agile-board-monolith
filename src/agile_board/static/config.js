// Where the pages send API requests.
// This committed copy is for local dev: Flask runs on port 8000 (FLASK_PORT in .env).
// The deploy script uploads a different config.js to the S3 bucket that points at the load balancer.
const API_BASE = "http://localhost:8000";
