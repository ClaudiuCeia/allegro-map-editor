include(FindPackageHandleStandardArgs)

set(ALLEGRO4_ROOT "" CACHE PATH "Root directory of Allegro 4")

find_path(ALLEGRO4_INCLUDE_DIR
    NAMES allegro.h
    HINTS
        ${ALLEGRO4_ROOT}
        ${ALLEGRO4_ROOT}/include
)

find_library(ALLEGRO4_LIBRARY
    NAMES alleg allegro
    HINTS
        ${ALLEGRO4_ROOT}
        ${ALLEGRO4_ROOT}/lib
        ${ALLEGRO4_ROOT}/lib64
)

find_package_handle_standard_args(Allegro4
    REQUIRED_VARS ALLEGRO4_LIBRARY ALLEGRO4_INCLUDE_DIR
)

if(Allegro4_FOUND)
    if(NOT TARGET Allegro4::allegro)
        add_library(Allegro4::allegro UNKNOWN IMPORTED)
        set_target_properties(Allegro4::allegro PROPERTIES
            IMPORTED_LOCATION ${ALLEGRO4_LIBRARY}
            INTERFACE_INCLUDE_DIRECTORIES ${ALLEGRO4_INCLUDE_DIR}
        )
    endif()
endif()
