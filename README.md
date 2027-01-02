# dropbox-api

An unofficial interface for the Dropbox API. Not affiliated with or endorsed by Dropbox.

The Dropbox API in Swift, generated from Dropbox's own OpenAPI description.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/dropbox-api", branch: "main")`
- `.product(name: "Dropbox", package: "dropbox-api")`
- `.product(name: "Dropbox HTTP Client", package: "dropbox-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Dropbox Test Support", package: "dropbox-api")`

## Start

`Dropbox HTTP Client` sends each call to the host Dropbox gives it, and with it the access token, and where they are given the team member it acts for and the path root. The call that waits for a change, `files.listFolderLongpoll`, goes to its host without them, because Dropbox takes no token there. `swift run --traits Generator "Dropbox Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.

## Products

- `Dropbox` (library)
- `Dropbox HTTP Client` (library)
- `Dropbox Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `DropboxContracts1.Account`

- `deleteProfilePhoto(_:)`: `POST /2/account/delete_profile_photo`
- `getPhoto(_:)`: `POST https://content.dropboxapi.com/2/account/get_photo`
- `setProfilePhoto(_:)`: `POST /2/account/set_profile_photo`

### `DropboxContracts1.Auth.Token`

- `fromOauth1(_:)`: `POST /2/auth/token/from_oauth1`
- `revoke()`: `POST /2/auth/token/revoke`

### `DropboxContracts1.Check`

- `app(_:)`: `POST /2/check/app`
- `user(_:)`: `POST /2/check/user`

### `DropboxContracts1.Contacts`

- `deleteManualContacts()`: `POST /2/contacts/delete_manual_contacts`
- `deleteManualContactsBatch(_:)`: `POST /2/contacts/delete_manual_contacts_batch`

### `DropboxContracts1.FileProperties.Properties`

- `add(_:)`: `POST /2/file_properties/properties/add`
- `overwrite(_:)`: `POST /2/file_properties/properties/overwrite`
- `remove(_:)`: `POST /2/file_properties/properties/remove`
- `search(_:)`: `POST /2/file_properties/properties/search`
- `searchContinue(_:)`: `POST /2/file_properties/properties/search/continue`
- `update(_:)`: `POST /2/file_properties/properties/update`

### `DropboxContracts1.FileProperties.Templates`

- `addForTeam(_:)`: `POST /2/file_properties/templates/add_for_team`
- `addForUser(_:)`: `POST /2/file_properties/templates/add_for_user`
- `getForTeam(_:)`: `POST /2/file_properties/templates/get_for_team`
- `getForUser(_:)`: `POST /2/file_properties/templates/get_for_user`
- `listForTeam()`: `POST /2/file_properties/templates/list_for_team`
- `listForUser()`: `POST /2/file_properties/templates/list_for_user`
- `removeForTeam(_:)`: `POST /2/file_properties/templates/remove_for_team`
- `removeForUser(_:)`: `POST /2/file_properties/templates/remove_for_user`
- `updateForTeam(_:)`: `POST /2/file_properties/templates/update_for_team`
- `updateForUser(_:)`: `POST /2/file_properties/templates/update_for_user`

### `DropboxContracts1.FileRequests`

- `count()`: `POST /2/file_requests/count`
- `create(_:)`: `POST /2/file_requests/create`
- `delete(_:)`: `POST /2/file_requests/delete`
- `deleteAllClosed()`: `POST /2/file_requests/delete_all_closed`
- `get(_:)`: `POST /2/file_requests/get`
- `list()`: `POST /2/file_requests/list`
- `listContinue(_:)`: `POST /2/file_requests/list/continue`
- `listV2(_:)`: `POST /2/file_requests/list_v2`
- `update(_:)`: `POST /2/file_requests/update`

### `DropboxContracts1.Files`

- `copy(_:)`: `POST /2/files/copy`
- `copyBatch(_:)`: `POST /2/files/copy_batch`
- `copyBatchCheck(_:)`: `POST /2/files/copy_batch/check`
- `copyBatchCheckV2(_:)`: `POST /2/files/copy_batch/check_v2`
- `copyBatchV2(_:)`: `POST /2/files/copy_batch_v2`
- `copyV2(_:)`: `POST /2/files/copy_v2`
- `createFolder(_:)`: `POST /2/files/create_folder`
- `createFolderBatch(_:)`: `POST /2/files/create_folder_batch`
- `createFolderBatchCheck(_:)`: `POST /2/files/create_folder_batch/check`
- `createFolderV2(_:)`: `POST /2/files/create_folder_v2`
- `delete(_:)`: `POST /2/files/delete`
- `deleteBatch(_:)`: `POST /2/files/delete_batch`
- `deleteBatchCheck(_:)`: `POST /2/files/delete_batch/check`
- `deleteV2(_:)`: `POST /2/files/delete_v2`
- `download(_:)`: `POST https://content.dropboxapi.com/2/files/download`
- `downloadZip(_:)`: `POST https://content.dropboxapi.com/2/files/download_zip`
- `export(_:)`: `POST https://content.dropboxapi.com/2/files/export`
- `getFileLockBatch(_:)`: `POST /2/files/get_file_lock_batch`
- `getMetadata(_:)`: `POST /2/files/get_metadata`
- `getPreview(_:)`: `POST https://content.dropboxapi.com/2/files/get_preview`
- `getTemporaryLink(_:)`: `POST /2/files/get_temporary_link`
- `getTemporaryUploadLink(_:)`: `POST /2/files/get_temporary_upload_link`
- `getThumbnail(_:)`: `POST https://content.dropboxapi.com/2/files/get_thumbnail`
- `getThumbnailBatch(_:)`: `POST https://content.dropboxapi.com/2/files/get_thumbnail_batch`
- `getThumbnailV2(_:)`: `POST https://content.dropboxapi.com/2/files/get_thumbnail_v2`
- `listFolder(_:)`: `POST /2/files/list_folder`
- `listFolderContinue(_:)`: `POST /2/files/list_folder/continue`
- `listFolderGetLatestCursor(_:)`: `POST /2/files/list_folder/get_latest_cursor`
- `listFolderLongpoll(_:)`: `POST https://notify.dropboxapi.com/2/files/list_folder/longpoll`
- `listRevisions(_:)`: `POST /2/files/list_revisions`
- `lockFileBatch(_:)`: `POST /2/files/lock_file_batch`
- `move(_:)`: `POST /2/files/move`
- `moveBatch(_:)`: `POST /2/files/move_batch`
- `moveBatchCheck(_:)`: `POST /2/files/move_batch/check`
- `moveBatchCheckV2(_:)`: `POST /2/files/move_batch/check_v2`
- `moveBatchV2(_:)`: `POST /2/files/move_batch_v2`
- `moveV2(_:)`: `POST /2/files/move_v2`
- `permanentlyDelete(_:)`: `POST /2/files/permanently_delete`
- `restore(_:)`: `POST /2/files/restore`
- `saveUrl(_:)`: `POST /2/files/save_url`
- `saveUrlCheckJobStatus(_:)`: `POST /2/files/save_url/check_job_status`
- `search(_:)`: `POST /2/files/search`
- `searchContinueV2(_:)`: `POST /2/files/search/continue_v2`
- `searchV2(_:)`: `POST /2/files/search_v2`
- `unlockFileBatch(_:)`: `POST /2/files/unlock_file_batch`
- `upload(_:_:)`: `POST https://content.dropboxapi.com/2/files/upload`

### `DropboxContracts1.Files.Alpha`

- `getMetadata(_:)`: `POST /2/files/alpha/get_metadata`
- `upload(_:_:)`: `POST https://content.dropboxapi.com/2/files/alpha/upload`

### `DropboxContracts1.Files.CopyReference`

- `get(_:)`: `POST /2/files/copy_reference/get`
- `save(_:)`: `POST /2/files/copy_reference/save`

### `DropboxContracts1.Files.Paper`

- `create(_:_:)`: `POST /2/files/paper/create`
- `update(_:_:)`: `POST /2/files/paper/update`

### `DropboxContracts1.Files.Properties`

- `add(_:)`: `POST /2/files/properties/add`
- `overwrite(_:)`: `POST /2/files/properties/overwrite`
- `update(_:)`: `POST /2/files/properties/update`

### `DropboxContracts1.Files.Tags`

- `add(_:)`: `POST /2/files/tags/add`
- `get(_:)`: `POST /2/files/tags/get`
- `remove(_:)`: `POST /2/files/tags/remove`

### `DropboxContracts1.Files.UploadSession`

- `append(_:_:)`: `POST https://content.dropboxapi.com/2/files/upload_session/append`
- `appendBatch(_:_:)`: `POST https://content.dropboxapi.com/2/files/upload_session/append_batch`
- `appendV2(_:_:)`: `POST https://content.dropboxapi.com/2/files/upload_session/append_v2`
- `finish(_:_:)`: `POST https://content.dropboxapi.com/2/files/upload_session/finish`
- `finishBatch(_:)`: `POST /2/files/upload_session/finish_batch`
- `finishBatchCheck(_:)`: `POST /2/files/upload_session/finish_batch/check`
- `finishBatchV2(_:)`: `POST /2/files/upload_session/finish_batch_v2`
- `start(_:_:)`: `POST https://content.dropboxapi.com/2/files/upload_session/start`
- `startBatch(_:)`: `POST /2/files/upload_session/start_batch`

### `DropboxContracts1.Openid`

- `userinfo(_:)`: `POST /2/openid/userinfo`

### `DropboxContracts1.Paper.Docs`

- `archive(_:)`: `POST /2/paper/docs/archive`
- `create(_:_:)`: `POST /2/paper/docs/create`
- `download(_:)`: `POST /2/paper/docs/download`
- `getFolderInfo(_:)`: `POST /2/paper/docs/get_folder_info`
- `getMetadata(_:)`: `POST /2/paper/docs/get_metadata`
- `list(_:)`: `POST /2/paper/docs/list`
- `listContinue(_:)`: `POST /2/paper/docs/list/continue`
- `permanentlyDelete(_:)`: `POST /2/paper/docs/permanently_delete`
- `update(_:_:)`: `POST /2/paper/docs/update`

### `DropboxContracts1.Paper.Docs.FolderUsers`

- `list(_:)`: `POST /2/paper/docs/folder_users/list`
- `listContinue(_:)`: `POST /2/paper/docs/folder_users/list/continue`

### `DropboxContracts1.Paper.Docs.SharingPolicy`

- `get(_:)`: `POST /2/paper/docs/sharing_policy/get`
- `set(_:)`: `POST /2/paper/docs/sharing_policy/set`

### `DropboxContracts1.Paper.Docs.Users`

- `add(_:)`: `POST /2/paper/docs/users/add`
- `list(_:)`: `POST /2/paper/docs/users/list`
- `listContinue(_:)`: `POST /2/paper/docs/users/list/continue`
- `remove(_:)`: `POST /2/paper/docs/users/remove`

### `DropboxContracts1.Paper.Folders`

- `create(_:)`: `POST /2/paper/folders/create`

### `DropboxContracts2.Sharing`

- `addFileMember(_:)`: `POST /2/sharing/add_file_member`
- `addFolderMember(_:)`: `POST /2/sharing/add_folder_member`
- `checkJobStatus(_:)`: `POST /2/sharing/check_job_status`
- `checkRemoveMemberJobStatus(_:)`: `POST /2/sharing/check_remove_member_job_status`
- `checkShareJobStatus(_:)`: `POST /2/sharing/check_share_job_status`
- `createSharedLink(_:)`: `POST /2/sharing/create_shared_link`
- `createSharedLinkWithSettings(_:)`: `POST /2/sharing/create_shared_link_with_settings`
- `getFileMetadata(_:)`: `POST /2/sharing/get_file_metadata`
- `getFileMetadataBatch(_:)`: `POST /2/sharing/get_file_metadata/batch`
- `getFolderMetadata(_:)`: `POST /2/sharing/get_folder_metadata`
- `getSharedLinkFile(_:)`: `POST https://content.dropboxapi.com/2/sharing/get_shared_link_file`
- `getSharedLinkMetadata(_:)`: `POST /2/sharing/get_shared_link_metadata`
- `getSharedLinks(_:)`: `POST /2/sharing/get_shared_links`
- `listFileMembers(_:)`: `POST /2/sharing/list_file_members`
- `listFileMembersBatch(_:)`: `POST /2/sharing/list_file_members/batch`
- `listFileMembersContinue(_:)`: `POST /2/sharing/list_file_members/continue`
- `listFolderMembers(_:)`: `POST /2/sharing/list_folder_members`
- `listFolderMembersContinue(_:)`: `POST /2/sharing/list_folder_members/continue`
- `listFolders(_:)`: `POST /2/sharing/list_folders`
- `listFoldersContinue(_:)`: `POST /2/sharing/list_folders/continue`
- `listMountableFolders(_:)`: `POST /2/sharing/list_mountable_folders`
- `listMountableFoldersContinue(_:)`: `POST /2/sharing/list_mountable_folders/continue`
- `listReceivedFiles(_:)`: `POST /2/sharing/list_received_files`
- `listReceivedFilesContinue(_:)`: `POST /2/sharing/list_received_files/continue`
- `listSharedLinks(_:)`: `POST /2/sharing/list_shared_links`
- `modifySharedLinkSettings(_:)`: `POST /2/sharing/modify_shared_link_settings`
- `mountFolder(_:)`: `POST /2/sharing/mount_folder`
- `relinquishAccess(_:)`: `POST /2/sharing/relinquish_access`
- `relinquishFileMembership(_:)`: `POST /2/sharing/relinquish_file_membership`
- `relinquishFolderMembership(_:)`: `POST /2/sharing/relinquish_folder_membership`
- `removeFileMember2(_:)`: `POST /2/sharing/remove_file_member_2`
- `removeFolderMember(_:)`: `POST /2/sharing/remove_folder_member`
- `revokeSharedLink(_:)`: `POST /2/sharing/revoke_shared_link`
- `setAccessInheritance(_:)`: `POST /2/sharing/set_access_inheritance`
- `shareFolder(_:)`: `POST /2/sharing/share_folder`
- `transferFolder(_:)`: `POST /2/sharing/transfer_folder`
- `unmountFolder(_:)`: `POST /2/sharing/unmount_folder`
- `unshareFile(_:)`: `POST /2/sharing/unshare_file`
- `unshareFolder(_:)`: `POST /2/sharing/unshare_folder`
- `updateFileMember(_:)`: `POST /2/sharing/update_file_member`
- `updateFilePolicy(_:)`: `POST /2/sharing/update_file_policy`
- `updateFolderMember(_:)`: `POST /2/sharing/update_folder_member`
- `updateFolderPolicy(_:)`: `POST /2/sharing/update_folder_policy`

### `DropboxContracts2.Team`

- `getInfo()`: `POST /2/team/get_info`

### `DropboxContracts2.Team.Devices`

- `listMemberDevices(_:)`: `POST /2/team/devices/list_member_devices`
- `listMembersDevices(_:)`: `POST /2/team/devices/list_members_devices`
- `listTeamDevices(_:)`: `POST /2/team/devices/list_team_devices`
- `revokeDeviceSession(_:)`: `POST /2/team/devices/revoke_device_session`
- `revokeDeviceSessionBatch(_:)`: `POST /2/team/devices/revoke_device_session_batch`

### `DropboxContracts2.Team.Features`

- `getValues(_:)`: `POST /2/team/features/get_values`

### `DropboxContracts2.Team.Groups`

- `create(_:)`: `POST /2/team/groups/create`
- `delete(_:)`: `POST /2/team/groups/delete`
- `getInfo(_:)`: `POST /2/team/groups/get_info`
- `list(_:)`: `POST /2/team/groups/list`
- `listContinue(_:)`: `POST /2/team/groups/list/continue`
- `update(_:)`: `POST /2/team/groups/update`

### `DropboxContracts2.Team.Groups.JobStatus`

- `get(_:)`: `POST /2/team/groups/job_status/get`

### `DropboxContracts2.Team.Groups.Members`

- `add(_:)`: `POST /2/team/groups/members/add`
- `list(_:)`: `POST /2/team/groups/members/list`
- `listContinue(_:)`: `POST /2/team/groups/members/list/continue`
- `remove(_:)`: `POST /2/team/groups/members/remove`
- `setAccessType(_:)`: `POST /2/team/groups/members/set_access_type`

### `DropboxContracts2.Team.LegalHolds`

- `createPolicy(_:)`: `POST /2/team/legal_holds/create_policy`
- `getPolicy(_:)`: `POST /2/team/legal_holds/get_policy`
- `listHeldRevisions(_:)`: `POST /2/team/legal_holds/list_held_revisions`
- `listHeldRevisionsContinue(_:)`: `POST /2/team/legal_holds/list_held_revisions_continue`
- `listPolicies(_:)`: `POST /2/team/legal_holds/list_policies`
- `releasePolicy(_:)`: `POST /2/team/legal_holds/release_policy`
- `updatePolicy(_:)`: `POST /2/team/legal_holds/update_policy`

### `DropboxContracts2.Team.LinkedApps`

- `listMemberLinkedApps(_:)`: `POST /2/team/linked_apps/list_member_linked_apps`
- `listMembersLinkedApps(_:)`: `POST /2/team/linked_apps/list_members_linked_apps`
- `listTeamLinkedApps(_:)`: `POST /2/team/linked_apps/list_team_linked_apps`
- `revokeLinkedApp(_:)`: `POST /2/team/linked_apps/revoke_linked_app`
- `revokeLinkedAppBatch(_:)`: `POST /2/team/linked_apps/revoke_linked_app_batch`

### `DropboxContracts2.Team.MemberSpaceLimits`

- `getCustomQuota(_:)`: `POST /2/team/member_space_limits/get_custom_quota`
- `removeCustomQuota(_:)`: `POST /2/team/member_space_limits/remove_custom_quota`
- `setCustomQuota(_:)`: `POST /2/team/member_space_limits/set_custom_quota`

### `DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers`

- `add(_:)`: `POST /2/team/member_space_limits/excluded_users/add`
- `list(_:)`: `POST /2/team/member_space_limits/excluded_users/list`
- `listContinue(_:)`: `POST /2/team/member_space_limits/excluded_users/list/continue`
- `remove(_:)`: `POST /2/team/member_space_limits/excluded_users/remove`

### `DropboxContracts2.Team.Members`

- `add(_:)`: `POST /2/team/members/add`
- `addJobStatusGet(_:)`: `POST /2/team/members/add/job_status/get`
- `addJobStatusGetV2(_:)`: `POST /2/team/members/add/job_status/get_v2`
- `addV2(_:)`: `POST /2/team/members/add_v2`
- `deleteFormerMemberFiles(_:)`: `POST /2/team/members/delete_former_member_files`
- `deleteProfilePhoto(_:)`: `POST /2/team/members/delete_profile_photo`
- `deleteProfilePhotoV2(_:)`: `POST /2/team/members/delete_profile_photo_v2`
- `getAvailableTeamMemberRoles()`: `POST /2/team/members/get_available_team_member_roles`
- `getInfo(_:)`: `POST /2/team/members/get_info`
- `getInfoV2(_:)`: `POST /2/team/members/get_info_v2`
- `list(_:)`: `POST /2/team/members/list`
- `listContinue(_:)`: `POST /2/team/members/list/continue`
- `listContinueV2(_:)`: `POST /2/team/members/list/continue_v2`
- `listV2(_:)`: `POST /2/team/members/list_v2`
- `moveFormerMemberFiles(_:)`: `POST /2/team/members/move_former_member_files`
- `moveFormerMemberFilesJobStatusCheck(_:)`: `POST /2/team/members/move_former_member_files/job_status/check`
- `recover(_:)`: `POST /2/team/members/recover`
- `remove(_:)`: `POST /2/team/members/remove`
- `removeJobStatusGet(_:)`: `POST /2/team/members/remove/job_status/get`
- `sendWelcomeEmail(_:)`: `POST /2/team/members/send_welcome_email`
- `setAdminPermissions(_:)`: `POST /2/team/members/set_admin_permissions`
- `setAdminPermissionsV2(_:)`: `POST /2/team/members/set_admin_permissions_v2`
- `setProfile(_:)`: `POST /2/team/members/set_profile`
- `setProfilePhoto(_:)`: `POST /2/team/members/set_profile_photo`
- `setProfilePhotoV2(_:)`: `POST /2/team/members/set_profile_photo_v2`
- `setProfileV2(_:)`: `POST /2/team/members/set_profile_v2`
- `suspend(_:)`: `POST /2/team/members/suspend`
- `suspendBatch(_:)`: `POST /2/team/members/suspend_batch`
- `suspendBatchJobStatusCheck(_:)`: `POST /2/team/members/suspend_batch/job_status/check`
- `unsuspend(_:)`: `POST /2/team/members/unsuspend`

### `DropboxContracts2.Team.Members.SecondaryEmails`

- `add(_:)`: `POST /2/team/members/secondary_emails/add`
- `delete(_:)`: `POST /2/team/members/secondary_emails/delete`
- `resendVerificationEmails(_:)`: `POST /2/team/members/secondary_emails/resend_verification_emails`

### `DropboxContracts2.Team.Namespaces`

- `list(_:)`: `POST /2/team/namespaces/list`
- `listContinue(_:)`: `POST /2/team/namespaces/list/continue`

### `DropboxContracts2.Team.Properties.Template`

- `add(_:)`: `POST /2/team/properties/template/add`
- `get(_:)`: `POST /2/team/properties/template/get`

### `DropboxContracts2.Team.Reports`

- `getActivity(_:)`: `POST /2/team/reports/get_activity`
- `getDevices(_:)`: `POST /2/team/reports/get_devices`
- `getMembership(_:)`: `POST /2/team/reports/get_membership`
- `getStorage(_:)`: `POST /2/team/reports/get_storage`

### `DropboxContracts2.Team.SharingAllowlist`

- `add(_:)`: `POST /2/team/sharing_allowlist/add`
- `list(_:)`: `POST /2/team/sharing_allowlist/list`
- `listContinue(_:)`: `POST /2/team/sharing_allowlist/list/continue`
- `remove(_:)`: `POST /2/team/sharing_allowlist/remove`

### `DropboxContracts2.Team.TeamFolder`

- `activate(_:)`: `POST /2/team/team_folder/activate`
- `archive(_:)`: `POST /2/team/team_folder/archive`
- `archiveCheck(_:)`: `POST /2/team/team_folder/archive/check`
- `create(_:)`: `POST /2/team/team_folder/create`
- `getInfo(_:)`: `POST /2/team/team_folder/get_info`
- `list(_:)`: `POST /2/team/team_folder/list`
- `listContinue(_:)`: `POST /2/team/team_folder/list/continue`
- `permanentlyDelete(_:)`: `POST /2/team/team_folder/permanently_delete`
- `rename(_:)`: `POST /2/team/team_folder/rename`
- `restore(_:)`: `POST /2/team/team_folder/restore`
- `updateSyncSettings(_:)`: `POST /2/team/team_folder/update_sync_settings`

### `DropboxContracts2.Team.TeamFolder.SpaceLimit`

- `get(_:)`: `POST /2/team/team_folder/space_limit/get`
- `set(_:)`: `POST /2/team/team_folder/space_limit/set`

### `DropboxContracts2.Team.Token`

- `getAuthenticatedAdmin()`: `POST /2/team/token/get_authenticated_admin`

### `DropboxContracts3.TeamLog`

- `getEvents(_:)`: `POST /2/team_log/get_events`
- `getEventsContinue(_:)`: `POST /2/team_log/get_events/continue`

### `DropboxContracts3.Users`

- `getAccount(_:)`: `POST /2/users/get_account`
- `getAccountBatch(_:)`: `POST /2/users/get_account_batch`
- `getCurrentAccount()`: `POST /2/users/get_current_account`
- `getSpaceUsage()`: `POST /2/users/get_space_usage`

### `DropboxContracts3.Users.Features`

- `getValues(_:)`: `POST /2/users/features/get_values`

## Laws

- `Dropbox.API.Laws.reads(_:)`

## Left out

- The 17 operations under `/2/riviera`, which turn a file into text, a transcript or another format. Dropbox marks them as a preview and leaves them out of its `openapi.yaml`; they stand in a file of their own beside it.
- Signing in. The package takes an access token; asking for one, and renewing it with a refresh token, is not in this package.
- What an error carries beside its tags and its words: the value a tag holds, and the seconds after which a refused call may be tried again. An error's `code` is its tags, such as `path/not_found`.
- Sending a file piece by piece from a stream. `files.upload` and the calls of `files.uploadSession` each take their bytes whole, and a download gives them whole.

## Notice

`Tests/Fixtures/openapi.yaml` is Dropbox's own description of its API, 267 operations, copied unchanged from [dropbox/dropbox-api-spec](https://github.com/dropbox/dropbox-api-spec/blob/c6becae09b3a1ef7ffee71f9fe360550c0f2a591/openapi/openapi.yaml). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Dropbox, which neither makes nor endorses it.
