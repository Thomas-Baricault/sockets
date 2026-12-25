cmake_minimum_required(VERSION 3.20)


include("${CMAKE_SOURCE_DIR}/config.cmake")


set(TARGET_PREFIX "tbaricault_")
set(NAMESPACE "tbaricault::")

set(STATIC_SUFFIX)
set(SHARED_SUFFIX "_shared")


project(${NAMESPACE}${NAME}
    VERSION "${VERSION}"
    LANGUAGES CXX
)


include(GNUInstallDirs)
include(CMakePackageConfigHelpers)


set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/lib")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/lib")
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/lib")


list(PREPEND CMAKE_PREFIX_PATH "${CMAKE_INSTALL_PREFIX}")


foreach(PACKAGE ${PACKAGES})
    find_package(${PACKAGE} REQUIRED)
endforeach()


set(STATIC_DEPENDENCIES)
set(SHARED_DEPENDENCIES)

foreach(dependency IN LISTS DEPENDENCIES)
    if(dependency MATCHES "^${NAMESPACE}")
        list(APPEND STATIC_DEPENDENCIES "${dependency}${STATIC_SUFFIX}")
        list(APPEND SHARED_DEPENDENCIES "${dependency}${SHARED_SUFFIX}")
    else()
        list(APPEND STATIC_DEPENDENCIES "${dependency}")
        list(APPEND SHARED_DEPENDENCIES "${dependency}")
    endif()
endforeach()


list(TRANSFORM SRC REPLACE "^(.+)$" "src/\\1.cpp")


set(TARGETS)


function(configure_target TYPE)
    if(${TYPE} STREQUAL STATIC)
        set(NAME "${NAME}${STATIC_SUFFIX}")
        set(DEPENDENCIES "${STATIC_DEPENDENCIES}")
    else()
        set(NAME "${NAME}${SHARED_SUFFIX}")
        set(DEPENDENCIES "${SHARED_DEPENDENCIES}")
    endif()

    set(TARGET_NAME "${TARGET_PREFIX}${NAME}")
    set(ALIAS_NAME "${NAMESPACE}${NAME}")

    set(TMP "${TARGETS}")
    list(APPEND TMP ${TARGET_NAME})
    set(TARGETS "${TMP}" PARENT_SCOPE)

    if(SRC)
        add_library(${TARGET_NAME} ${TYPE} ${SRC})
        set(MODE PUBLIC)

        target_compile_options(${TARGET_NAME}
            PRIVATE
                -Wall
                -Werror
                -Wextra
        )
    else()
        add_library(${TARGET_NAME} INTERFACE)
        set(MODE INTERFACE)
    endif()

    target_include_directories(${TARGET_NAME} ${MODE}
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
    )

    target_compile_features(${TARGET_NAME} ${MODE} cxx_std_23)
    target_link_libraries(${TARGET_NAME} ${MODE} ${DEPENDENCIES})

    set_target_properties(${TARGET_NAME} PROPERTIES
        OUTPUT_NAME ${TARGET_NAME}
        EXPORT_NAME ${NAME}
    )

    add_library(${ALIAS_NAME} ALIAS ${TARGET_NAME})
endfunction()


configure_target(STATIC)
configure_target(SHARED)


set(NAME "${TARGET_PREFIX}${NAME}")


install(
    DIRECTORY include/
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/tbaricault"
)

install(
    TARGETS ${TARGETS}
    EXPORT ${NAME}Targets
    ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
    INCLUDES DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
)

install(
    EXPORT ${NAME}Targets
    FILE targets.cmake
    NAMESPACE ${NAMESPACE}
    DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/${NAME}"
)


configure_package_config_file(
    cmake/config.cmake.in
    "${CMAKE_CURRENT_BINARY_DIR}/${NAME}Config.cmake"
    INSTALL_DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/${NAME}"
)

install(
    FILES "${CMAKE_CURRENT_BINARY_DIR}/${NAME}Config.cmake"
    DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/${NAME}"
)


write_basic_package_version_file(
    "${CMAKE_CURRENT_BINARY_DIR}/${NAME}ConfigVersion.cmake"
    VERSION "${PROJECT_VERSION}"
    COMPATIBILITY SameMajorVersion
)

install(
    FILES "${CMAKE_CURRENT_BINARY_DIR}/${NAME}ConfigVersion.cmake"
    DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/${NAME}"
)
