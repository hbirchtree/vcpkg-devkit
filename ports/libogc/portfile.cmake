vcpkg_download_distfile(ARCHIVE
    URLS https://github.com/devkitPro/libogc/archive/refs/tags/v3.2.1.tar.gz
    FILENAME ${PORT}.tar.gz
    SHA512 832563dc8e28fed753d37ca3c823abb0cfce6b423af92d4387ff121652439dbfd760967c5c707436926e82b9dcecf3be5cfb4f08dc9c966c92cc7adee1492a60
)

vcpkg_extract_source_archive(
    SOURCE_PATH
    ARCHIVE ${ARCHIVE}
)

file(COPY ${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt DESTINATION ${SOURCE_PATH})
file(COPY ${CMAKE_CURRENT_LIST_DIR}/${PORT}Config.cmake DESTINATION ${SOURCE_PATH})

vcpkg_cmake_configure(
    SOURCE_PATH ${SOURCE_PATH}
)

vcpkg_cmake_install()

file(INSTALL ${SOURCE_PATH}/LICENSE DESTINATION ${CURRENT_PACKAGES_DIR}/share/${PORT} RENAME copyright)
