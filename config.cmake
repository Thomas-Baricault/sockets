set(NAME "sockets")
set(VERSION "1.0.0")

set(BUILD_STATIC ON)
set(BUILD_SHARED ON)
set(BUILD_PYTHON ON)

set(PREFIX "tbaricault_")
set(NAMESPACE "tbaricault::")

set(STATIC_SUFFIX)
set(SHARED_SUFFIX "_shared")
set(PYTHON_SUFFIX "_python")

set(PACKAGES
    OpenSSL
)

set(DEPENDENCIES
    OpenSSL::SSL
    OpenSSL::Crypto
)

if(WIN32)
    list(APPEND DEPENDENCIES ws2_32)
endif()

set(SRC
    Address
    Client
    Runtime
    Socket
    tcp/Client
    tls/Client
    udp/Client
)
