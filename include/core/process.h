#ifndef NETPIDTOP_CORE_PROCESS_H
#define NETPIDTOP_CORE_PROCESS_H

#include "core/common.h"

int process_get_name(pid_t pid, char *name, size_t size);
int process_get_socket_inodes(pid_t pid, uint32_t **inodes, int *count);
void process_match_connections(connection_t *connections, int conn_count);

#endif // NETPIDTOP_CORE_PROCESS_H