cmake_minimum_required(VERSION 3.20)


include("${CMAKE_CURRENT_SOURCE_DIR}/config.cmake")


project(${NAMESPACE}${NAME}
    VERSION "${VERSION}"
    LANGUAGES CXX
)


include(GNUInstallDirs)


set(CMAKE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/cmake")

set(OUTPUT_DIR "${CMAKE_CURRENT_SOURCE_DIR}/dist")
set(OUTPUT_LIB_DIR "${OUTPUT_DIR}/lib")
set(OUTPUT_BIN_DIR "${OUTPUT_DIR}/bin")
set(OUTPUT_CMAKE_DIR "${OUTPUT_LIB_DIR}/cmake/${PREFIX}${NAME}")
set(OUTPUT_PYTHON_DIR "${OUTPUT_DIST_DIR}/python/tbaricault")
set(INSTALL_CMAKE_DIR "${CMAKE_INSTALL_LIBDIR}/cmake/${PREFIX}${NAME}")

set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${OUTPUT_LIB_DIR})
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${OUTPUT_LIB_DIR})
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${OUTPUT_BIN_DIR})


include("${CMAKE_DIR}/dependencies.cmake")
include("${CMAKE_DIR}/targets.cmake")


list(PREPEND CMAKE_PREFIX_PATH "${CMAKE_INSTALL_PREFIX}")


list(TRANSFORM SRC REPLACE "^(.+)$" "src/\\1.cpp")


if(BUILD_STATIC)

    configure_target(STATIC)
    install_target(STATIC)

endif()


if(BUILD_SHARED OR BUILD_PYTHON)

    configure_target(SHARED)
    install_target(SHARED)

endif()


install(
    DIRECTORY include/
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/tbaricault"
)

install(
    EXPORT Targets
    FILE targets.cmake
    NAMESPACE ${NAMESPACE}
    DESTINATION "${INSTALL_CMAKE_DIR}"
)


include("${CMAKE_DIR}/config.cmake")
