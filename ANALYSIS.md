# Workshop02 Codebase Analysis

## Executive Summary

**Workshop02** is a containerized Angular 20 web application that displays randomized fortune/dove images. It demonstrates a complete modern web application stack including:
- **Frontend**: Angular 20 standalone components (no NgModules)
- **Server**: Caddy v2 reverse proxy serving static SPA assets
- **Deployment**: Multi-stage Docker build + Kubernetes orchestration
- **Images**: 14 fortune-themed GIF images displayed randomly based on user query parameters

**Complexity**: Medium (3-4 hours to fully understand); primarily a deployment/orchestration focus with minimal application logic.

---

## 1. Architecture Overview

### System Design Pattern: SPA + Static File Server

```
┌──────────────────┐
│   Browser        │
│  (User Request)  │
└────────┬─────────┘
         │ HTTP/HTTPS
         ▼
┌──────────────────────────────────────┐
│   Kubernetes Service (LoadBalancer)  │
│   Port: 80 → 3000                    │
└────────┬─────────────────────────────┘
         │
         ▼
┌──────────────────────────────────────┐
│   Caddy v2 (Reverse Proxy)           │
│   Port: 3000                         │
│   Root: /srv/html (static assets)    │
└────────┬─────────────────────────────┘
         │
    ┌────┴─────────┬──────────────────┐
    │              │                  │
    ▼              ▼                  ▼
 /index.html   /images/           /styles.css
 /main.js      /error.html        /polyfills.js
```

### Why This Architecture?

1. **No server-side logic**: Application is purely static after build
2. **SPA routing**: All routes → `index.html` (Caddy's `try_files` directive)
3. **Easy scaling**: Stateless containers can replicate horizontally
4. **Separation of concerns**: Frontend build (Node.js) separate from serving (Caddy Alpine)

---

## 2. Project Structure in Detail

### Frontend Source Code (`src/`)

```
src/
├── main.ts                           # Angular bootstrap entry point
├── index.html                        # HTML shell
├── styles.css                        # Global CSS (body, h1, code, .center-it class)
├── app/
│   ├── app.ts                        # Root component (wraps RouterModule)
│   │   ├── @Component selector: 'app-root'
│   │   ├── template: app.html (router-outlet)
│   │   ├── Instance name: 'dov-bear'
│   │   └── imports: [RouterModule]
│   │
│   ├── app.config.ts                 # Root application configuration
│   │   ├── Router setup: hash-based (#/)
│   │   ├── Global providers:
│   │   │   - provideBrowserGlobalErrorListeners()
│   │   │   - provideZoneChangeDetection({ eventCoalescing: true })
│   │   │   - provideRouter(appRoutes, withHashLocation())
│   │   └── Routes: { path: '', component: Main }, { path: '**', redirectTo: '/' }
│   │
│   ├── app.html                      # Root template
│   │   └── Displays: <h1><code>{{ instanceName }}</code></h1> + <router-outlet>
│   │
│   ├── app.css                       # Root component styles (empty)
│   │
│   ├── utils.ts                      # Fisher-Yates shuffle algorithm
│   │   └── rnd(range = 14, total = 4): number[]
│   │       - Randomly selects 'total' unique numbers from 0 to range-1
│   │       - Used to randomize image display
│   │
│   └── components/
│       └── main/                     # Main page component
│           ├── main.ts
│           │   ├── @Component selector: 'app-main'
│           │   ├── imports: [] (standalone, no dependencies)
│           │   ├── template: main.html
│           │   ├── Property: protected dovs: number[] = []
│           │   ├── Lifecycle: OnInit
│           │   │   - Reads query param 'count' from ActivatedRoute
│           │   │   - Fallback: DEFAULT_COUNT = 4
│           │   │   - Calls: rnd(IMG_COUNT=14, count)
│           │   │   - Stores result in this.dovs
│           │   └── Injection: private activatedRoute = inject(ActivatedRoute)
│           │
│           ├── main.html
│           │   ├── Angular 20 @for loop: @for (d of dovs; track $index)
│           │   └── Renders: <img src="/images/dov{{ d }}.gif">
│           │
│           └── main.css              # Empty (relies on global .center-it class)

└── public/
    └── images/
        ├── dov0.gif through dov13.gif (14 images total)
        └── Used in src/app/components/main.html via dynamic src binding
```

### Key Application Constants

| Constant | Value | Purpose |
|----------|-------|---------|
| `IMG_COUNT` | 14 | Total available fortune images |
| `DEFAULT_COUNT` | 4 | Default images shown if no query param |
| `instanceName` | 'dov-bear' | Instance identifier (hardcoded in App component) |
| Default route | `http://app.com/#/` | Hash-based root |
| Query param | `count=N` | Override image count (e.g., `/#/?count=8`) |

---

## 3. Data Flow

### Page Load Sequence

```
1. Browser requests: http://app.com/#/?count=8
   ↓
2. Caddy resolves to /index.html (SPA fallback via try_files)
   ↓
3. Angular bootstraps (main.ts):
   - bootstrapApplication(App, appConfig)
   ↓
4. App component mounts:
   - Renders <h1><code>dov-bear</code></h1>
   - Activates RouterModule → <router-outlet>
   ↓
5. Router matches route '' → Main component
   ↓
6. Main.ngOnInit():
   - this.activatedRoute.snapshot.queryParams['count'] = '8'
   - parseInt('8') = 8
   - this.dovs = rnd(14, 8) → e.g., [3, 11, 1, 7, 9, 2, 0, 13]
   ↓
7. Template renders:
   @for (d of dovs; track $index) {
     <div class="center-it">
       <img src="/images/dov3.gif">
       <img src="/images/dov11.gif">
       ... (8 images total)
     </div>
   }
   ↓
8. Caddy serves images from /public/images/
   ↓
9. Browser displays 8 random fortune images
```

### State Management

- **No Redux/NgRx**: State is completely local to Main component
- **No HTTP calls**: All data is static (no API backend)
- **No external services**: Only ActivatedRoute from Angular Router
- **Immutable on runtime**: Images shuffled once on component init, never updated

---

## 4. Build & Deployment Pipeline

### Build Process (`npm run build`)

```
Input: src/
  ├── TypeScript files (compiled via @angular/build)
  ├── HTML templates (processed by Angular compiler)
  ├── CSS files (bundled)
  └── public/images/ (copied as-is)
       ↓
       ↓ (webpack + Angular build optimizer)
       ↓
Output: dist/angular/browser/
  ├── index.html (main entry)
  ├── main-[HASH].js (application code, ~200KB gzipped)
  ├── polyfills-[HASH].js (zone.js, rxjs helpers)
  ├── styles-[HASH].css (bundled global + component styles)
  ├── images/dov0.gif ... dov13.gif (14 GIFs)
  └── favicon.ico

Build Budgets (angular.json):
  - Initial JS: max 500kB (warning), 1MB (error)
  - Component styles: max 4kB per component (warning), 8kB (error)
  - Hashing: All assets hashed in production for cache busting
```

### Docker Build (Multi-Stage)

```dockerfile
# Stage 1: Build (Node.js 20-alpine)
FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install -g @angular/cli && npm install
COPY src/ public/ angular.json tsconfig.* ./
RUN ng build
# Output: /app/dist/angular/browser/

# Stage 2: Serve (Caddy 2-alpine, ~5MB)
FROM caddy:2-alpine
ENV CADDY_PORT=3000  # Can be overridden
COPY caddy/Caddyfile /etc/caddy/Caddyfile
COPY --from=builder /app/dist/angular/browser /srv/html
COPY caddy/error.html /srv/html/error.html
EXPOSE 3000
CMD ["caddy", "run", "--config", "/etc/caddy/Caddyfile"]
```

**Size Optimization**: Final image ~50-100MB (Node.js build layer discarded)

### Kubernetes Deployment

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: cadang-deploy
  namespace: cadangns
spec:
  replicas: 3
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxUnavailable: 1  # Only 1 pod can be down
      maxSurge: 1        # Max 1 extra pod during rollout
  selector:
    matchLabels:
      app: workshop02
  template:
    spec:
      containers:
      - name: workshop02
        image: chukmunnlee/cfdsa-fortune:v1
        ports:
        - containerPort: 3000

---
apiVersion: v1
kind: Service
metadata:
  name: cadang-svc
  namespace: cadangns
spec:
  type: LoadBalancer
  selector:
    app: workshop02
  ports:
  - port: 80          # External port
    targetPort: 3000  # Pod port
```

**Availability Guarantee**: Minimum 2 pods always running during updates (3 - maxUnavailable)

---

## 5. Key Technologies & Versions

| Technology | Version | Purpose |
|------------|---------|---------|
| Angular | ^20.3.0 | Frontend framework (latest signal-based) |
| TypeScript | ~5.9.2 | Language (strict mode enabled) |
| RxJS | ~7.8.0 | Reactive utilities |
| Node.js | 20-alpine | Build environment |
| Caddy | 2-alpine | Web server / reverse proxy |
| Kubernetes | 1.33.1 | Container orchestration |
| Karma | ~6.4.0 | Test runner |
| Jasmine | ~5.9.0 | Testing framework |

### Build Budgets (Performance Constraints)

From `angular.json`:
- **Initial JS**: 500kB (warning) / 1MB (error)
- **Component styles**: 4kB (warning) / 8kB (error)
- **Output hashing**: Enabled for production cache busting

---

## 6. Caddy Configuration Analysis

```plaintext
:{$CADDY_PORT:3000} {
  # Logging
  log stderr {
    format console
  }

  # Static file serving
  root * /srv/html
  try_files {path} {path}/index.html =404  # SPA fallback
  file_server

  # Error handling
  handle_errors {
    rewrite * /error.html                  # Custom error page
    templates                              # Caddy template processing
    file_server
  }
}
```

**Key Points**:
- `$CADDY_PORT` environment variable (default 3000)
- `try_files` handles SPA routing (any missing route → index.html)
- `handle_errors` serves custom error page for 4xx/5xx
- No TLS (HTTP only; HTTPS would need cert volume)

---

## 7. Critical Developer Workflows

### Local Development

```bash
# Install dependencies
npm install

# Start dev server (auto-reload on save)
npm start                    # → ng serve
# Opens http://localhost:4200
# Hash routing: http://localhost:4200/#/

# Build for production
npm run build               # → ng build
# Output: dist/angular/browser/

# Watch mode (for incremental builds)
npm run watch              # → ng build --watch --configuration development

# Run tests
npm test                   # → ng test (Karma)
```

### Production Build

```bash
# 1. Build Angular
npm run build

# 2. Build Docker image
docker build -t workshop02:v1 .

# 3. Push to registry
docker push myregistry/workshop02:v1

# 4. Deploy to Kubernetes
kubectl apply -f k8s/ --validate=false

# 5. Monitor rollout
kubectl rollout status deployment/cadang-deploy -n cadangns
```

### Common Debugging Commands

```bash
# Check pod logs
kubectl logs -n cadangns -l app=workshop02

# Describe pod
kubectl describe pod <pod-name> -n cadangns

# Port-forward for local testing
kubectl port-forward -n cadangns svc/cadang-svc 8080:80

# Get LoadBalancer IP
kubectl get svc cadang-svc -n cadangns -o jsonpath='{.status.loadBalancer.ingress[0].ip}'

# Watch pods in real-time
kubectl get pods -n cadangns -w
```

---

## 8. Code Patterns & Conventions

### Angular 20 Standalone Components (No NgModules)

```typescript
// ✓ Correct pattern in this project
@Component({
  selector: 'app-main',
  imports: [],  // Explicit imports array (no NgModule)
  templateUrl: './main.html',
  styleUrl: './main.css',
})
export class Main implements OnInit {
  protected dovs: number[] = []
  private activatedRoute = inject(ActivatedRoute)  // inject() helper, not constructor
  
  ngOnInit(): void {
    const count = parseInt(this.activatedRoute.snapshot.queryParams['count']) || DEFAULT_COUNT
    this.dovs = rnd(IMG_COUNT, count)
  }
}

// ✗ Avoid: Constructor injection (old Angular pattern)
constructor(private route: ActivatedRoute) { }

// ✗ Avoid: NgModule pattern (pre-Angular 20)
@NgModule({ imports: [CommonModule] })
```

### Component Structure

1. **Imports**: Only what's needed (Main component imports nothing)
2. **Selector**: Kebab-case (`app-main`, `app-root`)
3. **Templates**: External files (`templateUrl`, not inline `template`)
4. **Styles**: Separate files (`styleUrl`, supports multiple via array)
5. **Properties**: `protected` for template binding, `private` for internal state
6. **Lifecycle**: `OnInit` for initialization, `track` in `@for` loops

### Template Syntax (Angular 20)

```html
<!-- ✓ Control flow syntax (Angular 20+) -->
@for (d of dovs; track $index) {
  <img src="/images/dov{{ d }}.gif">
}

<!-- ✗ Avoid: *ngFor (old syntax, requires CommonModule) -->
<img *ngFor="let d of dovs" [src]="'/images/dov' + d + '.gif'">
```

### CSS & Styling

```css
/* Global styles (src/styles.css) */
body { width: 100%; height: 100%; }
h1 { font-size: 2.5em; }
code { color: #FF336E; }
.center-it {
  display: flex;
  justify-content: center;
  align-items: center;
}

/* Component styles: separate file per component (main.css, app.css)
   Component styles are scoped to that component's view encapsulation */
```

### Router Configuration (Hash-Based)

```typescript
// src/app/app.config.ts
const appRoutes: Routes = [
  { path: '', component: Main },                 // Root route
  { path: '**', redirectTo: '/', pathMatch: 'full' }  // Catch-all
]

export const appConfig: ApplicationConfig = {
  providers: [
    provideBrowserGlobalErrorListeners(),
    provideZoneChangeDetection({ eventCoalescing: true }),
    provideRouter(appRoutes, withHashLocation())  // Hash-based URLs (#/)
  ]
}

// URLs: http://app.com/#/ or http://app.com/#/?count=8
```

### Utility Function (Fisher-Yates Shuffle)

```typescript
// src/app/utils.ts
export const rnd = (range = 14, total = 4) => {
  const nums = []
  
  // Initialize array: [0, 1, 2, ..., range-1]
  for (let i = 0; i < range; i++) nums.push(i)
  
  // Fisher-Yates shuffle
  for (let i = 0; i < range; i++) {
    const idx = Math.floor(Math.random() * range)
    const t: number = nums[i]
    nums[i] = nums[idx]
    nums[idx] = t
  }
  
  // Return first 'total' elements
  return nums.splice(0, total)
}

// Usage: rnd(14, 4) → e.g., [3, 11, 1, 7]
```

---

## 9. Integration Points & Dependencies

### External Dependencies

| Dependency | Source | Purpose |
|-----------|--------|---------|
| Angular Core | npm (@angular/core) | Dependency injection, decorators |
| Angular Router | npm (@angular/router) | Client-side routing |
| Angular Platform Browser | npm | DOM manipulation |
| RxJS | npm | Reactive operators |
| Zone.js | npm | Change detection |
| Caddy | Docker | HTTP server |
| Kubernetes | External cluster | Orchestration |

### Inter-Component Communication

```
App (Root)
├── Renders: instanceName = 'dov-bear'
└── <router-outlet>
    └── Main (via router)
        ├── Reads: query param 'count' from ActivatedRoute
        ├── Calls: rnd(14, count)
        ├── Renders: @for (d of dovs) → <img src="/images/dov{{ d }}.gif">
        └── Serves images from: /public/images/
```

**No Props/Emit**: Components don't communicate directly (router-based)

### Environment Variables

```dockerfile
# Caddyfile uses: $CADDY_PORT (default 3000)
# Can be overridden:
docker run -e CADDY_PORT=8080 workshop02:v1
```

---

## 10. Performance Characteristics

### Build Time

| Step | Time | Notes |
|------|------|-------|
| npm install | 1-2 min | Caches in node_modules |
| ng build | 2-3 min | Production build with optimization |
| Docker build | 3-5 min | Includes npm install |
| **Total** | **6-10 min** | From clean state |

### Runtime Performance

| Metric | Value | Notes |
|--------|-------|-------|
| Bundle size | ~200KB (gzipped) | Initial JS |
| First contentful paint | <1s | Fast SPA load |
| Time to interactive | <2s | No blocking scripts |
| Image serving | Instant | Static files |
| Container memory | ~10-50MB | Caddy overhead |
| Container CPU | Minimal | No processing |

### Caching Strategy

```
Browser Cache:
- index.html: no-cache (hash-based refresh)
- main-[HASH].js: cache (hash changes on update)
- dov0.gif: cache (immutable)

Caddy Caching:
- No built-in cache headers (could be added)
- Relies on browser and CDN caching
```

---

## 11. Error Handling & Edge Cases

### Handled Cases

1. **Missing query param**: `count` defaults to 4
2. **Invalid count**: `parseInt('abc')` → NaN → uses DEFAULT_COUNT
3. **count > 14**: `rnd(14, 20)` returns only 14 unique images
4. **count = 0**: Returns empty array, no images rendered
5. **404 errors**: Caddy serves `caddy/error.html` via `handle_errors`
6. **Missing images**: Browser displays broken image (GIF not found)

### Unhandled Cases (Potential Bugs)

1. **Negative count**: `rnd(14, -5)` → shuffle loop never runs → empty array
2. **Non-integer count**: `?count=3.5` → `parseInt('3.5')` → 3 (works by accident)
3. **XSS vulnerability**: Template uses `{{ d }}` in src (safe, number only)
4. **Memory leak**: Main component doesn't unsubscribe (no subscriptions, so OK)

---

## 12. Testing Strategy

### Test Infrastructure

```json
{
  "test": "ng test"  // Karma test runner
}
```

### Testing Tools

- **Runner**: Karma (~6.4.0)
- **Framework**: Jasmine (~5.9.0)
- **Browser**: Chrome (Karma default)
- **Coverage**: Karma Coverage (~2.2.0)

### Test Configuration

```typescript
// tsconfig.spec.json
{
  "extends": "./tsconfig.json",
  "compilerOptions": {
    "types": ["jasmine"]
  },
  "include": ["src/**/*.spec.ts"]
}
```

### Example Test Pattern (Not Currently Implemented)

```typescript
// src/app/components/main.spec.ts
describe('Main Component', () => {
  let component: Main
  let fixture: ComponentFixture<Main>

  beforeEach(() => {
    TestBed.configureTestingModule({
      imports: [Main],
      providers: [ActivatedRoute]  // Mock
    })
    fixture = TestBed.createComponent(Main)
    component = fixture.componentInstance
  })

  it('should load with default count=4', () => {
    fixture.detectChanges()
    expect(component.dovs.length).toBe(4)
  })

  it('should use query param count', () => {
    // Mock ActivatedRoute.snapshot.queryParams['count']
    fixture.detectChanges()
    expect(component.dovs.length).toBe(expected)
  })
})
```

---

## 13. Deployment Environments

### Local Development (`npm start`)

```
localhost:4200 (ng serve)
├── Hot module reload
├── Source maps enabled
├── Full error logging
└── Live-reload on save
```

### Docker Local (`docker run`)

```
localhost:3000
├── Simulates production
├── Static assets only
├── No HMR
└── Production build
```

### Kubernetes Production (`kubectl apply`)

```
LoadBalancer IP:80 (external)
├── 3 replicas
├── Rolling update strategy
├── No source maps
└── Optimized bundle
```

---

## 14. File Change Impact Analysis

### If You Modify...

| File | Impact | Rebuild Needed |
|------|--------|-----------------|
| `src/app/components/main.ts` | Component logic | `npm run build` |
| `src/app/components/main.html` | Template rendering | `npm run build` |
| `src/styles.css` | Global styles | `npm run build` |
| `public/images/*.gif` | Fortune images | `npm run build` (copies assets) |
| `caddy/Caddyfile` | Server routing | `docker build` |
| `k8s/deployment.yaml` | Pod config | `kubectl apply` |
| `angular.json` | Build config | Restart `npm start` |
| `package.json` | Dependencies | `npm install` + `npm run build` |

---

## 15. Missing or Incomplete Features

### Currently NOT Implemented

1. **Unit tests**: No `.spec.ts` files
2. **E2E tests**: No test framework configured
3. **Error boundaries**: No fallback UI for errors
4. **Accessibility**: No ARIA labels, alt text for images
5. **Progressive Web App (PWA)**: No service worker, manifest.json
6. **Internationalization (i18n)**: Single language only
7. **Dark mode**: No theme switching
8. **API backend**: Everything is hardcoded/static
9. **Authentication**: No login/security
10. **Analytics**: No tracking or metrics
11. **HTTPS/TLS**: HTTP only

### Potential Improvements

1. Add unit tests (Main, App, utils)
2. Add E2E tests with Cypress/Playwright
3. Implement accessibility (ARIA labels for images)
4. Add error boundary component
5. Implement lazy loading for large GIF files
6. Add service worker for offline support
7. Optimize GIF compression (could save 50-70%)
8. Add dark mode toggle
9. Implement environment-based configuration
10. Add request logging/metrics middleware

---

## 16. Security Considerations

### Current Security Posture

| Aspect | Status | Notes |
|--------|--------|-------|
| XSS Protection | ✓ Safe | Numbers only in templates, no HTML injection |
| CSRF | N/A | No state-changing operations |
| HTTPS | ✗ Missing | HTTP only, no TLS |
| Authentication | ✗ Not needed | Public application |
| Input validation | ✓ Basic | parseInt handles invalid query params |
| Dependency scanning | ✗ Not automated | No security audit process |
| Docker image security | ⚠️ Partial | Alpine base (good), old dependencies (check) |

### Recommendations

1. Add HTTPS in Kubernetes (cert-manager or cloud provider TLS)
2. Enable HTTP/2 and compression in Caddy
3. Add security headers (CSP, X-Frame-Options, etc.)
4. Regular dependency updates (`npm audit`)
5. Scan Docker images (`docker scan`)
6. Add `.gitignore` (dist, node_modules, .env)

---

## 17. Quick Reference: Command Cheat Sheet

```bash
# Development
npm install                  # Install dependencies
npm start                    # Dev server (localhost:4200)
npm run build               # Production build
npm run watch               # Watch mode
npm test                    # Run tests
npm run test -- --no-watch  # Single test run

# Angular CLI
ng generate component name   # Scaffold component
ng generate service name     # Scaffold service
ng build --watch             # Incremental builds

# Docker
docker build -t workshop02:v1 .              # Build image
docker run -p 3000:3000 workshop02:v1        # Run container
docker inspect workshop02:v1                 # Inspect image

# Kubernetes
kubectl apply -f k8s/ --validate=false       # Deploy all
kubectl delete -f k8s/                       # Cleanup
kubectl rollout status deployment/cadang-deploy -n cadangns
kubectl logs -n cadangns -l app=workshop02
kubectl get svc cadang-svc -n cadangns -o jsonpath='{.status.loadBalancer.ingress[0].ip}'
```

---

## 18. Conclusion

**Workshop02** is a well-structured demo project showcasing:
- ✓ Modern Angular 20 patterns (standalone components, signal syntax)
- ✓ Production-ready containerization (multi-stage Docker, Alpine)
- ✓ Kubernetes best practices (rolling updates, namespacing)
- ✓ Clean separation of concerns (build, serve, orchestrate)

**Ideal for learning**:
- Angular 20 fundamentals
- Docker multi-stage builds
- Kubernetes deployment strategies
- SPA static file serving

**Not suitable for**:
- Backend logic
- Database operations
- User authentication
- Real-time features

**Total code**: ~500 lines (mostly config and manifest files)

---

## Appendix: File Manifest

```
Workshop02/
├── .github/
│   └── copilot-instructions.md  # AI agent instructions (NEW)
├── .angular/                     # Angular CLI cache
├── .dockerignore                 # Docker build exclusions
├── caddy/
│   ├── Caddyfile                 # Web server config
│   ├── error.html                # 4xx/5xx error page
│   └── html/                     # Generated build output (in container)
├── dist/                         # Build output (local)
│   └── angular/browser/
├── k8s/
│   ├── namespace.yaml            # Creates cadangns
│   ├── deployment.yaml           # 3 replicas, rolling update
│   └── service.yaml              # LoadBalancer 80→3000
├── node_modules/                 # npm dependencies
├── public/
│   └── images/                   # 14 fortune GIFs (dov0-dov13)
├── src/
│   ├── main.ts                   # Angular bootstrap
│   ├── index.html                # HTML shell
│   ├── styles.css                # Global CSS
│   └── app/
│       ├── app.ts                # Root component
│       ├── app.html              # Root template
│       ├── app.css               # Root styles
│       ├── app.config.ts         # Router config
│       ├── utils.ts              # rnd() function
│       └── components/
│           └── main/
│               ├── main.ts       # Main component
│               ├── main.html     # Main template
│               └── main.css      # Main styles (empty)
├── ANALYSIS.md                   # This file
├── DEPLOY_COMMANDS.md            # Quick deployment reference
├── KUBERNETES_DEPLOY.md          # Detailed K8s guide
├── Dockerfile                    # Multi-stage build
├── README.md                     # Angular CLI defaults
├── angular.json                  # Build configuration
├── package.json                  # Dependencies + scripts
├── tsconfig.json                 # TypeScript config
├── tsconfig.app.json             # App TypeScript config
└── tsconfig.spec.json            # Test TypeScript config
```

---

Generated: November 12, 2025
Analysis Type: Complete Architecture & Implementation Review
