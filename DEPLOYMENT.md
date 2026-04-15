# Deployment Guide - ParkFlex Frontend

## Quick Start

### Prerequisites

- Node.js 14+ and npm 6+
- Environment variables configured

### Installation & Build

```bash
# Install dependencies
npm install

# Create production build
npm run build

# Run production server (optional, for testing)
npm start
```

## Environment Configuration

### 1. Create `.env` File

Copy `.env.example` to `.env` and update values for your environment:

```bash
cp .env.example .env
```

### 2. Environment Variables

```env
# API Configuration
REACT_APP_API_BASE_URL=https://your-api-domain.com/api

# Stripe Configuration
REACT_APP_STRIPE_PUBLISHABLE_KEY=pk_live_your_key_here

# Default Location (Halifax, Nova Scotia)
REACT_APP_DEFAULT_LAT=44.6356313
REACT_APP_DEFAULT_LNG=-63.5951737

# Environment
NODE_ENV=production
```

## Production Build Optimization

The project includes multiple optimization techniques:

### Code Splitting

- React Router automatically code-splits routes
- Lazy loading for heavy components

### Tree Shaking

- Unused code is removed during build
- Dependencies are minified

### Assets Optimization

- CSS: Minified and optimized
- JavaScript: Minified and transpiled to ES5
- Images: Use absolute paths with CDN if available

## Deployment Platforms

### Vercel

```bash
# Connect your GitHub repo to Vercel
# Add environment variables in Vercel dashboard
# Deploy is automatic on git push
```

### Netlify

```bash
# Build Command: npm run build
# Publish directory: build
# Add environment variables in Netlify dashboard
```

### AWS S3 + CloudFront

```bash
# Build the application
npm run build

# Upload build folder to S3
aws s3 sync build/ s3://your-bucket-name/

# Create CloudFront distribution for CDN
```

### Docker (for container deployment)

```dockerfile
FROM node:18-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM node:18-alpine
RUN npm install -g serve
WORKDIR /app
COPY --from=builder /app/build ./build
EXPOSE 3000
CMD ["serve", "-s", "build", "-l", "3000"]
```

## Performance Monitoring

- Monitor Core Web Vitals via `reportWebVitals.ts`
- Use browser DevTools to check bundle size
- Enable GZip compression on server

## Security Checklist

✅ Stripe key moved to environment variables
✅ Console logs removed from production code  
✅ No sensitive data hardcoded
✅ CORS properly configured
✅ API endpoints centralized

## Troubleshooting

### Build Fails

```bash
# Clear cache and reinstall
rm -rf node_modules package-lock.json
npm install
npm run build
```

### API Connection Issues

- Verify `REACT_APP_API_BASE_URL` is correct
- Check CORS headers from backend
- Ensure authentication tokens are fresh

### White Screen After Deploy

- Check browser console for errors
- Verify all environment variables are set
- Clear browser cache
- Check that build folder was deployed

## Post-Deployment

1. Run performance audit using Lighthouse
2. Test all critical user flows
3. Monitor error tracking service
4. Set up uptime monitoring
5. Configure CI/CD pipeline

## Build Statistics

The optimized build includes:

- All dependencies properly bundled
- Dynamic imports for routes
- CSS modules for styling isolation
- Sourcemaps disabled in production for security

## Support

For deployment issues, check:

- `.env` file configuration
- Backend API connectivity
- Build logs in CI/CD pipeline
- Browser console errors
