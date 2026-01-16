# FlagCX Debian Packaging Repository

This repository contains Debian packaging configurations and automation for building FlagCX `.deb` packages.

## Repository Structure

```
flagcx-packaging/
├── README.md
├── .github/
│   └── workflows/
│       └── build-flagcx.yml          # GitHub Actions workflow
├── flagcx/
│   └── debian/                       # Debian packaging files
│       ├── control
│       ├── rules
│       ├── changelog
│       ├── copyright
│       ├── build-in-container.sh
│       └── README.md
└── docs/
    └── setup-guide.md
```

## Quick Start

### 1. Create the Repository

```bash
# Create a new repository on GitHub
# Name: flagcx-packaging (or flagos-packaging for all flagOS projects)
# Description: Debian packaging for FlagCX

# Clone locally
git clone https://github.com/YOUR_ORG/flagcx-packaging.git
cd flagcx-packaging

# Copy debian/ directory from this example
mkdir -p flagcx
cp -r /path/to/FlagCX/debian flagcx/

# Copy GitHub Actions workflow
mkdir -p .github/workflows
cp /path/to/.github-packaging-example/workflows/build-flagcx.yml .github/workflows/

# Commit and push
git add .
git commit -m "Initial commit: Add FlagCX Debian packaging"
git push origin main
```

### 2. Configure GitHub Secrets (for MetaX builds)

Go to repository Settings → Secrets and variables → Actions:

**Variables:**
- `METAX_REGISTRY_USERNAME`: Your MetaX registry username (e.g., `cr_temp_user`)

**Secrets:**
- `METAX_REGISTRY_PASSWORD`: Your MetaX registry access token

**Note:** NVIDIA builds don't require authentication.

### 3. Trigger Builds

#### Manual Build (Recommended for releases)

1. Go to Actions tab
2. Click "Build FlagCX Debian Packages"
3. Click "Run workflow"
4. Fill in parameters:
   - **FlagCX version**: Tag, branch, or commit (e.g., `v0.1.0`, `main`)
   - **Build backend**: `all`, `nvidia`, or `metax`
5. Click "Run workflow"

#### Automatic Build (on changes)

Pushes to `flagcx/debian/**` will automatically trigger builds.

### 4. Download Packages

After successful build:
1. Go to the workflow run
2. Scroll to "Artifacts" section
3. Download `flagcx-nvidia-packages` or `flagcx-metax-packages`

### 5. Create Releases

When building from `main` branch with workflow_dispatch, packages are automatically released to GitHub Releases.

## Updating FlagCX Version

When FlagCX releases a new version (e.g., v0.2.0):

1. Update `flagcx/debian/changelog`:
   ```bash
   dch -v 0.2.0-1 "New upstream release"
   ```

2. Commit the change:
   ```bash
   git add flagcx/debian/changelog
   git commit -m "Update to FlagCX 0.2.0"
   git push
   ```

3. Trigger workflow with version `v0.2.0`

## Advantages of This Approach

### ✅ Separation of Concerns
- **FlagCX repository**: Source code development
- **Packaging repository**: Debian packaging and distribution

### ✅ Clean CI/CD
- Only runs when packaging files change
- Fast builds (no source code in repo)
- Clear artifact organization

### ✅ Version Flexibility
- Build any FlagCX version on demand
- Maintain multiple package versions simultaneously
- Easy to backport fixes

### ✅ Professional Structure
- Follows Debian ecosystem best practices
- Similar to official package repositories
- Easy to expand for other flagOS projects

## Comparison: Independent vs Fork

| Aspect | Independent Repo ✅ | Fork ❌ |
|--------|---------------------|---------|
| Repository size | Small (~1 MB) | Large (~100+ MB) |
| Focus | Packaging only | Mixed concerns |
| CI complexity | Simple | Complex (need path filters) |
| Update frequency | On releases | Constantly |
| Branch management | Simple | Need packaging branch |
| Expandability | Easy (add more projects) | Limited to FlagCX |
| Debian tradition | Standard practice | Uncommon |

## Local Development

To test packaging locally:

```bash
# Clone this packaging repo
git clone https://github.com/YOUR_ORG/flagcx-packaging.git
cd flagcx-packaging

# Clone FlagCX source
git clone https://github.com/FlagOpen/FlagCX.git flagcx-source
cd flagcx-source
git submodule update --init --recursive

# Apply packaging
cp -r ../flagcx/debian .

# Build packages
./debian/build-in-container.sh nvidia
```

## Publishing to APT Repository (Optional)

For production deployment, consider setting up an APT repository:

```bash
# Using GitHub Pages
flagcx-packaging/
└── docs/
    └── apt/
        ├── dists/
        │   └── stable/
        │       └── main/
        │           └── binary-amd64/
        └── pool/
            └── main/
                └── f/
                    └── flagcx/
```

Or use services like:
- **packagecloud.io**
- **Cloudsmith**
- **Self-hosted APT with `aptly`**

## Contributing

1. Fork this repository
2. Create feature branch (`git checkout -b feature/improvement`)
3. Test your changes locally
4. Commit with clear message
5. Push and create Pull Request

## Support

- Issues: https://github.com/YOUR_ORG/flagcx-packaging/issues
- FlagCX upstream: https://github.com/FlagOpen/FlagCX

## License

Packaging scripts: Apache 2.0 (same as FlagCX)
