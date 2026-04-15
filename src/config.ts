// Environment Configuration
export const config = {
  api: {
    baseURL: process.env.REACT_APP_API_BASE_URL || 'http://localhost:3001/api',
  },
  stripe: {
    publishableKey: process.env.REACT_APP_STRIPE_PUBLISHABLE_KEY || '',
  },
  map: {
    defaultLat: parseFloat(process.env.REACT_APP_DEFAULT_LAT || '44.6356313'),
    defaultLng: parseFloat(process.env.REACT_APP_DEFAULT_LNG || '-63.5951737'),
  },
};
