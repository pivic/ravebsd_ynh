#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

# RaveBSD requires Node >= 24 (see "engines" in package.json)
nodejs_version=24

# Where Playwright keeps the Chromium it downloads. Kept inside install_dir so that
# the service user can read it and so that it is removed with the app.
playwright_dir="$install_dir/.playwright"

# Install production dependencies, then download Chromium (about 150 MB).
# Must be called after ynh_nodejs_install, from a script that has $install_dir set.
_ravebsd_install_deps() {
    pushd "$install_dir" > /dev/null

    ynh_hide_warnings ynh_exec_as_app env \
        "PATH=$path_with_nodejs:$PATH" \
        npm ci --omit=dev --ignore-scripts

    # Chromium itself. System libraries come from the "apt" resource, so no --with-deps here.
    ynh_hide_warnings ynh_exec_as_app env \
        "PATH=$path_with_nodejs:$PATH" \
        "PLAYWRIGHT_BROWSERS_PATH=$playwright_dir" \
        node_modules/.bin/playwright install chromium \
        || ynh_print_warn "Chromium could not be downloaded. RaveBSD will retry on first start; Z-Library without an account and Anna's Archive need it."

    popd > /dev/null
}

# Create the data layout and give it to the service user.
_ravebsd_prepare_data_dir() {
    mkdir -p "$data_dir/data" "$data_dir/books" "$data_dir/audiobooks" "$data_dir/downloads"
    chown -R "$app:www-data" "$data_dir"
    chmod -R o-rwx "$data_dir"
}
