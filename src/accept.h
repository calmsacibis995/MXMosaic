typedef int	ListenAddress;

extern ListenAddress NetServerInitSocket();
extern PortDescriptor *NetServerAccept();
extern int NetRead();
extern int NetServerWrite();
extern int NetCloseConnection();
extern int NetIsThereInput();
extern int NetCloseAcceptPort(int s);
extern int NetIsThereAConnection(int socketFD);
extern int NetGetSocketDescriptor(PortDescriptor *s);

