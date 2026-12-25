set(NAME "sockets")
set(VERSION "1.0.0")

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
