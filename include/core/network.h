#ifndef NETPIDTOP_CORE_NETWORK_H
#define NETPIDTOP_CORE_NETWORK_H

#include "core/common.h"

int network_get_connections(connection_t **connections, int *count);

#endif // NETPIDTOP_CORE_NETWORK_H