# Setup Guide

## Prerequisites

- Docker installed
- GitHub account with permissions to create repositories
- (For MetaX builds) Access to MetaX container registry

## Steps

1. **Create GitHub Repository**
   ```bash
   gh repo create flagcx-packaging --public --description "Debian packaging for FlagCX"
   ```

2. **Configure Secrets** (for MetaX)
   - Go to Settings → Secrets and variables → Actions
   - Add `METAX_REGISTRY_USERNAME` (variable)
   - Add `METAX_REGISTRY_PASSWORD` (secret)

3. **Test Locally**
   ```bash
   git clone https://github.com/FlagOpen/FlagCX.git
   cd FlagCX
   git submodule update --init --recursive
   cp -r ../flagcx-packaging/flagcx/debian .
   ./debian/build-in-container.sh nvidia
   ```

4. **Trigger GitHub Actions**
   - Push changes to trigger automatic build
   - Or use workflow_dispatch for manual builds

## Maintenance

### Update to New FlagCX Version

```bash
cd flagcx-packaging
cd flagcx/debian
dch -v NEW_VERSION-1 "New upstream release"
git commit -am "Update to FlagCX NEW_VERSION"
git push
```

### Add New Backend Support

1. Create new containerfile in upstream
2. Update `debian/control` to add new packages
3. Update `debian/rules` to handle new backend
4. Update GitHub Actions to build new backend
