#!/bin/bash
# Production Deployment Checklist Script

echo "=========================================="
echo "ParkFlex Frontend - Pre-Deployment Checks"
echo "=========================================="
echo ""

# Check 1: Node modules installed
echo "✓ Checking dependencies..."
if [ -d "node_modules" ]; then
    echo "  ✅ node_modules found"
else
    echo "  ❌ node_modules not found - Run 'npm install'"
fi
echo ""

# Check 2: .env file exists
echo "✓ Checking environment configuration..."
if [ -f ".env" ]; then
    echo "  ✅ .env file found"
    grep -q "REACT_APP_API_BASE_URL" .env && echo "  ✅ REACT_APP_API_BASE_URL configured"
    grep -q "REACT_APP_STRIPE_PUBLISHABLE_KEY" .env && echo "  ✅ REACT_APP_STRIPE_PUBLISHABLE_KEY configured"
else
    echo "  ⚠️  .env file not found - Copy from .env.example"
fi
echo ""

# Check 3: Build configuration
echo "✓ Checking build configuration..."
if [ -f "tsconfig.json" ]; then
    echo "  ✅ tsconfig.json found"
fi
if [ -f "package.json" ]; then
    echo "  ✅ package.json found"
fi
echo ""

# Check 4: Key files
echo "✓ Checking key project files..."
[ -f "src/config.ts" ] && echo "  ✅ Config file (src/config.ts)"
[ -f "src/App.tsx" ] && echo "  ✅ App component"
[ -f "src/index.tsx" ] && echo "  ✅ Index entry point"
[ -f ".gitignore" ] && echo "  ✅ .gitignore configured"
echo ""

# Check 5: Documentation
echo "✓ Checking documentation..."
[ -f "DEPLOYMENT.md" ] && echo "  ✅ DEPLOYMENT.md"
[ -f "PRODUCTION_README.md" ] && echo "  ✅ PRODUCTION_README.md"
[ -f "CLEANUP_CHECKLIST.md" ] && echo "  ✅ CLEANUP_CHECKLIST.md"
[ -f "PROJECT_SUMMARY.md" ] && echo "  ✅ PROJECT_SUMMARY.md"
echo ""

# Check 6: Security
echo "✓ Checking security..."
if grep -r "pk_test_" src/ --exclude-dir=node_modules > /dev/null 2>&1; then
    echo "  ❌ WARNING: Found hardcoded test keys in source"
else
    echo "  ✅ No hardcoded keys in source"
fi

if grep -r "http://localhost:3001" src/ --exclude-dir=node_modules > /dev/null 2>&1; then
    echo "  ❌ WARNING: Found hardcoded localhost URLs in source"
else
    echo "  ✅ No hardcoded localhost URLs in source"
fi
echo ""

# Check 7: Build
echo "✓ Ready to build? Verify with:"
echo "  npm run build"
echo ""

echo "=========================================="
echo "Pre-deployment checks complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Review any warnings above"
echo "2. Configure .env file with production values"
echo "3. Run: npm run build"
echo "4. Review: ls -la build/"
echo "5. Deploy the 'build' folder"
echo ""
