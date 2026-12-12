#ifndef __CCISERVER_H__
#define __CCISERVER_H__

#include "cci.h"

extern int MCCIServerInitialize();
extern MCCIPort MCCICheckAndAcceptConnection();
extern int MCCISendResponseLine();
extern int MCCIIsThereInput();
extern int MCCIReadInputMessage();
extern void MCCICloseConnection(MCCIPort clientPort);
extern void MCCICloseAcceptPort(void);
extern int MCCIGetSocketDescriptor(MCCIPort clientPort);
extern int MCCIReturnListenPortSocketDescriptor(void);
extern int MCCISendAnchorHistory(MCCIPort client, char *url);
extern int MCCIHandleInput(MCCIPort client);
extern int MCCIFormQueryToClient(MCCIPort client, char *actionID, char *query,
				 char *contentType, char *post_data);
extern int MCCISendOutputFile(MCCIPort client, char *contentType,
			      char *fileName);
extern int MCCISendBrowserViewOutput(MCCIPort client, char *url,
				     char *contentType, char *data,
				     int dataLength);
extern int MCCISendEventOutput(MCCIPort client, CCI_events event_type);
extern int MCCISendMouseAnchorOutput(MCCIPort client, char *anchor);

typedef struct {
	MCCIPort client;
	int status;
	char *url;
} cciStat;			/* ejb 03/09/95 */

#endif
