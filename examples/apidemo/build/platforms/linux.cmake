set(APIDEMO_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../source")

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
)

add_executable(apidemo ${APIDEMO_SOURCES})

target_link_libraries(apidemo
    PRIVATE
        OpenDL
        OpenWL
)
