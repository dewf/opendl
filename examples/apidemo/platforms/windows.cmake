set(APIDEMO_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/source")

set(APIDEMO_SOURCES
    "${APIDEMO_SOURCE_DIR}/main.cpp"
    "${APIDEMO_SOURCE_DIR}/common.h"
    "${APIDEMO_SOURCE_DIR}/common.cpp"
    "${APIDEMO_SOURCE_DIR}/page01.hpp"
    "${APIDEMO_SOURCE_DIR}/page02.hpp"
    "${APIDEMO_SOURCE_DIR}/page03.hpp"
    "${APIDEMO_SOURCE_DIR}/page04.hpp"
    "${APIDEMO_SOURCE_DIR}/page05.hpp"
    "${APIDEMO_SOURCE_DIR}/page06.hpp"
    "${APIDEMO_SOURCE_DIR}/page07.hpp"
    "${APIDEMO_SOURCE_DIR}/page08.hpp"
    "${APIDEMO_SOURCE_DIR}/page09.h"
    "${APIDEMO_SOURCE_DIR}/page09.cpp"
    "${APIDEMO_SOURCE_DIR}/win32/app.manifest"
)

add_executable(apidemo ${APIDEMO_SOURCES})

target_compile_definitions(apidemo PRIVATE
    UNICODE
    _UNICODE
)

target_compile_options(apidemo PRIVATE
    /W3
    /permissive-
)

target_link_libraries(apidemo
    PRIVATE
        OpenDL
        OpenWL
)

set_target_properties(apidemo PROPERTIES
    VS_DEBUGGER_WORKING_DIRECTORY "$<TARGET_FILE_DIR:apidemo>"
)

source_group(TREE "${APIDEMO_SOURCE_DIR}" FILES ${APIDEMO_SOURCES})

add_custom_command(TARGET apidemo POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
        "$<TARGET_FILE:OpenDL>"
        "$<TARGET_FILE:OpenWL>"
        "$<TARGET_FILE_DIR:apidemo>"
    COMMENT "Copying OpenDL and OpenWL DLLs to output directory"
)
