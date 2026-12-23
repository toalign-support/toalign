# ToAlign-B privacy notice

ToAlign-B is a remote-assistance client used by our own customers. It is built
from the open-source RustDesk 1.5.5 codebase. This notice explains the data
involved when you install and use ToAlign-B. The Windows installer displays this
notice before installation.

## What is sent and why

- The app is configured to contact our self-hosted rendezvous/relay server at
  `154.194.251.127`. It is not preconfigured to contact RustDesk's public relay,
  advertising services, or analytics providers.
- To let a support agent find and connect to your computer, the client sends a
  device ID, its public key, a peer identifier and the network address/port used
  for the connection to our server. Like other Internet services, our server
  receives the IP address and connection metadata needed to operate the relay.
- The device ID is derived from hardware/system identifiers within the app's
  normal RustDesk protocol. We do not use it for advertising or sell it.
- During a remote-assistance session, screen contents, input events, audio (if
  enabled), clipboard or files are transmitted only as needed for the assistance
  you requested. Session traffic is encrypted by RustDesk's end-to-end protocol
  and relayed through our server; the operator of a support session can see and
  control the remote desktop after you authorize the connection.
- We keep basic server connection logs (such as time, device ID and IP address)
  for operating the service, troubleshooting and security. We do not collect
  marketing profiles, use third-party advertising analytics, or sell personal
  information.

## Your choices

- The app connects to our server as part of providing the remote-assistance
  service. You can stop the app or uninstall it at any time; removing the app
  stops further connections. There is no advertising or optional analytics
  tracking feature to turn off.
- Screen capture and input happen only for a session you authorize under the
  app's connection-confirmation settings. You can close a session or change
  permanent access settings in the app.
- To request access, correction or deletion of server data, or if you have a
  privacy question, contact the ToAlign operator through the maintainer contact
  on this repository or the support channel through which you received the app.

## Security and scope

This public repository covers ToAlign-B, the controlled-side client. It does not
contain our internal ToAlign-A support-agent licensing tooling or its keys. We do
not intentionally collect information from children or use the app for
advertising. The remote-support service is intended for authorized support of
our own customers; do not use it to access devices without permission.

This notice describes data processing for ToAlign-B. If you obtained the app
through an organization, that organization's privacy notice may also apply.
