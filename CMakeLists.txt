cmake_minimum_required(VERSION 3.16)
project(AllMapEditor LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 98)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS ON)

set(SOURCE_ROOT ${CMAKE_CURRENT_SOURCE_DIR}/source)

file(GLOB_RECURSE APP_SOURCES CONFIGURE_DEPENDS
    ${SOURCE_ROOT}/*.cpp
)

add_executable(allmap-editor ${APP_SOURCES})
target_include_directories(allmap-editor PRIVATE ${SOURCE_ROOT})

if(WIN32)
    # Optional Windows icon/resource
    if(EXISTS ${SOURCE_ROOT}/allmap.rc)
        target_sources(allmap-editor PRIVATE ${SOURCE_ROOT}/allmap.rc)
    endif()
endif()

# Prefer pkg-config on Unix-like platforms
if(UNIX AND NOT APPLE)
    find_package(PkgConfig QUIET)
    if(PkgConfig_FOUND)
        pkg_check_modules(ALLEGRO4 QUIET allegro)
        if(NOT ALLEGRO4_FOUND)
            pkg_check_modules(ALLEGRO4 QUIET allegro4)
        endif()
    endif()
endif()

if(ALLEGRO4_FOUND)
    target_include_directories(allmap-editor PRIVATE ${ALLEGRO4_INCLUDE_DIRS})
    target_link_libraries(allmap-editor PRIVATE ${ALLEGRO4_LIBRARIES})
else()
    list(APPEND CMAKE_MODULE_PATH ${CMAKE_CURRENT_SOURCE_DIR}/cmake)
    find_package(Allegro4 REQUIRED)
    target_link_libraries(allmap-editor PRIVATE Allegro4::allegro)
endif()

set_target_properties(allmap-editor PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin
)
