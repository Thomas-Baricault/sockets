set(CONFIG_FILE "${OUTPUT_CMAKE_DIR}/${PREFIX}${NAME}Config.cmake")
set(VERSION_FILE "${OUTPUT_CMAKE_DIR}/${PREFIX}${NAME}ConfigVersion.cmake")


include(CMakePackageConfigHelpers)


configure_package_config_file(
    "${CMAKE_DIR}/package.cmake.in"
    "${CONFIG_FILE}"
    INSTALL_DESTINATION "${OUTPUT_CMAKE_DIR}"
)

write_basic_package_version_file(
    "${VERSION_FILE}"
    VERSION "${PROJECT_VERSION}"
    COMPATIBILITY SameMajorVersion
)


install(
    FILES
        "${CONFIG_FILE}"
        "${VERSION_FILE}"
    DESTINATION "${INSTALL_CMAKE_DIR}"
)
