# WM_UMBRA (umbra) — static library only; the CRT model follows the triplet
# (x64-windows -> dynamic CRT, x64-windows-static -> static CRT).
set(VCPKG_LIBRARY_LINKAGE static)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO martona/WM_UMBRA
    REF "v${VERSION}"
    SHA512 d5ee0ce646adb34cf9b0f1b41eacf1b644a97902a2db1f28db75e089c6e0727702aa2e6ff7adbc6038e620acbd87d84dfb6ea9750242f868844651b991dc6fef
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DUMBRA_BUILD_SAMPLE=OFF
        -DUMBRA_INSTALL=ON
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(PACKAGE_NAME umbra CONFIG_PATH lib/cmake/umbra)

# Headers are installed from the release pass only.
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

# MIT overall, with the retained BSD-3-Clause (Anthony Lee Stark) notice.
vcpkg_install_copyright(FILE_LIST
    "${SOURCE_PATH}/LICENSE.md"
    "${SOURCE_PATH}/NOTICE.md"
)
