# ── Base image ──────────────────────────────────────────────────
FROM nginx:alpine

# ── Copy site files ─────────────────────────────────────────────
COPY index.html  /usr/share/nginx/html/index.html
COPY images/     /usr/share/nginx/html/images/

# ── Copy nginx config ────────────────────────────────────────────
COPY nginx.conf  /etc/nginx/conf.d/default.conf

# ── Copy .htpasswd (real credential store) ───────────────────────
# Generate with: htpasswd -c .htpasswd student
#                htpasswd    .htpasswd professor
COPY .htpasswd   /etc/nginx/.htpasswd

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
