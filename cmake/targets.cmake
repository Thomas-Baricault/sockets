set(TARGETS)


macro(target_config TYPE)

    if(${TYPE} STREQUAL STATIC)

        set(NAME "${NAME}${STATIC_SUFFIX}")
        set(DEPENDENCIES "${STATIC_DEPENDENCIES}")

    else()

        set(NAME "${NAME}${SHARED_SUFFIX}")
        set(DEPENDENCIES "${SHARED_DEPENDENCIES}")

    endif()


    set(TARGET_NAME "${PREFIX}${NAME}")
    set(ALIAS_NAME "${NAMESPACE}${NAME}")

endmacro()


function(configure_target TYPE)

    target_config(${TYPE})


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


function(install_target TYPE)

    target_config(${TYPE})


    install(
        TARGETS ${TARGET_NAME}
        EXPORT Targets
        ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
        LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
        RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
        INCLUDES DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
    )

endfunction()
