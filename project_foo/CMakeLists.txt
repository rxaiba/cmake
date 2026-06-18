cmake_minimum_required(VERSION 3.16..3.28)
project(foo LANGUAGES CXX)
add_library(foo foo1.h foo1.cpp foo2.cpp foo3.cpp)
add_library(foo::foo ALIAS foo)

include(GNUInstallDirs)

target_include_directories(foo PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
    $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

install(TARGETS foo
    EXPORT fooTargets
    LIBRARY  DESTINATION ${CMAKE_INSTALL_LIBDIR}
    ARCHIVE  DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME  DESTINATION ${CMAKE_INSTALL_BINDIR}
    INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)

install(FILES foo1.h DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})

install(EXPORT fooTargets
    FILE fooTargets.cmake
    NAMESPACE foo::
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/foo
)

include(CMakePackageConfigHelpers)

configure_package_config_file(
    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/fooConfig.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/fooConfig.cmake"
    INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/foo
)

install(FILES
    "${CMAKE_CURRENT_BINARY_DIR}/fooConfig.cmake"
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/foo
)
