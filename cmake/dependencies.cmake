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
