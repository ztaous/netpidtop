#ifndef NETPIDTOP_UI_UI_H
#define NETPIDTOP_UI_UI_H

#include "core/common.h"

void ui_init(void);
void ui_display_connections(connection_t *connections, int count);
int ui_handle_input(void);
void ui_cleanup(void);

#endif // NETPIDTOP_UI_UI_H