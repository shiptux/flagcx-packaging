# FlagCX Debian Packaging

This directory contains Debian packaging files for FlagCX, enabling the creation of distributable `.deb` packages for both MetaX and NVIDIA hardware backends.

## Package Structure

The packaging creates four separate binary packages:

### Runtime Packages
- **libflagcx-metax**: FlagCX shared library compiled for MetaX hardware with MCCL backend support
- **libflagcx-nvidia**: FlagCX shared library compiled for NVIDIA hardware with NCCL backend support

### Development Packages
- **libflagcx-metax-dev**: Header files and development files for building against libflagcx-metax
- **libflagcx-nvidia-dev**: Header files and development files for building against libflagcx-nvidia

## Building Packages

### Prerequisites

- Docker or Podman (for container-based builds)
- Debian build tools (for native builds): `build-essential`, `debhelper`, `devscripts`, `dpkg-dev`, `fakeroot`
- Access to vendor-specific hardware or container images with appropriate drivers
- **For MetaX builds**:
  - Access to `cr.metax-tech.com` container registry (authentication required)
  - You must login before building:
    ```bash
    docker login --username=YOUR_USERNAME --password=YOUR_PASSWORD cr.metax-tech.com
    ```
  - Contact MetaX for credentials if you don't have access
- **For NVIDIA builds**: Access to `nvcr.io` NVIDIA container registry (publicly accessible, no login required)

### Method 1: Container-Based Build (Recommended)

The easiest way to build packages is using the provided container script, which automatically pulls vendor-specific images and handles all dependencies.

**Quick Start for NVIDIA:**
```bash
# No authentication needed for NVIDIA
./debian/build-in-container.sh nvidia
```

**Quick Start for MetaX:**
```bash
# Step 1: Login to MetaX registry (required)
docker login --username=YOUR_USERNAME --password=YOUR_TOKEN cr.metax-tech.com

# Step 2: Build packages
./debian/build-in-container.sh metax
```

**Build all backends:**
```bash
# Requires MetaX authentication (see above)
./debian/build-in-container.sh all
```

The script will:
1. Automatically pull the required vendor base images:
   - MetaX: `cr.metax-tech.com/public-library/maca-c500:2.23.0.5-ubuntu22.04-x86_64`
   - NVIDIA: `nvcr.io/nvidia/cuda:12.4.1-devel-ubuntu22.04`
2. Install Debian packaging tools on top of the vendor images
3. Build the FlagCX library with the appropriate backend
4. Create the `.deb` packages

Built packages will be available in `debian-packages/metax/` and `debian-packages/nvidia/` directories.

### Method 2: Native Build

If you have the appropriate hardware and build dependencies installed:

```bash
# Install build dependencies
sudo apt-get install build-essential debhelper devscripts dpkg-dev fakeroot

# Build all packages
dpkg-buildpackage -us -uc -b

# The .deb files will be created in the parent directory
ls ../*.deb
```

Note: Native builds require vendor-specific SDKs and hardware drivers to be properly installed.

## Installation

### Installing Runtime Package

For MetaX systems:
```bash
sudo dpkg -i libflagcx-metax_0.1.0-1_amd64.deb
```

For NVIDIA systems:
```bash
sudo dpkg -i libflagcx-nvidia_0.1.0-1_amd64.deb
```

### Installing Development Package

For MetaX development:
```bash
sudo dpkg -i libflagcx-metax_0.1.0-1_amd64.deb
sudo dpkg -i libflagcx-metax-dev_0.1.0-1_amd64.deb
```

For NVIDIA development:
```bash
sudo dpkg -i libflagcx-nvidia_0.1.0-1_amd64.deb
sudo dpkg -i libflagcx-nvidia-dev_0.1.0-1_amd64.deb
```

## Package Contents

### Runtime Packages
- `/usr/lib/libflagcx.so*` - Shared library files

### Development Packages
- `/usr/include/flagcx/common/` - Common header files
- `/usr/include/flagcx/core/` - Core header files

## Building from Source After Installation

After installing the development package, you can compile applications using FlagCX:

```bash
# Link against the library
g++ -o myapp myapp.cpp -lflagcx -I/usr/include/flagcx

# Or with pkg-config (if configured)
g++ -o myapp myapp.cpp $(pkg-config --cflags --libs flagcx)
```

## Uninstallation

```bash
# Remove runtime package
sudo dpkg -r libflagcx-metax
# or
sudo dpkg -r libflagcx-nvidia

# Remove development package
sudo dpkg -r libflagcx-metax-dev
# or
sudo dpkg -r libflagcx-nvidia-dev
```

## Package Maintenance

### Updating the Version

Edit `debian/changelog` and add a new entry:

```bash
dch -v 0.2.0-1 "New upstream release"
```

Or manually edit the file following the Debian changelog format.

### Modifying Package Metadata

- **debian/control**: Package descriptions, dependencies, maintainer info
- **debian/rules**: Build instructions and compilation flags
- **debian/copyright**: License and copyright information

## Debian Package Files

- `control`: Package metadata and dependencies
- `rules`: Build automation script
- `changelog`: Version history
- `copyright`: License information
- `compat`: Debhelper compatibility level
- `source/format`: Source package format
- `build-in-container.sh`: Container-based build script

## Troubleshooting

### Cannot Pull MetaX Image

MetaX container registry requires authentication. If you get errors like:

```
Error response from daemon: unauthorized: authentication required
```

**Solution:**

1. Obtain credentials from MetaX:
   - Visit the MetaX developer portal or contact MetaX support
   - You'll receive a username and temporary access token

2. Login to the registry:
   ```bash
   docker login --username=YOUR_USERNAME --password=YOUR_TOKEN cr.metax-tech.com
   ```

   Example with temporary credentials:
   ```bash
   docker login --username=cr_temp_user --password=eyJ... cr.metax-tech.com
   ```

3. Verify login succeeded:
   ```bash
   docker pull cr.metax-tech.com/public-library/maca-c500:2.23.0.5-ubuntu22.04-x86_64
   ```

4. Then retry the build:
   ```bash
   ./debian/build-in-container.sh metax
   ```

**Note:** Temporary tokens expire after a certain time. If the build fails with authentication errors, you may need to login again with fresh credentials.

### Build Fails with Missing Dependencies

Ensure all build dependencies from `debian/control` are installed:
```bash
sudo apt-get build-dep .
```

### Vendor-Specific Errors

Make sure you're building in the appropriate environment:
- MetaX builds require MetaX SDK and drivers
- NVIDIA builds require CUDA toolkit and drivers

Use the container-based build script to handle these automatically.

### Library Not Found After Installation

Run `ldconfig` to update the library cache:
```bash
sudo ldconfig
```

## License

The packaging files are licensed under Apache License 2.0, matching the FlagCX project license.

## Contributing

When contributing packaging improvements:
1. Test builds for both backends
2. Update this README if adding new features
3. Maintain Debian policy compliance
4. Document any new dependencies

## References

- [Debian New Maintainers' Guide](https://www.debian.org/doc/manuals/maint-guide/)
- [Debian Policy Manual](https://www.debian.org/doc/debian-policy/)
- [FlagCX Project](https://github.com/flagos-ai/FlagCX)
