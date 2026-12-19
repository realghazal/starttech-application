import axios from 'axios';

// The production distribution proxies /api requests to the ALB. A relative
// default keeps the browser on the same origin and avoids environment-specific
// hard-coded domains.
const API_BASE_URL = import.meta.env.VITE_API_BASE_URL || '/api';

export const apiClient = axios.create({
    baseURL: API_BASE_URL,
    withCredentials: true, // Crucial for httpOnly cookies
});
