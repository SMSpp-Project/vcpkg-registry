vcpkg_buildpath_length_warning(37)

# get back tar.gz of tag
vcpkg_from_gitlab(
    GITLAB_URL https://gitlab.com
    OUT_SOURCE_PATH SOURCE_PATH
    REPO stochastic-control/StOpt
    REF  v7.1
    SHA512   f494721c1ac5651a6ff088aa8a1707501704158d3fdca5ff2ba305e9ffa164db3d2a1d59fffbf972415a8ed9d5142f99d00b2b1fc0cedad93e82141c232c2f35
    HEAD_REF master
)

vcpkg_configure_cmake(
    SOURCE_PATH ${SOURCE_PATH}
    PREFER_NINJA
    OPTIONS
    -DBUILD_SDDP=OFF
    -DBUILD_DPCUTS=ON
    -DBUILD_PYTHON=ON
    -DBUILD_TEST=OFF
)

vcpkg_install_cmake()
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/doc"  "${CURRENT_PACKAGES_DIR}/debug/doc")
file(INSTALL ${SOURCE_PATH}/LICENCE.txt DESTINATION ${CURRENT_PACKAGES_DIR}/share/${PORT} RENAME copyright)
