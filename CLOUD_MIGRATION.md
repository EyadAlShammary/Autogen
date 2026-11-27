# Genesys Cloud migration

Desktop Toolkit 1.1 includes an offline notification fixture adapter. The toolkit
has no Genesys Cloud connection, OAuth client, or live interaction controls. An
authorized test organization is needed to qualify a future adapter.

## Platform configuration

- Evaluate native **Auto Answer** for ACD voice and digital traffic, including
  email, with the contact-center owner. Queue and agent settings can each enable
  it. Queue-level changes can reset per-channel overrides. Verify eligible media,
  client restrictions, capacity, alerting tone, and routing policy in the test
  organization. [Genesys Auto Answer](https://help.genesys.cloud/articles/auto-answer-incoming-interactions/)
- Treat a WDE **Inbound Item** as an independent toolkit class. The label alone
  cannot establish that the future Cloud object is a Work Automation workitem.
  Cloud workitems have worktypes, routing state, and distinct permissions, including
  Workitems > Workitem > Accept. Validate the migration with the owner of the
  worktype. [Work Automation](https://help.genesys.cloud/articles/about-work-automation/), [Work with workitems](https://help.genesys.cloud/articles/work-with-workitems/)
- Prefer approved **screen pops** over desktop clipboard lookup when available.
  Architect and inbound scripts can display CRM records. In the ServiceNow
  OpenFrame integration, `popInteractionOnOffer` can open the associated
  record at offer time. An offer-time screen pop is separate from acceptance.
  Confirm the deployed ServiceNow integration and whether to pop before or after
  acceptance. [Screen pop CRM records](https://help.genesys.cloud/57050/), [ServiceNow OpenFrame configuration](https://help.genesys.cloud/articles/create-an-openframe-configuration-in-servicenow/), [Unified Experience from Genesys and ServiceNow](https://help.genesys.cloud/352037/)

## Future adapter

1. Obtain approval for a dedicated test organization, test identities and queues,
   and the necessary user permissions. Create an OAuth authorization-code client
   with PKCE, an approved redirect, and a region selection based on the
   organization's assigned core region. Keep tokens out of toolkit configuration,
   logs, exports, and workflow variables. [OAuth clients](https://help.genesys.cloud/articles/create-an-oauth-client/), [Core regions and login URLs](https://help.genesys.cloud/articles/aws-regions-for-genesys-cloud-deployment/)
2. Use the official API Explorer to check each endpoint's OAuth scopes and user
   permissions. Evaluate only the read operations and notification subscriptions
   needed for the agent's conversations first. Require explicit approval for
   mutation endpoints. Scope and permission checks are both required.
   [Permissions and scopes](https://help.genesys.cloud/articles/permissions-and-scopes-in-the-public-api/), [Determine needed scopes](https://help.genesys.cloud/articles/how-to-determine-needed-scopes/)
3. Use the documented channel creation and subscription API. Check the current
   available topics and schema for the agent's conversations and each media
   family. The mock tests only its own `v2.users.{userId}.conversations`
   and synthetic call-specific topic. Verify production subscription availability,
   payloads, participant and communication IDs, direction, and workitem data in
   the authorized organization. The official SDK documents `GET /api/v2/conversations`
   for the signed-in user’s active conversations and distinct call and email
   endpoints. Use conversation snapshots to confirm state. Keep task management
   separate where the platform uses Work Automation. [Available Topics](https://developer.genesys.cloud/notificationsalerts/notifications/available-topics), [Genesys Notifications SDK reference](https://github.com/MyPureCloud/platform-client-sdk-python/blob/master/build/docs/NotificationsApi.md), [Genesys Conversations SDK reference](https://raw.githubusercontent.com/MyPureCloud/platform-client-sdk-python/master/build/docs/ConversationsApi.md), [Platform API Explorer](https://developer.genesys.cloud/devapps/api-explorer)
4. On notification loss, invalidate pending interaction work. Reconnect with
   bounded backoff and jitter, renew channels before their observed expiration,
   and obey HTTP 429 `Retry-After`. Confirm current regional quotas, socket
   expiry, and subscription limits before deployment. Rebuild state from
   documented snapshots and subscription data. Never replay cached offers as new
   actions. [Genesys Notifications](https://developer.genesys.cloud/notificationsalerts/notifications/), [Organization limits](https://developer.genesys.cloud/organization/organization/limits)
5. Verify simultaneous channels, manual acceptance, remote cancellation, hold,
   transfer, reconnect, expired credentials, deduplication, and out-of-order
   notifications using test agents. Advertise answer or other write capabilities
   only after they pass those checks. Keep workflow definitions independent of
   transport and authentication.

## Offline validation

The current mock scopes messages to the configured agent, ignores heartbeats and
unrelated topics, and rejects ambiguous participants or media. It maps synthetic
alerting and offering events to Incoming and synthetic connected events to
Connected. It rejects duplicate or invalid transitions and ignores delivery after a
disconnect. The mock reports lifecycle events only. Its fixture answer method
records requests in memory and sends no input or network traffic.
