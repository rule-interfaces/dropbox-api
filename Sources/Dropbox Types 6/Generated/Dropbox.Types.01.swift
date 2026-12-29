public import Dropbox_Types_1
public import Dropbox_Types_2
public import Dropbox_Types_3
public import JSON

extension Dropbox {
    public enum TeamLogEventTypeArg: Hashable, Sendable, JSON.Coded {
        indirect case adminAlertingAlertStateChanged(Dropbox.TeamLogEventTypeArgAdminAlertingAlertStateChanged)
        indirect case adminAlertingChangedAlertConfig(Dropbox.TeamLogEventTypeArgAdminAlertingChangedAlertConfig)
        indirect case adminAlertingTriggeredAlert(Dropbox.TeamLogEventTypeArgAdminAlertingTriggeredAlert)
        indirect case ransomwareRestoreProcessCompleted(Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessCompleted)
        indirect case ransomwareRestoreProcessStarted(Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessStarted)
        indirect case appBlockedByPermissions(Dropbox.TeamLogEventTypeArgAppBlockedByPermissions)
        indirect case appLinkTeam(Dropbox.TeamLogEventTypeArgAppLinkTeam)
        indirect case appLinkUser(Dropbox.TeamLogEventTypeArgAppLinkUser)
        indirect case appUnlinkTeam(Dropbox.TeamLogEventTypeArgAppUnlinkTeam)
        indirect case appUnlinkUser(Dropbox.TeamLogEventTypeArgAppUnlinkUser)
        indirect case integrationConnected(Dropbox.TeamLogEventTypeArgIntegrationConnected)
        indirect case integrationDisconnected(Dropbox.TeamLogEventTypeArgIntegrationDisconnected)
        indirect case fileAddComment(Dropbox.TeamLogEventTypeArgFileAddComment)
        indirect case fileChangeCommentSubscription(Dropbox.TeamLogEventTypeArgFileChangeCommentSubscription)
        indirect case fileDeleteComment(Dropbox.TeamLogEventTypeArgFileDeleteComment)
        indirect case fileEditComment(Dropbox.TeamLogEventTypeArgFileEditComment)
        indirect case fileLikeComment(Dropbox.TeamLogEventTypeArgFileLikeComment)
        indirect case fileResolveComment(Dropbox.TeamLogEventTypeArgFileResolveComment)
        indirect case fileUnlikeComment(Dropbox.TeamLogEventTypeArgFileUnlikeComment)
        indirect case fileUnresolveComment(Dropbox.TeamLogEventTypeArgFileUnresolveComment)
        indirect case dashAddedCommentToStack(Dropbox.TeamLogEventTypeArgDashAddedCommentToStack)
        indirect case dashAddedConnector(Dropbox.TeamLogEventTypeArgDashAddedConnector)
        indirect case dashAddedLinkToStack(Dropbox.TeamLogEventTypeArgDashAddedLinkToStack)
        indirect case dashAddedTeamEmailDomainAllowlist(Dropbox.TeamLogEventTypeArgDashAddedTeamEmailDomainAllowlist)
        indirect case dashAdminAddedOrgWideConnector(Dropbox.TeamLogEventTypeArgDashAdminAddedOrgWideConnector)
        indirect case dashAdminDisabledConnector(Dropbox.TeamLogEventTypeArgDashAdminDisabledConnector)
        indirect case dashAdminEnabledConnector(Dropbox.TeamLogEventTypeArgDashAdminEnabledConnector)
        indirect case dashAdminRemovedOrgWideConnector(Dropbox.TeamLogEventTypeArgDashAdminRemovedOrgWideConnector)
        indirect case dashArchivedStack(Dropbox.TeamLogEventTypeArgDashArchivedStack)
        indirect case dashChangedAudienceOfSharedLinkToStack(Dropbox.TeamLogEventTypeArgDashChangedAudienceOfSharedLinkToStack)
        indirect case dashClonedStack(Dropbox.TeamLogEventTypeArgDashClonedStack)
        indirect case dashConnectorToolsCall(Dropbox.TeamLogEventTypeArgDashConnectorToolsCall)
        indirect case dashCreatedStack(Dropbox.TeamLogEventTypeArgDashCreatedStack)
        indirect case dashDeletedCommentFromStack(Dropbox.TeamLogEventTypeArgDashDeletedCommentFromStack)
        indirect case dashDeletedStack(Dropbox.TeamLogEventTypeArgDashDeletedStack)
        indirect case dashEditedCommentInStack(Dropbox.TeamLogEventTypeArgDashEditedCommentInStack)
        indirect case dashExternalUserOpenedStack(Dropbox.TeamLogEventTypeArgDashExternalUserOpenedStack)
        indirect case dashFirstLaunchedDesktop(Dropbox.TeamLogEventTypeArgDashFirstLaunchedDesktop)
        indirect case dashFirstLaunchedExtension(Dropbox.TeamLogEventTypeArgDashFirstLaunchedExtension)
        indirect case dashFirstLaunchedWebStartPage(Dropbox.TeamLogEventTypeArgDashFirstLaunchedWebStartPage)
        indirect case dashOpenedSharedLinkToStack(Dropbox.TeamLogEventTypeArgDashOpenedSharedLinkToStack)
        indirect case dashOpenedStack(Dropbox.TeamLogEventTypeArgDashOpenedStack)
        indirect case dashPreviewOptOutStatusChanged(Dropbox.TeamLogEventTypeArgDashPreviewOptOutStatusChanged)
        indirect case dashRemovedConnector(Dropbox.TeamLogEventTypeArgDashRemovedConnector)
        indirect case dashRemovedLinkFromStack(Dropbox.TeamLogEventTypeArgDashRemovedLinkFromStack)
        indirect case dashRemovedSharedLinkToStack(Dropbox.TeamLogEventTypeArgDashRemovedSharedLinkToStack)
        indirect case dashRemovedTeamEmailDomainAllowlist(Dropbox.TeamLogEventTypeArgDashRemovedTeamEmailDomainAllowlist)
        indirect case dashRenamedStack(Dropbox.TeamLogEventTypeArgDashRenamedStack)
        indirect case dashSharedLinkToStack(Dropbox.TeamLogEventTypeArgDashSharedLinkToStack)
        indirect case dashUnarchivedStack(Dropbox.TeamLogEventTypeArgDashUnarchivedStack)
        indirect case dashViewedCompanyStack(Dropbox.TeamLogEventTypeArgDashViewedCompanyStack)
        indirect case dashViewedExternalAiActivityReport(Dropbox.TeamLogEventTypeArgDashViewedExternalAiActivityReport)
        indirect case governancePolicyAddFolders(Dropbox.TeamLogEventTypeArgGovernancePolicyAddFolders)
        indirect case governancePolicyAddFolderFailed(Dropbox.TeamLogEventTypeArgGovernancePolicyAddFolderFailed)
        indirect case governancePolicyContentDisposed(Dropbox.TeamLogEventTypeArgGovernancePolicyContentDisposed)
        indirect case governancePolicyCreate(Dropbox.TeamLogEventTypeArgGovernancePolicyCreate)
        indirect case governancePolicyDelete(Dropbox.TeamLogEventTypeArgGovernancePolicyDelete)
        indirect case governancePolicyEditDetails(Dropbox.TeamLogEventTypeArgGovernancePolicyEditDetails)
        indirect case governancePolicyEditDuration(Dropbox.TeamLogEventTypeArgGovernancePolicyEditDuration)
        indirect case governancePolicyExportCreated(Dropbox.TeamLogEventTypeArgGovernancePolicyExportCreated)
        indirect case governancePolicyExportRemoved(Dropbox.TeamLogEventTypeArgGovernancePolicyExportRemoved)
        indirect case governancePolicyRemoveFolders(Dropbox.TeamLogEventTypeArgGovernancePolicyRemoveFolders)
        indirect case governancePolicyReportCreated(Dropbox.TeamLogEventTypeArgGovernancePolicyReportCreated)
        indirect case governancePolicyZipPartDownloaded(Dropbox.TeamLogEventTypeArgGovernancePolicyZipPartDownloaded)
        indirect case legalHoldsActivateAHold(Dropbox.TeamLogEventTypeArgLegalHoldsActivateAHold)
        indirect case legalHoldsAddMembers(Dropbox.TeamLogEventTypeArgLegalHoldsAddMembers)
        indirect case legalHoldsChangeHoldDetails(Dropbox.TeamLogEventTypeArgLegalHoldsChangeHoldDetails)
        indirect case legalHoldsChangeHoldName(Dropbox.TeamLogEventTypeArgLegalHoldsChangeHoldName)
        indirect case legalHoldsExportAHold(Dropbox.TeamLogEventTypeArgLegalHoldsExportAHold)
        indirect case legalHoldsExportCancelled(Dropbox.TeamLogEventTypeArgLegalHoldsExportCancelled)
        indirect case legalHoldsExportDownloaded(Dropbox.TeamLogEventTypeArgLegalHoldsExportDownloaded)
        indirect case legalHoldsExportRemoved(Dropbox.TeamLogEventTypeArgLegalHoldsExportRemoved)
        indirect case legalHoldsReleaseAHold(Dropbox.TeamLogEventTypeArgLegalHoldsReleaseAHold)
        indirect case legalHoldsRemoveMembers(Dropbox.TeamLogEventTypeArgLegalHoldsRemoveMembers)
        indirect case legalHoldsReportAHold(Dropbox.TeamLogEventTypeArgLegalHoldsReportAHold)
        indirect case deviceChangeIpDesktop(Dropbox.TeamLogEventTypeArgDeviceChangeIpDesktop)
        indirect case deviceChangeIpMobile(Dropbox.TeamLogEventTypeArgDeviceChangeIpMobile)
        indirect case deviceChangeIpWeb(Dropbox.TeamLogEventTypeArgDeviceChangeIpWeb)
        indirect case deviceDeleteOnUnlinkFail(Dropbox.TeamLogEventTypeArgDeviceDeleteOnUnlinkFail)
        indirect case deviceDeleteOnUnlinkSuccess(Dropbox.TeamLogEventTypeArgDeviceDeleteOnUnlinkSuccess)
        indirect case deviceLinkFail(Dropbox.TeamLogEventTypeArgDeviceLinkFail)
        indirect case deviceLinkSuccess(Dropbox.TeamLogEventTypeArgDeviceLinkSuccess)
        indirect case deviceManagementDisabled(Dropbox.TeamLogEventTypeArgDeviceManagementDisabled)
        indirect case deviceManagementEnabled(Dropbox.TeamLogEventTypeArgDeviceManagementEnabled)
        indirect case deviceSyncBackupStatusChanged(Dropbox.TeamLogEventTypeArgDeviceSyncBackupStatusChanged)
        indirect case deviceUnlink(Dropbox.TeamLogEventTypeArgDeviceUnlink)
        indirect case dropboxPasswordsExported(Dropbox.TeamLogEventTypeArgDropboxPasswordsExported)
        indirect case dropboxPasswordsNewDeviceEnrolled(Dropbox.TeamLogEventTypeArgDropboxPasswordsNewDeviceEnrolled)
        indirect case emmRefreshAuthToken(Dropbox.TeamLogEventTypeArgEmmRefreshAuthToken)
        indirect case externalDriveBackupEligibilityStatusChecked(Dropbox.TeamLogEventTypeArgExternalDriveBackupEligibilityStatusChecked)
        indirect case externalDriveBackupStatusChanged(Dropbox.TeamLogEventTypeArgExternalDriveBackupStatusChanged)
        indirect case accountCaptureChangeAvailability(Dropbox.TeamLogEventTypeArgAccountCaptureChangeAvailability)
        indirect case accountCaptureMigrateAccount(Dropbox.TeamLogEventTypeArgAccountCaptureMigrateAccount)
        indirect case accountCaptureNotificationEmailsSent(Dropbox.TeamLogEventTypeArgAccountCaptureNotificationEmailsSent)
        indirect case accountCaptureRelinquishAccount(Dropbox.TeamLogEventTypeArgAccountCaptureRelinquishAccount)
        indirect case disabledDomainInvites(Dropbox.TeamLogEventTypeArgDisabledDomainInvites)
        indirect case domainInvitesApproveRequestToJoinTeam(Dropbox.TeamLogEventTypeArgDomainInvitesApproveRequestToJoinTeam)
        indirect case domainInvitesDeclineRequestToJoinTeam(Dropbox.TeamLogEventTypeArgDomainInvitesDeclineRequestToJoinTeam)
        indirect case domainInvitesEmailExistingUsers(Dropbox.TeamLogEventTypeArgDomainInvitesEmailExistingUsers)
        indirect case domainInvitesRequestToJoinTeam(Dropbox.TeamLogEventTypeArgDomainInvitesRequestToJoinTeam)
        indirect case domainInvitesSetInviteNewUserPrefToNo(Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToNo)
        indirect case domainInvitesSetInviteNewUserPrefToYes(Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToYes)
        indirect case domainVerificationAddDomainFail(Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainFail)
        indirect case domainVerificationAddDomainSuccess(Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainSuccess)
        indirect case domainVerificationRemoveDomain(Dropbox.TeamLogEventTypeArgDomainVerificationRemoveDomain)
        indirect case enabledDomainInvites(Dropbox.TeamLogEventTypeArgEnabledDomainInvites)
        indirect case encryptedFolderCancelTeamKeyRotation(Dropbox.TeamLogEventTypeArgEncryptedFolderCancelTeamKeyRotation)
        indirect case encryptedFolderEnrollBackupKey(Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollBackupKey)
        indirect case encryptedFolderEnrollClient(Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollClient)
        indirect case encryptedFolderEnrollTeam(Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollTeam)
        indirect case encryptedFolderFinishTeamUnenrollment(Dropbox.TeamLogEventTypeArgEncryptedFolderFinishTeamUnenrollment)
        indirect case encryptedFolderInitTeamKeyRotation(Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamKeyRotation)
        indirect case encryptedFolderInitTeamUnenrollment(Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamUnenrollment)
        indirect case encryptedFolderRemoveBackupKey(Dropbox.TeamLogEventTypeArgEncryptedFolderRemoveBackupKey)
        indirect case encryptedFolderRotateTeamKey(Dropbox.TeamLogEventTypeArgEncryptedFolderRotateTeamKey)
        indirect case encryptedFolderUnenrollClient(Dropbox.TeamLogEventTypeArgEncryptedFolderUnenrollClient)
        indirect case teamEncryptionKeyActivateKey(Dropbox.TeamLogEventTypeArgTeamEncryptionKeyActivateKey)
        indirect case teamEncryptionKeyCancelKeyDeletion(Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCancelKeyDeletion)
        indirect case teamEncryptionKeyCreateKey(Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCreateKey)
        indirect case teamEncryptionKeyDeactivateKey(Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDeactivateKey)
        indirect case teamEncryptionKeyDeleteKey(Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDeleteKey)
        indirect case teamEncryptionKeyDisableKey(Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDisableKey)
        indirect case teamEncryptionKeyEnableKey(Dropbox.TeamLogEventTypeArgTeamEncryptionKeyEnableKey)
        indirect case teamEncryptionKeyRotateKey(Dropbox.TeamLogEventTypeArgTeamEncryptionKeyRotateKey)
        indirect case teamEncryptionKeyScheduleKeyDeletion(Dropbox.TeamLogEventTypeArgTeamEncryptionKeyScheduleKeyDeletion)
        indirect case applyNamingConvention(Dropbox.TeamLogEventTypeArgApplyNamingConvention)
        indirect case createFolder(Dropbox.TeamLogEventTypeArgCreateFolder)
        indirect case fileAdd(Dropbox.TeamLogEventTypeArgFileAdd)
        indirect case fileAddFromAutomation(Dropbox.TeamLogEventTypeArgFileAddFromAutomation)
        indirect case fileCopy(Dropbox.TeamLogEventTypeArgFileCopy)
        indirect case fileDelete(Dropbox.TeamLogEventTypeArgFileDelete)
        indirect case fileDownload(Dropbox.TeamLogEventTypeArgFileDownload)
        indirect case fileEdit(Dropbox.TeamLogEventTypeArgFileEdit)
        indirect case fileGetCopyReference(Dropbox.TeamLogEventTypeArgFileGetCopyReference)
        indirect case fileLockingLockStatusChanged(Dropbox.TeamLogEventTypeArgFileLockingLockStatusChanged)
        indirect case fileMove(Dropbox.TeamLogEventTypeArgFileMove)
        indirect case filePermanentlyDelete(Dropbox.TeamLogEventTypeArgFilePermanentlyDelete)
        indirect case filePreview(Dropbox.TeamLogEventTypeArgFilePreview)
        indirect case fileRename(Dropbox.TeamLogEventTypeArgFileRename)
        indirect case fileRestore(Dropbox.TeamLogEventTypeArgFileRestore)
        indirect case fileRevert(Dropbox.TeamLogEventTypeArgFileRevert)
        indirect case fileRollbackChanges(Dropbox.TeamLogEventTypeArgFileRollbackChanges)
        indirect case fileSaveCopyReference(Dropbox.TeamLogEventTypeArgFileSaveCopyReference)
        indirect case folderOverviewDescriptionChanged(Dropbox.TeamLogEventTypeArgFolderOverviewDescriptionChanged)
        indirect case folderOverviewItemPinned(Dropbox.TeamLogEventTypeArgFolderOverviewItemPinned)
        indirect case folderOverviewItemUnpinned(Dropbox.TeamLogEventTypeArgFolderOverviewItemUnpinned)
        indirect case mediaHubFileDownloaded(Dropbox.TeamLogEventTypeArgMediaHubFileDownloaded)
        indirect case objectLabelAdded(Dropbox.TeamLogEventTypeArgObjectLabelAdded)
        indirect case objectLabelRemoved(Dropbox.TeamLogEventTypeArgObjectLabelRemoved)
        indirect case objectLabelUpdatedValue(Dropbox.TeamLogEventTypeArgObjectLabelUpdatedValue)
        indirect case organizeFolderWithTidy(Dropbox.TeamLogEventTypeArgOrganizeFolderWithTidy)
        indirect case replayFileDelete(Dropbox.TeamLogEventTypeArgReplayFileDelete)
        indirect case replayFileDownloaded(Dropbox.TeamLogEventTypeArgReplayFileDownloaded)
        indirect case replayTeamProjectCreated(Dropbox.TeamLogEventTypeArgReplayTeamProjectCreated)
        indirect case rewindFolder(Dropbox.TeamLogEventTypeArgRewindFolder)
        indirect case undoNamingConvention(Dropbox.TeamLogEventTypeArgUndoNamingConvention)
        indirect case undoOrganizeFolderWithTidy(Dropbox.TeamLogEventTypeArgUndoOrganizeFolderWithTidy)
        indirect case userTagsAdded(Dropbox.TeamLogEventTypeArgUserTagsAdded)
        indirect case userTagsRemoved(Dropbox.TeamLogEventTypeArgUserTagsRemoved)
        indirect case emailIngestReceiveFile(Dropbox.TeamLogEventTypeArgEmailIngestReceiveFile)
        indirect case fileRequestAutoClose(Dropbox.TeamLogEventTypeArgFileRequestAutoClose)
        indirect case fileRequestChange(Dropbox.TeamLogEventTypeArgFileRequestChange)
        indirect case fileRequestClose(Dropbox.TeamLogEventTypeArgFileRequestClose)
        indirect case fileRequestCreate(Dropbox.TeamLogEventTypeArgFileRequestCreate)
        indirect case fileRequestDelete(Dropbox.TeamLogEventTypeArgFileRequestDelete)
        indirect case fileRequestReceiveFile(Dropbox.TeamLogEventTypeArgFileRequestReceiveFile)
        indirect case groupAddExternalId(Dropbox.TeamLogEventTypeArgGroupAddExternalId)
        indirect case groupAddMember(Dropbox.TeamLogEventTypeArgGroupAddMember)
        indirect case groupChangeExternalId(Dropbox.TeamLogEventTypeArgGroupChangeExternalId)
        indirect case groupChangeManagementType(Dropbox.TeamLogEventTypeArgGroupChangeManagementType)
        indirect case groupChangeMemberRole(Dropbox.TeamLogEventTypeArgGroupChangeMemberRole)
        indirect case groupCreate(Dropbox.TeamLogEventTypeArgGroupCreate)
        indirect case groupDelete(Dropbox.TeamLogEventTypeArgGroupDelete)
        indirect case groupDescriptionUpdated(Dropbox.TeamLogEventTypeArgGroupDescriptionUpdated)
        indirect case groupExternalSharingSettingOverrideChanged(Dropbox.TeamLogEventTypeArgGroupExternalSharingSettingOverrideChanged)
        indirect case groupJoinPolicyUpdated(Dropbox.TeamLogEventTypeArgGroupJoinPolicyUpdated)
        indirect case groupMoved(Dropbox.TeamLogEventTypeArgGroupMoved)
        indirect case groupRemoveExternalId(Dropbox.TeamLogEventTypeArgGroupRemoveExternalId)
        indirect case groupRemoveMember(Dropbox.TeamLogEventTypeArgGroupRemoveMember)
        indirect case groupRename(Dropbox.TeamLogEventTypeArgGroupRename)
        indirect case accountLockOrUnlocked(Dropbox.TeamLogEventTypeArgAccountLockOrUnlocked)
        indirect case emmError(Dropbox.TeamLogEventTypeArgEmmError)
        indirect case guestAdminSignedInViaTrustedTeams(Dropbox.TeamLogEventTypeArgGuestAdminSignedInViaTrustedTeams)
        indirect case guestAdminSignedOutViaTrustedTeams(Dropbox.TeamLogEventTypeArgGuestAdminSignedOutViaTrustedTeams)
        indirect case loginFail(Dropbox.TeamLogEventTypeArgLoginFail)
        indirect case loginSuccess(Dropbox.TeamLogEventTypeArgLoginSuccess)
        indirect case logout(Dropbox.TeamLogEventTypeArgLogout)
        indirect case resellerSupportSessionEnd(Dropbox.TeamLogEventTypeArgResellerSupportSessionEnd)
        indirect case resellerSupportSessionStart(Dropbox.TeamLogEventTypeArgResellerSupportSessionStart)
        indirect case signInAsSessionEnd(Dropbox.TeamLogEventTypeArgSignInAsSessionEnd)
        indirect case signInAsSessionStart(Dropbox.TeamLogEventTypeArgSignInAsSessionStart)
        indirect case ssoError(Dropbox.TeamLogEventTypeArgSsoError)
        indirect case addonAssigned(Dropbox.TeamLogEventTypeArgAddonAssigned)
        indirect case addonRemoved(Dropbox.TeamLogEventTypeArgAddonRemoved)
        indirect case backupAdminInvitationSent(Dropbox.TeamLogEventTypeArgBackupAdminInvitationSent)
        indirect case backupInvitationOpened(Dropbox.TeamLogEventTypeArgBackupInvitationOpened)
        indirect case createTeamInviteLink(Dropbox.TeamLogEventTypeArgCreateTeamInviteLink)
        indirect case deleteTeamInviteLink(Dropbox.TeamLogEventTypeArgDeleteTeamInviteLink)
        indirect case memberAddExternalId(Dropbox.TeamLogEventTypeArgMemberAddExternalId)
        indirect case memberAddName(Dropbox.TeamLogEventTypeArgMemberAddName)
        indirect case memberChangeAdminRole(Dropbox.TeamLogEventTypeArgMemberChangeAdminRole)
        indirect case memberChangeEmail(Dropbox.TeamLogEventTypeArgMemberChangeEmail)
        indirect case memberChangeExternalId(Dropbox.TeamLogEventTypeArgMemberChangeExternalId)
        indirect case memberChangeMembershipType(Dropbox.TeamLogEventTypeArgMemberChangeMembershipType)
        indirect case memberChangeName(Dropbox.TeamLogEventTypeArgMemberChangeName)
        indirect case memberChangeResellerRole(Dropbox.TeamLogEventTypeArgMemberChangeResellerRole)
        indirect case memberChangeStatus(Dropbox.TeamLogEventTypeArgMemberChangeStatus)
        indirect case memberDeleteManualContacts(Dropbox.TeamLogEventTypeArgMemberDeleteManualContacts)
        indirect case memberDeleteProfilePhoto(Dropbox.TeamLogEventTypeArgMemberDeleteProfilePhoto)
        indirect case memberFolderContentsAccessed(Dropbox.TeamLogEventTypeArgMemberFolderContentsAccessed)
        indirect case memberPermanentlyDeleteAccountContents(Dropbox.TeamLogEventTypeArgMemberPermanentlyDeleteAccountContents)
        indirect case memberRemoveExternalId(Dropbox.TeamLogEventTypeArgMemberRemoveExternalId)
        indirect case memberSetProfilePhoto(Dropbox.TeamLogEventTypeArgMemberSetProfilePhoto)
        indirect case memberSpaceLimitsAddCustomQuota(Dropbox.TeamLogEventTypeArgMemberSpaceLimitsAddCustomQuota)
        indirect case memberSpaceLimitsChangeCustomQuota(Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCustomQuota)
        indirect case memberSpaceLimitsChangeStatus(Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeStatus)
        indirect case memberSpaceLimitsRemoveCustomQuota(Dropbox.TeamLogEventTypeArgMemberSpaceLimitsRemoveCustomQuota)
        indirect case memberSuggest(Dropbox.TeamLogEventTypeArgMemberSuggest)
        indirect case memberTransferAccountContents(Dropbox.TeamLogEventTypeArgMemberTransferAccountContents)
        indirect case pendingSecondaryEmailAdded(Dropbox.TeamLogEventTypeArgPendingSecondaryEmailAdded)
        indirect case productAssignedToMember(Dropbox.TeamLogEventTypeArgProductAssignedToMember)
        indirect case productRemovedFromMember(Dropbox.TeamLogEventTypeArgProductRemovedFromMember)
        indirect case secondaryEmailDeleted(Dropbox.TeamLogEventTypeArgSecondaryEmailDeleted)
        indirect case secondaryEmailVerified(Dropbox.TeamLogEventTypeArgSecondaryEmailVerified)
        indirect case secondaryMailsPolicyChanged(Dropbox.TeamLogEventTypeArgSecondaryMailsPolicyChanged)
        indirect case binderAddPage(Dropbox.TeamLogEventTypeArgBinderAddPage)
        indirect case binderAddSection(Dropbox.TeamLogEventTypeArgBinderAddSection)
        indirect case binderRemovePage(Dropbox.TeamLogEventTypeArgBinderRemovePage)
        indirect case binderRemoveSection(Dropbox.TeamLogEventTypeArgBinderRemoveSection)
        indirect case binderRenamePage(Dropbox.TeamLogEventTypeArgBinderRenamePage)
        indirect case binderRenameSection(Dropbox.TeamLogEventTypeArgBinderRenameSection)
        indirect case binderReorderPage(Dropbox.TeamLogEventTypeArgBinderReorderPage)
        indirect case binderReorderSection(Dropbox.TeamLogEventTypeArgBinderReorderSection)
        indirect case paperContentAddMember(Dropbox.TeamLogEventTypeArgPaperContentAddMember)
        indirect case paperContentAddToFolder(Dropbox.TeamLogEventTypeArgPaperContentAddToFolder)
        indirect case paperContentArchive(Dropbox.TeamLogEventTypeArgPaperContentArchive)
        indirect case paperContentCreate(Dropbox.TeamLogEventTypeArgPaperContentCreate)
        indirect case paperContentPermanentlyDelete(Dropbox.TeamLogEventTypeArgPaperContentPermanentlyDelete)
        indirect case paperContentRemoveFromFolder(Dropbox.TeamLogEventTypeArgPaperContentRemoveFromFolder)
        indirect case paperContentRemoveMember(Dropbox.TeamLogEventTypeArgPaperContentRemoveMember)
        indirect case paperContentRename(Dropbox.TeamLogEventTypeArgPaperContentRename)
        indirect case paperContentRestore(Dropbox.TeamLogEventTypeArgPaperContentRestore)
        indirect case paperDocAddComment(Dropbox.TeamLogEventTypeArgPaperDocAddComment)
        indirect case paperDocChangeMemberRole(Dropbox.TeamLogEventTypeArgPaperDocChangeMemberRole)
        indirect case paperDocChangeSharingPolicy(Dropbox.TeamLogEventTypeArgPaperDocChangeSharingPolicy)
        indirect case paperDocChangeSubscription(Dropbox.TeamLogEventTypeArgPaperDocChangeSubscription)
        indirect case paperDocDeleted(Dropbox.TeamLogEventTypeArgPaperDocDeleted)
        indirect case paperDocDeleteComment(Dropbox.TeamLogEventTypeArgPaperDocDeleteComment)
        indirect case paperDocDownload(Dropbox.TeamLogEventTypeArgPaperDocDownload)
        indirect case paperDocEdit(Dropbox.TeamLogEventTypeArgPaperDocEdit)
        indirect case paperDocEditComment(Dropbox.TeamLogEventTypeArgPaperDocEditComment)
        indirect case paperDocFollowed(Dropbox.TeamLogEventTypeArgPaperDocFollowed)
        indirect case paperDocMention(Dropbox.TeamLogEventTypeArgPaperDocMention)
        indirect case paperDocOwnershipChanged(Dropbox.TeamLogEventTypeArgPaperDocOwnershipChanged)
        indirect case paperDocRequestAccess(Dropbox.TeamLogEventTypeArgPaperDocRequestAccess)
        indirect case paperDocResolveComment(Dropbox.TeamLogEventTypeArgPaperDocResolveComment)
        indirect case paperDocRevert(Dropbox.TeamLogEventTypeArgPaperDocRevert)
        indirect case paperDocSlackShare(Dropbox.TeamLogEventTypeArgPaperDocSlackShare)
        indirect case paperDocTeamInvite(Dropbox.TeamLogEventTypeArgPaperDocTeamInvite)
        indirect case paperDocTrashed(Dropbox.TeamLogEventTypeArgPaperDocTrashed)
        indirect case paperDocUnresolveComment(Dropbox.TeamLogEventTypeArgPaperDocUnresolveComment)
        indirect case paperDocUntrashed(Dropbox.TeamLogEventTypeArgPaperDocUntrashed)
        indirect case paperDocView(Dropbox.TeamLogEventTypeArgPaperDocView)
        indirect case paperExternalViewAllow(Dropbox.TeamLogEventTypeArgPaperExternalViewAllow)
        indirect case paperExternalViewDefaultTeam(Dropbox.TeamLogEventTypeArgPaperExternalViewDefaultTeam)
        indirect case paperExternalViewForbid(Dropbox.TeamLogEventTypeArgPaperExternalViewForbid)
        indirect case paperFolderChangeSubscription(Dropbox.TeamLogEventTypeArgPaperFolderChangeSubscription)
        indirect case paperFolderDeleted(Dropbox.TeamLogEventTypeArgPaperFolderDeleted)
        indirect case paperFolderFollowed(Dropbox.TeamLogEventTypeArgPaperFolderFollowed)
        indirect case paperFolderTeamInvite(Dropbox.TeamLogEventTypeArgPaperFolderTeamInvite)
        indirect case paperPublishedLinkChangePermission(Dropbox.TeamLogEventTypeArgPaperPublishedLinkChangePermission)
        indirect case paperPublishedLinkCreate(Dropbox.TeamLogEventTypeArgPaperPublishedLinkCreate)
        indirect case paperPublishedLinkDisabled(Dropbox.TeamLogEventTypeArgPaperPublishedLinkDisabled)
        indirect case paperPublishedLinkView(Dropbox.TeamLogEventTypeArgPaperPublishedLinkView)
        indirect case passwordChange(Dropbox.TeamLogEventTypeArgPasswordChange)
        indirect case passwordReset(Dropbox.TeamLogEventTypeArgPasswordReset)
        indirect case passwordResetAll(Dropbox.TeamLogEventTypeArgPasswordResetAll)
        indirect case protectActionAddCollaborator(Dropbox.TeamLogEventTypeArgProtectActionAddCollaborator)
        indirect case protectActionAddLink(Dropbox.TeamLogEventTypeArgProtectActionAddLink)
        indirect case protectActionDelete(Dropbox.TeamLogEventTypeArgProtectActionDelete)
        indirect case protectActionExport(Dropbox.TeamLogEventTypeArgProtectActionExport)
        indirect case protectActionRemoveCollaborator(Dropbox.TeamLogEventTypeArgProtectActionRemoveCollaborator)
        indirect case protectActionRemoveDomains(Dropbox.TeamLogEventTypeArgProtectActionRemoveDomains)
        indirect case protectActionRemoveLink(Dropbox.TeamLogEventTypeArgProtectActionRemoveLink)
        indirect case protectActionStopSharing(Dropbox.TeamLogEventTypeArgProtectActionStopSharing)
        indirect case protectCustomDataTypeCreated(Dropbox.TeamLogEventTypeArgProtectCustomDataTypeCreated)
        indirect case protectCustomDataTypeDeleted(Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDeleted)
        indirect case protectCustomDataTypeDisabled(Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDisabled)
        indirect case protectCustomDataTypeEnabled(Dropbox.TeamLogEventTypeArgProtectCustomDataTypeEnabled)
        indirect case protectCustomDataTypeModified(Dropbox.TeamLogEventTypeArgProtectCustomDataTypeModified)
        indirect case protectInternalDomainsChanged(Dropbox.TeamLogEventTypeArgProtectInternalDomainsChanged)
        indirect case protectPolicyActivated(Dropbox.TeamLogEventTypeArgProtectPolicyActivated)
        indirect case protectPolicyDeactivated(Dropbox.TeamLogEventTypeArgProtectPolicyDeactivated)
        indirect case protectPolicyScheduled(Dropbox.TeamLogEventTypeArgProtectPolicyScheduled)
        indirect case protectPolicyUpdated(Dropbox.TeamLogEventTypeArgProtectPolicyUpdated)
        indirect case protectReportView(Dropbox.TeamLogEventTypeArgProtectReportView)
        indirect case protectTrustedCollaboratorsListCreated(Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListCreated)
        indirect case protectTrustedCollaboratorsListDeleted(Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListDeleted)
        indirect case protectTrustedCollaboratorsListModified(Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListModified)
        indirect case classificationCreateReport(Dropbox.TeamLogEventTypeArgClassificationCreateReport)
        indirect case classificationCreateReportFail(Dropbox.TeamLogEventTypeArgClassificationCreateReportFail)
        indirect case emmCreateExceptionsReport(Dropbox.TeamLogEventTypeArgEmmCreateExceptionsReport)
        indirect case emmCreateUsageReport(Dropbox.TeamLogEventTypeArgEmmCreateUsageReport)
        indirect case exportMembersReport(Dropbox.TeamLogEventTypeArgExportMembersReport)
        indirect case exportMembersReportFail(Dropbox.TeamLogEventTypeArgExportMembersReportFail)
        indirect case externalSharingCreateReport(Dropbox.TeamLogEventTypeArgExternalSharingCreateReport)
        indirect case externalSharingReportFailed(Dropbox.TeamLogEventTypeArgExternalSharingReportFailed)
        indirect case memberAccessDetailsCreateReport(Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReport)
        indirect case memberAccessDetailsCreateReportFailed(Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReportFailed)
        indirect case noExpirationLinkGenCreateReport(Dropbox.TeamLogEventTypeArgNoExpirationLinkGenCreateReport)
        indirect case noExpirationLinkGenReportFailed(Dropbox.TeamLogEventTypeArgNoExpirationLinkGenReportFailed)
        indirect case noPasswordLinkGenCreateReport(Dropbox.TeamLogEventTypeArgNoPasswordLinkGenCreateReport)
        indirect case noPasswordLinkGenReportFailed(Dropbox.TeamLogEventTypeArgNoPasswordLinkGenReportFailed)
        indirect case noPasswordLinkViewCreateReport(Dropbox.TeamLogEventTypeArgNoPasswordLinkViewCreateReport)
        indirect case noPasswordLinkViewReportFailed(Dropbox.TeamLogEventTypeArgNoPasswordLinkViewReportFailed)
        indirect case outdatedLinkViewCreateReport(Dropbox.TeamLogEventTypeArgOutdatedLinkViewCreateReport)
        indirect case outdatedLinkViewReportFailed(Dropbox.TeamLogEventTypeArgOutdatedLinkViewReportFailed)
        indirect case paperAdminExportStart(Dropbox.TeamLogEventTypeArgPaperAdminExportStart)
        indirect case ransomwareAlertCreateReport(Dropbox.TeamLogEventTypeArgRansomwareAlertCreateReport)
        indirect case ransomwareAlertCreateReportFailed(Dropbox.TeamLogEventTypeArgRansomwareAlertCreateReportFailed)
        indirect case sharedFoldersCreateReport(Dropbox.TeamLogEventTypeArgSharedFoldersCreateReport)
        indirect case sharedFoldersCreateReportFailed(Dropbox.TeamLogEventTypeArgSharedFoldersCreateReportFailed)
        indirect case smartSyncCreateAdminPrivilegeReport(Dropbox.TeamLogEventTypeArgSmartSyncCreateAdminPrivilegeReport)
        indirect case teamActivityCreateReport(Dropbox.TeamLogEventTypeArgTeamActivityCreateReport)
        indirect case teamActivityCreateReportFail(Dropbox.TeamLogEventTypeArgTeamActivityCreateReportFail)
        indirect case teamFoldersCreateReport(Dropbox.TeamLogEventTypeArgTeamFoldersCreateReport)
        indirect case teamFoldersCreateReportFailed(Dropbox.TeamLogEventTypeArgTeamFoldersCreateReportFailed)
        indirect case teamStorageCreateReport(Dropbox.TeamLogEventTypeArgTeamStorageCreateReport)
        indirect case teamStorageCreateReportFailed(Dropbox.TeamLogEventTypeArgTeamStorageCreateReportFailed)
        indirect case collectionShare(Dropbox.TeamLogEventTypeArgCollectionShare)
        indirect case fileTransfersFileAdd(Dropbox.TeamLogEventTypeArgFileTransfersFileAdd)
        indirect case fileTransfersTransferDelete(Dropbox.TeamLogEventTypeArgFileTransfersTransferDelete)
        indirect case fileTransfersTransferDownload(Dropbox.TeamLogEventTypeArgFileTransfersTransferDownload)
        indirect case fileTransfersTransferSend(Dropbox.TeamLogEventTypeArgFileTransfersTransferSend)
        indirect case fileTransfersTransferView(Dropbox.TeamLogEventTypeArgFileTransfersTransferView)
        indirect case mediaHubProjectTeamAdd(Dropbox.TeamLogEventTypeArgMediaHubProjectTeamAdd)
        indirect case mediaHubProjectTeamDelete(Dropbox.TeamLogEventTypeArgMediaHubProjectTeamDelete)
        indirect case mediaHubProjectTeamRoleChanged(Dropbox.TeamLogEventTypeArgMediaHubProjectTeamRoleChanged)
        indirect case mediaHubSharedLinkAudienceChanged(Dropbox.TeamLogEventTypeArgMediaHubSharedLinkAudienceChanged)
        indirect case mediaHubSharedLinkCreated(Dropbox.TeamLogEventTypeArgMediaHubSharedLinkCreated)
        indirect case mediaHubSharedLinkDownloadSettingChanged(Dropbox.TeamLogEventTypeArgMediaHubSharedLinkDownloadSettingChanged)
        indirect case mediaHubSharedLinkRevoked(Dropbox.TeamLogEventTypeArgMediaHubSharedLinkRevoked)
        indirect case noteAclInviteOnly(Dropbox.TeamLogEventTypeArgNoteAclInviteOnly)
        indirect case noteAclLink(Dropbox.TeamLogEventTypeArgNoteAclLink)
        indirect case noteAclTeamLink(Dropbox.TeamLogEventTypeArgNoteAclTeamLink)
        indirect case noteShared(Dropbox.TeamLogEventTypeArgNoteShared)
        indirect case noteShareReceive(Dropbox.TeamLogEventTypeArgNoteShareReceive)
        indirect case openNoteShared(Dropbox.TeamLogEventTypeArgOpenNoteShared)
        indirect case replayFileSharedLinkCreated(Dropbox.TeamLogEventTypeArgReplayFileSharedLinkCreated)
        indirect case replayFileSharedLinkModified(Dropbox.TeamLogEventTypeArgReplayFileSharedLinkModified)
        indirect case replayProjectTeamAdd(Dropbox.TeamLogEventTypeArgReplayProjectTeamAdd)
        indirect case replayProjectTeamDelete(Dropbox.TeamLogEventTypeArgReplayProjectTeamDelete)
        indirect case sendAndTrackFileAdded(Dropbox.TeamLogEventTypeArgSendAndTrackFileAdded)
        indirect case sendAndTrackFileRenamed(Dropbox.TeamLogEventTypeArgSendAndTrackFileRenamed)
        indirect case sendAndTrackFileUpdated(Dropbox.TeamLogEventTypeArgSendAndTrackFileUpdated)
        indirect case sendAndTrackLinkCreated(Dropbox.TeamLogEventTypeArgSendAndTrackLinkCreated)
        indirect case sendAndTrackLinkDeleted(Dropbox.TeamLogEventTypeArgSendAndTrackLinkDeleted)
        indirect case sendAndTrackLinkUpdated(Dropbox.TeamLogEventTypeArgSendAndTrackLinkUpdated)
        indirect case sendAndTrackLinkViewed(Dropbox.TeamLogEventTypeArgSendAndTrackLinkViewed)
        indirect case sendAndTrackRemovedFileAndAssociatedLinks(Dropbox.TeamLogEventTypeArgSendAndTrackRemovedFileAndAssociatedLinks)
        indirect case sfAddGroup(Dropbox.TeamLogEventTypeArgSfAddGroup)
        indirect case sfAllowNonMembersToViewSharedLinks(Dropbox.TeamLogEventTypeArgSfAllowNonMembersToViewSharedLinks)
        indirect case sfExternalInviteWarn(Dropbox.TeamLogEventTypeArgSfExternalInviteWarn)
        indirect case sfFbInvite(Dropbox.TeamLogEventTypeArgSfFbInvite)
        indirect case sfFbInviteChangeRole(Dropbox.TeamLogEventTypeArgSfFbInviteChangeRole)
        indirect case sfFbUninvite(Dropbox.TeamLogEventTypeArgSfFbUninvite)
        indirect case sfInviteGroup(Dropbox.TeamLogEventTypeArgSfInviteGroup)
        indirect case sfTeamGrantAccess(Dropbox.TeamLogEventTypeArgSfTeamGrantAccess)
        indirect case sfTeamInvite(Dropbox.TeamLogEventTypeArgSfTeamInvite)
        indirect case sfTeamInviteChangeRole(Dropbox.TeamLogEventTypeArgSfTeamInviteChangeRole)
        indirect case sfTeamJoin(Dropbox.TeamLogEventTypeArgSfTeamJoin)
        indirect case sfTeamJoinFromOobLink(Dropbox.TeamLogEventTypeArgSfTeamJoinFromOobLink)
        indirect case sfTeamUninvite(Dropbox.TeamLogEventTypeArgSfTeamUninvite)
        indirect case sharedContentAddInvitees(Dropbox.TeamLogEventTypeArgSharedContentAddInvitees)
        indirect case sharedContentAddLinkExpiry(Dropbox.TeamLogEventTypeArgSharedContentAddLinkExpiry)
        indirect case sharedContentAddLinkPassword(Dropbox.TeamLogEventTypeArgSharedContentAddLinkPassword)
        indirect case sharedContentAddMember(Dropbox.TeamLogEventTypeArgSharedContentAddMember)
        indirect case sharedContentChangeDownloadsPolicy(Dropbox.TeamLogEventTypeArgSharedContentChangeDownloadsPolicy)
        indirect case sharedContentChangeInviteeRole(Dropbox.TeamLogEventTypeArgSharedContentChangeInviteeRole)
        indirect case sharedContentChangeLinkAudience(Dropbox.TeamLogEventTypeArgSharedContentChangeLinkAudience)
        indirect case sharedContentChangeLinkExpiry(Dropbox.TeamLogEventTypeArgSharedContentChangeLinkExpiry)
        indirect case sharedContentChangeLinkPassword(Dropbox.TeamLogEventTypeArgSharedContentChangeLinkPassword)
        indirect case sharedContentChangeMemberRole(Dropbox.TeamLogEventTypeArgSharedContentChangeMemberRole)
        indirect case sharedContentChangeViewerInfoPolicy(Dropbox.TeamLogEventTypeArgSharedContentChangeViewerInfoPolicy)
        indirect case sharedContentClaimInvitation(Dropbox.TeamLogEventTypeArgSharedContentClaimInvitation)
        indirect case sharedContentCopy(Dropbox.TeamLogEventTypeArgSharedContentCopy)
        indirect case sharedContentDownload(Dropbox.TeamLogEventTypeArgSharedContentDownload)
        indirect case sharedContentRelinquishMembership(Dropbox.TeamLogEventTypeArgSharedContentRelinquishMembership)
        indirect case sharedContentRemoveInvitees(Dropbox.TeamLogEventTypeArgSharedContentRemoveInvitees)
        indirect case sharedContentRemoveLinkExpiry(Dropbox.TeamLogEventTypeArgSharedContentRemoveLinkExpiry)
        indirect case sharedContentRemoveLinkPassword(Dropbox.TeamLogEventTypeArgSharedContentRemoveLinkPassword)
        indirect case sharedContentRemoveMember(Dropbox.TeamLogEventTypeArgSharedContentRemoveMember)
        indirect case sharedContentRequestAccess(Dropbox.TeamLogEventTypeArgSharedContentRequestAccess)
        indirect case sharedContentRestoreInvitees(Dropbox.TeamLogEventTypeArgSharedContentRestoreInvitees)
        indirect case sharedContentRestoreMember(Dropbox.TeamLogEventTypeArgSharedContentRestoreMember)
        indirect case sharedContentUnshare(Dropbox.TeamLogEventTypeArgSharedContentUnshare)
        indirect case sharedContentView(Dropbox.TeamLogEventTypeArgSharedContentView)
        indirect case sharedFolderChangeLinkPolicy(Dropbox.TeamLogEventTypeArgSharedFolderChangeLinkPolicy)
        indirect case sharedFolderChangeMembersInheritancePolicy(Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersInheritancePolicy)
        indirect case sharedFolderChangeMembersManagementPolicy(Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersManagementPolicy)
        indirect case sharedFolderChangeMembersPolicy(Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersPolicy)
        indirect case sharedFolderCreate(Dropbox.TeamLogEventTypeArgSharedFolderCreate)
        indirect case sharedFolderDeclineInvitation(Dropbox.TeamLogEventTypeArgSharedFolderDeclineInvitation)
        indirect case sharedFolderMount(Dropbox.TeamLogEventTypeArgSharedFolderMount)
        indirect case sharedFolderNest(Dropbox.TeamLogEventTypeArgSharedFolderNest)
        indirect case sharedFolderTransferMembership(Dropbox.TeamLogEventTypeArgSharedFolderTransferMembership)
        indirect case sharedFolderTransferOwnership(Dropbox.TeamLogEventTypeArgSharedFolderTransferOwnership)
        indirect case sharedFolderUnmount(Dropbox.TeamLogEventTypeArgSharedFolderUnmount)
        indirect case sharedLinkAddExpiry(Dropbox.TeamLogEventTypeArgSharedLinkAddExpiry)
        indirect case sharedLinkChangeExpiry(Dropbox.TeamLogEventTypeArgSharedLinkChangeExpiry)
        indirect case sharedLinkChangeVisibility(Dropbox.TeamLogEventTypeArgSharedLinkChangeVisibility)
        indirect case sharedLinkCopy(Dropbox.TeamLogEventTypeArgSharedLinkCopy)
        indirect case sharedLinkCreate(Dropbox.TeamLogEventTypeArgSharedLinkCreate)
        indirect case sharedLinkDisable(Dropbox.TeamLogEventTypeArgSharedLinkDisable)
        indirect case sharedLinkDownload(Dropbox.TeamLogEventTypeArgSharedLinkDownload)
        indirect case sharedLinkRemoveExpiry(Dropbox.TeamLogEventTypeArgSharedLinkRemoveExpiry)
        indirect case sharedLinkRemoveVisitor(Dropbox.TeamLogEventTypeArgSharedLinkRemoveVisitor)
        indirect case sharedLinkSettingsAddExpiration(Dropbox.TeamLogEventTypeArgSharedLinkSettingsAddExpiration)
        indirect case sharedLinkSettingsAddPassword(Dropbox.TeamLogEventTypeArgSharedLinkSettingsAddPassword)
        indirect case sharedLinkSettingsAllowDownloadDisabled(Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadDisabled)
        indirect case sharedLinkSettingsAllowDownloadEnabled(Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadEnabled)
        indirect case sharedLinkSettingsChangeAudience(Dropbox.TeamLogEventTypeArgSharedLinkSettingsChangeAudience)
        indirect case sharedLinkSettingsChangeExpiration(Dropbox.TeamLogEventTypeArgSharedLinkSettingsChangeExpiration)
        indirect case sharedLinkSettingsChangePassword(Dropbox.TeamLogEventTypeArgSharedLinkSettingsChangePassword)
        indirect case sharedLinkSettingsRemoveExpiration(Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemoveExpiration)
        indirect case sharedLinkSettingsRemovePassword(Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemovePassword)
        indirect case sharedLinkShare(Dropbox.TeamLogEventTypeArgSharedLinkShare)
        indirect case sharedLinkView(Dropbox.TeamLogEventTypeArgSharedLinkView)
        indirect case sharedNoteOpened(Dropbox.TeamLogEventTypeArgSharedNoteOpened)
        indirect case shmodelDisableDownloads(Dropbox.TeamLogEventTypeArgShmodelDisableDownloads)
        indirect case shmodelEnableDownloads(Dropbox.TeamLogEventTypeArgShmodelEnableDownloads)
        indirect case shmodelGroupShare(Dropbox.TeamLogEventTypeArgShmodelGroupShare)
        indirect case showcaseAccessGranted(Dropbox.TeamLogEventTypeArgShowcaseAccessGranted)
        indirect case showcaseAddMember(Dropbox.TeamLogEventTypeArgShowcaseAddMember)
        indirect case showcaseArchived(Dropbox.TeamLogEventTypeArgShowcaseArchived)
        indirect case showcaseCreated(Dropbox.TeamLogEventTypeArgShowcaseCreated)
        indirect case showcaseDeleteComment(Dropbox.TeamLogEventTypeArgShowcaseDeleteComment)
        indirect case showcaseEdited(Dropbox.TeamLogEventTypeArgShowcaseEdited)
        indirect case showcaseEditComment(Dropbox.TeamLogEventTypeArgShowcaseEditComment)
        indirect case showcaseFileAdded(Dropbox.TeamLogEventTypeArgShowcaseFileAdded)
        indirect case showcaseFileDownload(Dropbox.TeamLogEventTypeArgShowcaseFileDownload)
        indirect case showcaseFileRemoved(Dropbox.TeamLogEventTypeArgShowcaseFileRemoved)
        indirect case showcaseFileView(Dropbox.TeamLogEventTypeArgShowcaseFileView)
        indirect case showcasePermanentlyDeleted(Dropbox.TeamLogEventTypeArgShowcasePermanentlyDeleted)
        indirect case showcasePostComment(Dropbox.TeamLogEventTypeArgShowcasePostComment)
        indirect case showcaseRemoveMember(Dropbox.TeamLogEventTypeArgShowcaseRemoveMember)
        indirect case showcaseRenamed(Dropbox.TeamLogEventTypeArgShowcaseRenamed)
        indirect case showcaseRequestAccess(Dropbox.TeamLogEventTypeArgShowcaseRequestAccess)
        indirect case showcaseResolveComment(Dropbox.TeamLogEventTypeArgShowcaseResolveComment)
        indirect case showcaseRestored(Dropbox.TeamLogEventTypeArgShowcaseRestored)
        indirect case showcaseTrashed(Dropbox.TeamLogEventTypeArgShowcaseTrashed)
        indirect case showcaseTrashedDeprecated(Dropbox.TeamLogEventTypeArgShowcaseTrashedDeprecated)
        indirect case showcaseUnresolveComment(Dropbox.TeamLogEventTypeArgShowcaseUnresolveComment)
        indirect case showcaseUntrashed(Dropbox.TeamLogEventTypeArgShowcaseUntrashed)
        indirect case showcaseUntrashedDeprecated(Dropbox.TeamLogEventTypeArgShowcaseUntrashedDeprecated)
        indirect case showcaseView(Dropbox.TeamLogEventTypeArgShowcaseView)
        indirect case signSignatureRequestCanceled(Dropbox.TeamLogEventTypeArgSignSignatureRequestCanceled)
        indirect case signSignatureRequestCompleted(Dropbox.TeamLogEventTypeArgSignSignatureRequestCompleted)
        indirect case signSignatureRequestDeclined(Dropbox.TeamLogEventTypeArgSignSignatureRequestDeclined)
        indirect case signSignatureRequestOpened(Dropbox.TeamLogEventTypeArgSignSignatureRequestOpened)
        indirect case signSignatureRequestReminderSent(Dropbox.TeamLogEventTypeArgSignSignatureRequestReminderSent)
        indirect case signSignatureRequestSent(Dropbox.TeamLogEventTypeArgSignSignatureRequestSent)
        indirect case signTemplateCreated(Dropbox.TeamLogEventTypeArgSignTemplateCreated)
        indirect case signTemplateShared(Dropbox.TeamLogEventTypeArgSignTemplateShared)
        indirect case riscSecurityEvent(Dropbox.TeamLogEventTypeArgRiscSecurityEvent)
        indirect case ssoAddCert(Dropbox.TeamLogEventTypeArgSsoAddCert)
        indirect case ssoAddLoginUrl(Dropbox.TeamLogEventTypeArgSsoAddLoginUrl)
        indirect case ssoAddLogoutUrl(Dropbox.TeamLogEventTypeArgSsoAddLogoutUrl)
        indirect case ssoChangeCert(Dropbox.TeamLogEventTypeArgSsoChangeCert)
        indirect case ssoChangeLoginUrl(Dropbox.TeamLogEventTypeArgSsoChangeLoginUrl)
        indirect case ssoChangeLogoutUrl(Dropbox.TeamLogEventTypeArgSsoChangeLogoutUrl)
        indirect case ssoChangeSamlIdentityMode(Dropbox.TeamLogEventTypeArgSsoChangeSamlIdentityMode)
        indirect case ssoRemoveCert(Dropbox.TeamLogEventTypeArgSsoRemoveCert)
        indirect case ssoRemoveLoginUrl(Dropbox.TeamLogEventTypeArgSsoRemoveLoginUrl)
        indirect case ssoRemoveLogoutUrl(Dropbox.TeamLogEventTypeArgSsoRemoveLogoutUrl)
        indirect case freezeTeamFolder(Dropbox.TeamLogEventTypeArgFreezeTeamFolder)
        indirect case retrieveFrozenFile(Dropbox.TeamLogEventTypeArgRetrieveFrozenFile)
        indirect case teamFolderChangeStatus(Dropbox.TeamLogEventTypeArgTeamFolderChangeStatus)
        indirect case teamFolderCreate(Dropbox.TeamLogEventTypeArgTeamFolderCreate)
        indirect case teamFolderDowngrade(Dropbox.TeamLogEventTypeArgTeamFolderDowngrade)
        indirect case teamFolderPermanentlyDelete(Dropbox.TeamLogEventTypeArgTeamFolderPermanentlyDelete)
        indirect case teamFolderRename(Dropbox.TeamLogEventTypeArgTeamFolderRename)
        indirect case teamFolderSpaceLimitsChangeCapsType(Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeCapsType)
        indirect case teamFolderSpaceLimitsChangeLimit(Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeLimit)
        indirect case teamFolderSpaceLimitsChangeNotificationTarget(Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeNotificationTarget)
        indirect case teamSelectiveSyncSettingsChanged(Dropbox.TeamLogEventTypeArgTeamSelectiveSyncSettingsChanged)
        indirect case thawTeamFolder(Dropbox.TeamLogEventTypeArgThawTeamFolder)
        indirect case accountCaptureChangePolicy(Dropbox.TeamLogEventTypeArgAccountCaptureChangePolicy)
        indirect case adminEmailRemindersChanged(Dropbox.TeamLogEventTypeArgAdminEmailRemindersChanged)
        indirect case aiThirdPartySharingDropboxBasePolicyChanged(Dropbox.TeamLogEventTypeArgAiThirdPartySharingDropboxBasePolicyChanged)
        indirect case allowDownloadDisabled(Dropbox.TeamLogEventTypeArgAllowDownloadDisabled)
        indirect case allowDownloadEnabled(Dropbox.TeamLogEventTypeArgAllowDownloadEnabled)
        indirect case appleLoginChangePolicy(Dropbox.TeamLogEventTypeArgAppleLoginChangePolicy)
        indirect case appPermissionsChanged(Dropbox.TeamLogEventTypeArgAppPermissionsChanged)
        indirect case cameraUploadsPolicyChanged(Dropbox.TeamLogEventTypeArgCameraUploadsPolicyChanged)
        indirect case captureTeamSpacePolicyChanged(Dropbox.TeamLogEventTypeArgCaptureTeamSpacePolicyChanged)
        indirect case captureTranscriptPolicyChanged(Dropbox.TeamLogEventTypeArgCaptureTranscriptPolicyChanged)
        indirect case classificationChangePolicy(Dropbox.TeamLogEventTypeArgClassificationChangePolicy)
        indirect case computerBackupPolicyChanged(Dropbox.TeamLogEventTypeArgComputerBackupPolicyChanged)
        indirect case contentAdministrationPolicyChanged(Dropbox.TeamLogEventTypeArgContentAdministrationPolicyChanged)
        indirect case contentDeletionProtectionChangePolicy(Dropbox.TeamLogEventTypeArgContentDeletionProtectionChangePolicy)
        indirect case dashExternalSharingPolicyChanged(Dropbox.TeamLogEventTypeArgDashExternalSharingPolicyChanged)
        indirect case dataPlacementRestrictionChangePolicy(Dropbox.TeamLogEventTypeArgDataPlacementRestrictionChangePolicy)
        indirect case dataPlacementRestrictionSatisfyPolicy(Dropbox.TeamLogEventTypeArgDataPlacementRestrictionSatisfyPolicy)
        indirect case defaultTeamFolderSyncPolicyChanged(Dropbox.TeamLogEventTypeArgDefaultTeamFolderSyncPolicyChanged)
        indirect case deviceApprovalsAddException(Dropbox.TeamLogEventTypeArgDeviceApprovalsAddException)
        indirect case deviceApprovalsChangeDesktopPolicy(Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeDesktopPolicy)
        indirect case deviceApprovalsChangeMobilePolicy(Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeMobilePolicy)
        indirect case deviceApprovalsChangeOverageAction(Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeOverageAction)
        indirect case deviceApprovalsChangeUnlinkAction(Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeUnlinkAction)
        indirect case deviceApprovalsRemoveException(Dropbox.TeamLogEventTypeArgDeviceApprovalsRemoveException)
        indirect case directoryRestrictionsAddMembers(Dropbox.TeamLogEventTypeArgDirectoryRestrictionsAddMembers)
        indirect case directoryRestrictionsRemoveMembers(Dropbox.TeamLogEventTypeArgDirectoryRestrictionsRemoveMembers)
        indirect case dropboxPasswordsPolicyChanged(Dropbox.TeamLogEventTypeArgDropboxPasswordsPolicyChanged)
        indirect case emailIngestPolicyChanged(Dropbox.TeamLogEventTypeArgEmailIngestPolicyChanged)
        indirect case emmAddException(Dropbox.TeamLogEventTypeArgEmmAddException)
        indirect case emmChangePolicy(Dropbox.TeamLogEventTypeArgEmmChangePolicy)
        indirect case emmRemoveException(Dropbox.TeamLogEventTypeArgEmmRemoveException)
        indirect case enterpriseManagedAuthPolicyChanged(Dropbox.TeamLogEventTypeArgEnterpriseManagedAuthPolicyChanged)
        indirect case extendedVersionHistoryChangePolicy(Dropbox.TeamLogEventTypeArgExtendedVersionHistoryChangePolicy)
        indirect case externalDriveBackupPolicyChanged(Dropbox.TeamLogEventTypeArgExternalDriveBackupPolicyChanged)
        indirect case fileCommentsChangePolicy(Dropbox.TeamLogEventTypeArgFileCommentsChangePolicy)
        indirect case fileLockingPolicyChanged(Dropbox.TeamLogEventTypeArgFileLockingPolicyChanged)
        indirect case fileProviderMigrationPolicyChanged(Dropbox.TeamLogEventTypeArgFileProviderMigrationPolicyChanged)
        indirect case fileRequestsChangePolicy(Dropbox.TeamLogEventTypeArgFileRequestsChangePolicy)
        indirect case fileRequestsEmailsEnabled(Dropbox.TeamLogEventTypeArgFileRequestsEmailsEnabled)
        indirect case fileRequestsEmailsRestrictedToTeamOnly(Dropbox.TeamLogEventTypeArgFileRequestsEmailsRestrictedToTeamOnly)
        indirect case fileTransfersPolicyChanged(Dropbox.TeamLogEventTypeArgFileTransfersPolicyChanged)
        indirect case flexibleFileNamesPolicyChanged(Dropbox.TeamLogEventTypeArgFlexibleFileNamesPolicyChanged)
        indirect case folderLinkRestrictionPolicyChanged(Dropbox.TeamLogEventTypeArgFolderLinkRestrictionPolicyChanged)
        indirect case googleSsoChangePolicy(Dropbox.TeamLogEventTypeArgGoogleSsoChangePolicy)
        indirect case groupUserManagementChangePolicy(Dropbox.TeamLogEventTypeArgGroupUserManagementChangePolicy)
        indirect case integrationPolicyChanged(Dropbox.TeamLogEventTypeArgIntegrationPolicyChanged)
        indirect case inviteAcceptanceEmailPolicyChanged(Dropbox.TeamLogEventTypeArgInviteAcceptanceEmailPolicyChanged)
        indirect case mediaHubAddingPeoplePolicyChanged(Dropbox.TeamLogEventTypeArgMediaHubAddingPeoplePolicyChanged)
        indirect case mediaHubDownloadPolicyChanged(Dropbox.TeamLogEventTypeArgMediaHubDownloadPolicyChanged)
        indirect case mediaHubLinkSharingPolicyChanged(Dropbox.TeamLogEventTypeArgMediaHubLinkSharingPolicyChanged)
        indirect case memberRequestsChangePolicy(Dropbox.TeamLogEventTypeArgMemberRequestsChangePolicy)
        indirect case memberSendInvitePolicyChanged(Dropbox.TeamLogEventTypeArgMemberSendInvitePolicyChanged)
        indirect case memberSpaceLimitsAddException(Dropbox.TeamLogEventTypeArgMemberSpaceLimitsAddException)
        indirect case memberSpaceLimitsChangeCapsTypePolicy(Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCapsTypePolicy)
        indirect case memberSpaceLimitsChangePolicy(Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangePolicy)
        indirect case memberSpaceLimitsRemoveException(Dropbox.TeamLogEventTypeArgMemberSpaceLimitsRemoveException)
        indirect case memberSuggestionsChangePolicy(Dropbox.TeamLogEventTypeArgMemberSuggestionsChangePolicy)
        indirect case microsoftLoginChangePolicy(Dropbox.TeamLogEventTypeArgMicrosoftLoginChangePolicy)
        indirect case microsoftOfficeAddinChangePolicy(Dropbox.TeamLogEventTypeArgMicrosoftOfficeAddinChangePolicy)
        indirect case multiTeamIdentityPolicyChanged(Dropbox.TeamLogEventTypeArgMultiTeamIdentityPolicyChanged)
        indirect case networkControlChangePolicy(Dropbox.TeamLogEventTypeArgNetworkControlChangePolicy)
        indirect case paperChangeDeploymentPolicy(Dropbox.TeamLogEventTypeArgPaperChangeDeploymentPolicy)
        indirect case paperChangeMemberLinkPolicy(Dropbox.TeamLogEventTypeArgPaperChangeMemberLinkPolicy)
        indirect case paperChangeMemberPolicy(Dropbox.TeamLogEventTypeArgPaperChangeMemberPolicy)
        indirect case paperChangePolicy(Dropbox.TeamLogEventTypeArgPaperChangePolicy)
        indirect case paperDefaultFolderPolicyChanged(Dropbox.TeamLogEventTypeArgPaperDefaultFolderPolicyChanged)
        indirect case paperDesktopPolicyChanged(Dropbox.TeamLogEventTypeArgPaperDesktopPolicyChanged)
        indirect case paperEnabledUsersGroupAddition(Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupAddition)
        indirect case paperEnabledUsersGroupRemoval(Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupRemoval)
        indirect case paperOfflineModePolicyChanged(Dropbox.TeamLogEventTypeArgPaperOfflineModePolicyChanged)
        indirect case passkeyLoginPolicyChanged(Dropbox.TeamLogEventTypeArgPasskeyLoginPolicyChanged)
        indirect case passwordStrengthRequirementsChangePolicy(Dropbox.TeamLogEventTypeArgPasswordStrengthRequirementsChangePolicy)
        indirect case permanentDeleteChangePolicy(Dropbox.TeamLogEventTypeArgPermanentDeleteChangePolicy)
        indirect case previewsAiPolicyChanged(Dropbox.TeamLogEventTypeArgPreviewsAiPolicyChanged)
        indirect case replayAddingPeoplePolicyChanged(Dropbox.TeamLogEventTypeArgReplayAddingPeoplePolicyChanged)
        indirect case replaySharingPolicyChanged(Dropbox.TeamLogEventTypeArgReplaySharingPolicyChanged)
        indirect case resellerSupportChangePolicy(Dropbox.TeamLogEventTypeArgResellerSupportChangePolicy)
        indirect case rewindPolicyChanged(Dropbox.TeamLogEventTypeArgRewindPolicyChanged)
        indirect case sendAndTrackPolicyChanged(Dropbox.TeamLogEventTypeArgSendAndTrackPolicyChanged)
        indirect case sendExternalSharingPolicyChanged(Dropbox.TeamLogEventTypeArgSendExternalSharingPolicyChanged)
        indirect case sendForSignaturePolicyChanged(Dropbox.TeamLogEventTypeArgSendForSignaturePolicyChanged)
        indirect case sharedLinkDefaultPermissionsPolicyChanged(Dropbox.TeamLogEventTypeArgSharedLinkDefaultPermissionsPolicyChanged)
        indirect case sharingChangeFolderJoinPolicy(Dropbox.TeamLogEventTypeArgSharingChangeFolderJoinPolicy)
        indirect case sharingChangeLinkAllowChangeExpirationPolicy(Dropbox.TeamLogEventTypeArgSharingChangeLinkAllowChangeExpirationPolicy)
        indirect case sharingChangeLinkDefaultExpirationPolicy(Dropbox.TeamLogEventTypeArgSharingChangeLinkDefaultExpirationPolicy)
        indirect case sharingChangeLinkEnforcePasswordPolicy(Dropbox.TeamLogEventTypeArgSharingChangeLinkEnforcePasswordPolicy)
        indirect case sharingChangeLinkPolicy(Dropbox.TeamLogEventTypeArgSharingChangeLinkPolicy)
        indirect case sharingChangeMemberPolicy(Dropbox.TeamLogEventTypeArgSharingChangeMemberPolicy)
        indirect case showcaseChangeDownloadPolicy(Dropbox.TeamLogEventTypeArgShowcaseChangeDownloadPolicy)
        indirect case showcaseChangeEnabledPolicy(Dropbox.TeamLogEventTypeArgShowcaseChangeEnabledPolicy)
        indirect case showcaseChangeExternalSharingPolicy(Dropbox.TeamLogEventTypeArgShowcaseChangeExternalSharingPolicy)
        indirect case signExternalSharingPolicyChanged(Dropbox.TeamLogEventTypeArgSignExternalSharingPolicyChanged)
        indirect case signTemplateCreationPermissionChanged(Dropbox.TeamLogEventTypeArgSignTemplateCreationPermissionChanged)
        indirect case smarterSmartSyncPolicyChanged(Dropbox.TeamLogEventTypeArgSmarterSmartSyncPolicyChanged)
        indirect case smartSyncChangePolicy(Dropbox.TeamLogEventTypeArgSmartSyncChangePolicy)
        indirect case smartSyncNotOptOut(Dropbox.TeamLogEventTypeArgSmartSyncNotOptOut)
        indirect case smartSyncOptOut(Dropbox.TeamLogEventTypeArgSmartSyncOptOut)
        indirect case ssoChangePolicy(Dropbox.TeamLogEventTypeArgSsoChangePolicy)
        indirect case stackCrossTeamAccessPolicyChanged(Dropbox.TeamLogEventTypeArgStackCrossTeamAccessPolicyChanged)
        indirect case teamBrandingPolicyChanged(Dropbox.TeamLogEventTypeArgTeamBrandingPolicyChanged)
        indirect case teamExtensionsPolicyChanged(Dropbox.TeamLogEventTypeArgTeamExtensionsPolicyChanged)
        indirect case teamExternalSharingControlsActivationStateChanged(Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsActivationStateChanged)
        indirect case teamExternalSharingControlsRecipientListsChanged(Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsRecipientListsChanged)
        indirect case teamMemberStorageRequestPolicyChanged(Dropbox.TeamLogEventTypeArgTeamMemberStorageRequestPolicyChanged)
        indirect case teamSelectiveSyncPolicyChanged(Dropbox.TeamLogEventTypeArgTeamSelectiveSyncPolicyChanged)
        indirect case teamSharingWhitelistSubjectsChanged(Dropbox.TeamLogEventTypeArgTeamSharingWhitelistSubjectsChanged)
        indirect case tfaAddException(Dropbox.TeamLogEventTypeArgTfaAddException)
        indirect case tfaChangePolicy(Dropbox.TeamLogEventTypeArgTfaChangePolicy)
        indirect case tfaRemoveException(Dropbox.TeamLogEventTypeArgTfaRemoveException)
        indirect case topLevelContentPolicyChanged(Dropbox.TeamLogEventTypeArgTopLevelContentPolicyChanged)
        indirect case twoAccountChangePolicy(Dropbox.TeamLogEventTypeArgTwoAccountChangePolicy)
        indirect case viewerInfoPolicyChanged(Dropbox.TeamLogEventTypeArgViewerInfoPolicyChanged)
        indirect case watermarkingPolicyChanged(Dropbox.TeamLogEventTypeArgWatermarkingPolicyChanged)
        indirect case webSessionsChangeActiveSessionLimit(Dropbox.TeamLogEventTypeArgWebSessionsChangeActiveSessionLimit)
        indirect case webSessionsChangeFixedLengthPolicy(Dropbox.TeamLogEventTypeArgWebSessionsChangeFixedLengthPolicy)
        indirect case webSessionsChangeIdleLengthPolicy(Dropbox.TeamLogEventTypeArgWebSessionsChangeIdleLengthPolicy)
        indirect case dataResidencyMigrationRequestSuccessful(Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestSuccessful)
        indirect case dataResidencyMigrationRequestUnsuccessful(Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestUnsuccessful)
        indirect case teamMergeFrom(Dropbox.TeamLogEventTypeArgTeamMergeFrom)
        indirect case teamMergeTo(Dropbox.TeamLogEventTypeArgTeamMergeTo)
        indirect case teamProfileAddBackground(Dropbox.TeamLogEventTypeArgTeamProfileAddBackground)
        indirect case teamProfileAddLogo(Dropbox.TeamLogEventTypeArgTeamProfileAddLogo)
        indirect case teamProfileChangeBackground(Dropbox.TeamLogEventTypeArgTeamProfileChangeBackground)
        indirect case teamProfileChangeDefaultLanguage(Dropbox.TeamLogEventTypeArgTeamProfileChangeDefaultLanguage)
        indirect case teamProfileChangeLogo(Dropbox.TeamLogEventTypeArgTeamProfileChangeLogo)
        indirect case teamProfileChangeName(Dropbox.TeamLogEventTypeArgTeamProfileChangeName)
        indirect case teamProfileRemoveBackground(Dropbox.TeamLogEventTypeArgTeamProfileRemoveBackground)
        indirect case teamProfileRemoveLogo(Dropbox.TeamLogEventTypeArgTeamProfileRemoveLogo)
        indirect case passkeyAdd(Dropbox.TeamLogEventTypeArgPasskeyAdd)
        indirect case passkeyRemove(Dropbox.TeamLogEventTypeArgPasskeyRemove)
        indirect case tfaAddBackupPhone(Dropbox.TeamLogEventTypeArgTfaAddBackupPhone)
        indirect case tfaAddSecurityKey(Dropbox.TeamLogEventTypeArgTfaAddSecurityKey)
        indirect case tfaChangeBackupPhone(Dropbox.TeamLogEventTypeArgTfaChangeBackupPhone)
        indirect case tfaChangeStatus(Dropbox.TeamLogEventTypeArgTfaChangeStatus)
        indirect case tfaRemoveBackupPhone(Dropbox.TeamLogEventTypeArgTfaRemoveBackupPhone)
        indirect case tfaRemoveSecurityKey(Dropbox.TeamLogEventTypeArgTfaRemoveSecurityKey)
        indirect case tfaReset(Dropbox.TeamLogEventTypeArgTfaReset)
        indirect case changedEnterpriseAdminRole(Dropbox.TeamLogEventTypeArgChangedEnterpriseAdminRole)
        indirect case changedEnterpriseConnectedTeamStatus(Dropbox.TeamLogEventTypeArgChangedEnterpriseConnectedTeamStatus)
        indirect case endedEnterpriseAdminSession(Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSession)
        indirect case endedEnterpriseAdminSessionDeprecated(Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSessionDeprecated)
        indirect case enterpriseSettingsLocking(Dropbox.TeamLogEventTypeArgEnterpriseSettingsLocking)
        indirect case guestAdminChangeStatus(Dropbox.TeamLogEventTypeArgGuestAdminChangeStatus)
        indirect case startedEnterpriseAdminSession(Dropbox.TeamLogEventTypeArgStartedEnterpriseAdminSession)
        indirect case teamMergeRequestAccepted(Dropbox.TeamLogEventTypeArgTeamMergeRequestAccepted)
        indirect case teamMergeRequestAcceptedShownToPrimaryTeam(Dropbox.TeamLogEventTypeArgTeamMergeRequestAcceptedShownToPrimaryTeam)
        indirect case teamMergeRequestAcceptedShownToSecondaryTeam(Dropbox.TeamLogEventTypeArgTeamMergeRequestAcceptedShownToSecondaryTeam)
        indirect case teamMergeRequestAutoCanceled(Dropbox.TeamLogEventTypeArgTeamMergeRequestAutoCanceled)
        indirect case teamMergeRequestCanceled(Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceled)
        indirect case teamMergeRequestCanceledShownToPrimaryTeam(Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceledShownToPrimaryTeam)
        indirect case teamMergeRequestCanceledShownToSecondaryTeam(Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceledShownToSecondaryTeam)
        indirect case teamMergeRequestExpired(Dropbox.TeamLogEventTypeArgTeamMergeRequestExpired)
        indirect case teamMergeRequestExpiredShownToPrimaryTeam(Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToPrimaryTeam)
        indirect case teamMergeRequestExpiredShownToSecondaryTeam(Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToSecondaryTeam)
        indirect case teamMergeRequestRejectedShownToPrimaryTeam(Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToPrimaryTeam)
        indirect case teamMergeRequestRejectedShownToSecondaryTeam(Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToSecondaryTeam)
        indirect case teamMergeRequestReminder(Dropbox.TeamLogEventTypeArgTeamMergeRequestReminder)
        indirect case teamMergeRequestReminderShownToPrimaryTeam(Dropbox.TeamLogEventTypeArgTeamMergeRequestReminderShownToPrimaryTeam)
        indirect case teamMergeRequestReminderShownToSecondaryTeam(Dropbox.TeamLogEventTypeArgTeamMergeRequestReminderShownToSecondaryTeam)
        indirect case teamMergeRequestRevoked(Dropbox.TeamLogEventTypeArgTeamMergeRequestRevoked)
        indirect case teamMergeRequestSentShownToPrimaryTeam(Dropbox.TeamLogEventTypeArgTeamMergeRequestSentShownToPrimaryTeam)
        indirect case teamMergeRequestSentShownToSecondaryTeam(Dropbox.TeamLogEventTypeArgTeamMergeRequestSentShownToSecondaryTeam)
        case other(JSON)
    }
}

extension Dropbox.TeamLogEventTypeArg {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("admin_alerting_alert_state_changed") {
                    return .adminAlertingAlertStateChanged(try Dropbox.TeamLogEventTypeArgAdminAlertingAlertStateChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("admin_alerting_changed_alert_config") {
                    return .adminAlertingChangedAlertConfig(try Dropbox.TeamLogEventTypeArgAdminAlertingChangedAlertConfig.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("admin_alerting_triggered_alert") {
                    return .adminAlertingTriggeredAlert(try Dropbox.TeamLogEventTypeArgAdminAlertingTriggeredAlert.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ransomware_restore_process_completed") {
                    return .ransomwareRestoreProcessCompleted(try Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessCompleted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ransomware_restore_process_started") {
                    return .ransomwareRestoreProcessStarted(try Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessStarted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("app_blocked_by_permissions") {
                    return .appBlockedByPermissions(try Dropbox.TeamLogEventTypeArgAppBlockedByPermissions.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("app_link_team") { return .appLinkTeam(try Dropbox.TeamLogEventTypeArgAppLinkTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("app_link_user") { return .appLinkUser(try Dropbox.TeamLogEventTypeArgAppLinkUser.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("app_unlink_team") { return .appUnlinkTeam(try Dropbox.TeamLogEventTypeArgAppUnlinkTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("app_unlink_user") { return .appUnlinkUser(try Dropbox.TeamLogEventTypeArgAppUnlinkUser.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("integration_connected") { return .integrationConnected(try Dropbox.TeamLogEventTypeArgIntegrationConnected.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("integration_disconnected") {
                    return .integrationDisconnected(try Dropbox.TeamLogEventTypeArgIntegrationDisconnected.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_add_comment") { return .fileAddComment(try Dropbox.TeamLogEventTypeArgFileAddComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_change_comment_subscription") {
                    return .fileChangeCommentSubscription(try Dropbox.TeamLogEventTypeArgFileChangeCommentSubscription.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_delete_comment") { return .fileDeleteComment(try Dropbox.TeamLogEventTypeArgFileDeleteComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_edit_comment") { return .fileEditComment(try Dropbox.TeamLogEventTypeArgFileEditComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_like_comment") { return .fileLikeComment(try Dropbox.TeamLogEventTypeArgFileLikeComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_resolve_comment") { return .fileResolveComment(try Dropbox.TeamLogEventTypeArgFileResolveComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_unlike_comment") { return .fileUnlikeComment(try Dropbox.TeamLogEventTypeArgFileUnlikeComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_unresolve_comment") { return .fileUnresolveComment(try Dropbox.TeamLogEventTypeArgFileUnresolveComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_added_comment_to_stack") {
                    return .dashAddedCommentToStack(try Dropbox.TeamLogEventTypeArgDashAddedCommentToStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_added_connector") { return .dashAddedConnector(try Dropbox.TeamLogEventTypeArgDashAddedConnector.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_added_link_to_stack") { return .dashAddedLinkToStack(try Dropbox.TeamLogEventTypeArgDashAddedLinkToStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_added_team_email_domain_allowlist") {
                    return .dashAddedTeamEmailDomainAllowlist(try Dropbox.TeamLogEventTypeArgDashAddedTeamEmailDomainAllowlist.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_admin_added_org_wide_connector") {
                    return .dashAdminAddedOrgWideConnector(try Dropbox.TeamLogEventTypeArgDashAdminAddedOrgWideConnector.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_admin_disabled_connector") {
                    return .dashAdminDisabledConnector(try Dropbox.TeamLogEventTypeArgDashAdminDisabledConnector.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_admin_enabled_connector") {
                    return .dashAdminEnabledConnector(try Dropbox.TeamLogEventTypeArgDashAdminEnabledConnector.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_admin_removed_org_wide_connector") {
                    return .dashAdminRemovedOrgWideConnector(try Dropbox.TeamLogEventTypeArgDashAdminRemovedOrgWideConnector.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_archived_stack") { return .dashArchivedStack(try Dropbox.TeamLogEventTypeArgDashArchivedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_changed_audience_of_shared_link_to_stack") {
                    return .dashChangedAudienceOfSharedLinkToStack(try Dropbox.TeamLogEventTypeArgDashChangedAudienceOfSharedLinkToStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_cloned_stack") { return .dashClonedStack(try Dropbox.TeamLogEventTypeArgDashClonedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_connector_tools_call") {
                    return .dashConnectorToolsCall(try Dropbox.TeamLogEventTypeArgDashConnectorToolsCall.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_created_stack") { return .dashCreatedStack(try Dropbox.TeamLogEventTypeArgDashCreatedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_deleted_comment_from_stack") {
                    return .dashDeletedCommentFromStack(try Dropbox.TeamLogEventTypeArgDashDeletedCommentFromStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_deleted_stack") { return .dashDeletedStack(try Dropbox.TeamLogEventTypeArgDashDeletedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_edited_comment_in_stack") {
                    return .dashEditedCommentInStack(try Dropbox.TeamLogEventTypeArgDashEditedCommentInStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_external_user_opened_stack") {
                    return .dashExternalUserOpenedStack(try Dropbox.TeamLogEventTypeArgDashExternalUserOpenedStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_first_launched_desktop") {
                    return .dashFirstLaunchedDesktop(try Dropbox.TeamLogEventTypeArgDashFirstLaunchedDesktop.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_first_launched_extension") {
                    return .dashFirstLaunchedExtension(try Dropbox.TeamLogEventTypeArgDashFirstLaunchedExtension.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_first_launched_web_start_page") {
                    return .dashFirstLaunchedWebStartPage(try Dropbox.TeamLogEventTypeArgDashFirstLaunchedWebStartPage.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_opened_shared_link_to_stack") {
                    return .dashOpenedSharedLinkToStack(try Dropbox.TeamLogEventTypeArgDashOpenedSharedLinkToStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_opened_stack") { return .dashOpenedStack(try Dropbox.TeamLogEventTypeArgDashOpenedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_preview_opt_out_status_changed") {
                    return .dashPreviewOptOutStatusChanged(try Dropbox.TeamLogEventTypeArgDashPreviewOptOutStatusChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_removed_connector") { return .dashRemovedConnector(try Dropbox.TeamLogEventTypeArgDashRemovedConnector.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_removed_link_from_stack") {
                    return .dashRemovedLinkFromStack(try Dropbox.TeamLogEventTypeArgDashRemovedLinkFromStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_removed_shared_link_to_stack") {
                    return .dashRemovedSharedLinkToStack(try Dropbox.TeamLogEventTypeArgDashRemovedSharedLinkToStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_removed_team_email_domain_allowlist") {
                    return .dashRemovedTeamEmailDomainAllowlist(try Dropbox.TeamLogEventTypeArgDashRemovedTeamEmailDomainAllowlist.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_renamed_stack") { return .dashRenamedStack(try Dropbox.TeamLogEventTypeArgDashRenamedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_shared_link_to_stack") {
                    return .dashSharedLinkToStack(try Dropbox.TeamLogEventTypeArgDashSharedLinkToStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_unarchived_stack") { return .dashUnarchivedStack(try Dropbox.TeamLogEventTypeArgDashUnarchivedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_viewed_company_stack") {
                    return .dashViewedCompanyStack(try Dropbox.TeamLogEventTypeArgDashViewedCompanyStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_viewed_external_ai_activity_report") {
                    return .dashViewedExternalAiActivityReport(try Dropbox.TeamLogEventTypeArgDashViewedExternalAiActivityReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_add_folders") {
                    return .governancePolicyAddFolders(try Dropbox.TeamLogEventTypeArgGovernancePolicyAddFolders.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_add_folder_failed") {
                    return .governancePolicyAddFolderFailed(try Dropbox.TeamLogEventTypeArgGovernancePolicyAddFolderFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_content_disposed") {
                    return .governancePolicyContentDisposed(try Dropbox.TeamLogEventTypeArgGovernancePolicyContentDisposed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_create") {
                    return .governancePolicyCreate(try Dropbox.TeamLogEventTypeArgGovernancePolicyCreate.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_delete") {
                    return .governancePolicyDelete(try Dropbox.TeamLogEventTypeArgGovernancePolicyDelete.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_edit_details") {
                    return .governancePolicyEditDetails(try Dropbox.TeamLogEventTypeArgGovernancePolicyEditDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_edit_duration") {
                    return .governancePolicyEditDuration(try Dropbox.TeamLogEventTypeArgGovernancePolicyEditDuration.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_export_created") {
                    return .governancePolicyExportCreated(try Dropbox.TeamLogEventTypeArgGovernancePolicyExportCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_export_removed") {
                    return .governancePolicyExportRemoved(try Dropbox.TeamLogEventTypeArgGovernancePolicyExportRemoved.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_remove_folders") {
                    return .governancePolicyRemoveFolders(try Dropbox.TeamLogEventTypeArgGovernancePolicyRemoveFolders.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_report_created") {
                    return .governancePolicyReportCreated(try Dropbox.TeamLogEventTypeArgGovernancePolicyReportCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_zip_part_downloaded") {
                    return .governancePolicyZipPartDownloaded(try Dropbox.TeamLogEventTypeArgGovernancePolicyZipPartDownloaded.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_activate_a_hold") {
                    return .legalHoldsActivateAHold(try Dropbox.TeamLogEventTypeArgLegalHoldsActivateAHold.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_add_members") { return .legalHoldsAddMembers(try Dropbox.TeamLogEventTypeArgLegalHoldsAddMembers.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("legal_holds_change_hold_details") {
                    return .legalHoldsChangeHoldDetails(try Dropbox.TeamLogEventTypeArgLegalHoldsChangeHoldDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_change_hold_name") {
                    return .legalHoldsChangeHoldName(try Dropbox.TeamLogEventTypeArgLegalHoldsChangeHoldName.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_export_a_hold") {
                    return .legalHoldsExportAHold(try Dropbox.TeamLogEventTypeArgLegalHoldsExportAHold.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_export_cancelled") {
                    return .legalHoldsExportCancelled(try Dropbox.TeamLogEventTypeArgLegalHoldsExportCancelled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_export_downloaded") {
                    return .legalHoldsExportDownloaded(try Dropbox.TeamLogEventTypeArgLegalHoldsExportDownloaded.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_export_removed") {
                    return .legalHoldsExportRemoved(try Dropbox.TeamLogEventTypeArgLegalHoldsExportRemoved.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_release_a_hold") {
                    return .legalHoldsReleaseAHold(try Dropbox.TeamLogEventTypeArgLegalHoldsReleaseAHold.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_remove_members") {
                    return .legalHoldsRemoveMembers(try Dropbox.TeamLogEventTypeArgLegalHoldsRemoveMembers.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_report_a_hold") {
                    return .legalHoldsReportAHold(try Dropbox.TeamLogEventTypeArgLegalHoldsReportAHold.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_change_ip_desktop") { return .deviceChangeIpDesktop(try Dropbox.TeamLogEventTypeArgDeviceChangeIpDesktop.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("device_change_ip_mobile") { return .deviceChangeIpMobile(try Dropbox.TeamLogEventTypeArgDeviceChangeIpMobile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("device_change_ip_web") { return .deviceChangeIpWeb(try Dropbox.TeamLogEventTypeArgDeviceChangeIpWeb.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("device_delete_on_unlink_fail") {
                    return .deviceDeleteOnUnlinkFail(try Dropbox.TeamLogEventTypeArgDeviceDeleteOnUnlinkFail.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_delete_on_unlink_success") {
                    return .deviceDeleteOnUnlinkSuccess(try Dropbox.TeamLogEventTypeArgDeviceDeleteOnUnlinkSuccess.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_link_fail") { return .deviceLinkFail(try Dropbox.TeamLogEventTypeArgDeviceLinkFail.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("device_link_success") { return .deviceLinkSuccess(try Dropbox.TeamLogEventTypeArgDeviceLinkSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("device_management_disabled") {
                    return .deviceManagementDisabled(try Dropbox.TeamLogEventTypeArgDeviceManagementDisabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_management_enabled") {
                    return .deviceManagementEnabled(try Dropbox.TeamLogEventTypeArgDeviceManagementEnabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_sync_backup_status_changed") {
                    return .deviceSyncBackupStatusChanged(try Dropbox.TeamLogEventTypeArgDeviceSyncBackupStatusChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_unlink") { return .deviceUnlink(try Dropbox.TeamLogEventTypeArgDeviceUnlink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dropbox_passwords_exported") {
                    return .dropboxPasswordsExported(try Dropbox.TeamLogEventTypeArgDropboxPasswordsExported.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dropbox_passwords_new_device_enrolled") {
                    return .dropboxPasswordsNewDeviceEnrolled(try Dropbox.TeamLogEventTypeArgDropboxPasswordsNewDeviceEnrolled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_refresh_auth_token") { return .emmRefreshAuthToken(try Dropbox.TeamLogEventTypeArgEmmRefreshAuthToken.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("external_drive_backup_eligibility_status_checked") {
                    return .externalDriveBackupEligibilityStatusChecked(try Dropbox.TeamLogEventTypeArgExternalDriveBackupEligibilityStatusChecked.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_drive_backup_status_changed") {
                    return .externalDriveBackupStatusChanged(try Dropbox.TeamLogEventTypeArgExternalDriveBackupStatusChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_change_availability") {
                    return .accountCaptureChangeAvailability(try Dropbox.TeamLogEventTypeArgAccountCaptureChangeAvailability.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_migrate_account") {
                    return .accountCaptureMigrateAccount(try Dropbox.TeamLogEventTypeArgAccountCaptureMigrateAccount.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_notification_emails_sent") {
                    return .accountCaptureNotificationEmailsSent(try Dropbox.TeamLogEventTypeArgAccountCaptureNotificationEmailsSent.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_relinquish_account") {
                    return .accountCaptureRelinquishAccount(try Dropbox.TeamLogEventTypeArgAccountCaptureRelinquishAccount.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("disabled_domain_invites") { return .disabledDomainInvites(try Dropbox.TeamLogEventTypeArgDisabledDomainInvites.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("domain_invites_approve_request_to_join_team") {
                    return .domainInvitesApproveRequestToJoinTeam(try Dropbox.TeamLogEventTypeArgDomainInvitesApproveRequestToJoinTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_decline_request_to_join_team") {
                    return .domainInvitesDeclineRequestToJoinTeam(try Dropbox.TeamLogEventTypeArgDomainInvitesDeclineRequestToJoinTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_email_existing_users") {
                    return .domainInvitesEmailExistingUsers(try Dropbox.TeamLogEventTypeArgDomainInvitesEmailExistingUsers.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_request_to_join_team") {
                    return .domainInvitesRequestToJoinTeam(try Dropbox.TeamLogEventTypeArgDomainInvitesRequestToJoinTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_set_invite_new_user_pref_to_no") {
                    return .domainInvitesSetInviteNewUserPrefToNo(try Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToNo.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_set_invite_new_user_pref_to_yes") {
                    return .domainInvitesSetInviteNewUserPrefToYes(try Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToYes.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_verification_add_domain_fail") {
                    return .domainVerificationAddDomainFail(try Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainFail.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_verification_add_domain_success") {
                    return .domainVerificationAddDomainSuccess(try Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainSuccess.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_verification_remove_domain") {
                    return .domainVerificationRemoveDomain(try Dropbox.TeamLogEventTypeArgDomainVerificationRemoveDomain.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("enabled_domain_invites") { return .enabledDomainInvites(try Dropbox.TeamLogEventTypeArgEnabledDomainInvites.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("encrypted_folder_cancel_team_key_rotation") {
                    return .encryptedFolderCancelTeamKeyRotation(try Dropbox.TeamLogEventTypeArgEncryptedFolderCancelTeamKeyRotation.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_enroll_backup_key") {
                    return .encryptedFolderEnrollBackupKey(try Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollBackupKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_enroll_client") {
                    return .encryptedFolderEnrollClient(try Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollClient.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_enroll_team") {
                    return .encryptedFolderEnrollTeam(try Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_finish_team_unenrollment") {
                    return .encryptedFolderFinishTeamUnenrollment(try Dropbox.TeamLogEventTypeArgEncryptedFolderFinishTeamUnenrollment.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_init_team_key_rotation") {
                    return .encryptedFolderInitTeamKeyRotation(try Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamKeyRotation.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_init_team_unenrollment") {
                    return .encryptedFolderInitTeamUnenrollment(try Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamUnenrollment.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_remove_backup_key") {
                    return .encryptedFolderRemoveBackupKey(try Dropbox.TeamLogEventTypeArgEncryptedFolderRemoveBackupKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_rotate_team_key") {
                    return .encryptedFolderRotateTeamKey(try Dropbox.TeamLogEventTypeArgEncryptedFolderRotateTeamKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_unenroll_client") {
                    return .encryptedFolderUnenrollClient(try Dropbox.TeamLogEventTypeArgEncryptedFolderUnenrollClient.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_activate_key") {
                    return .teamEncryptionKeyActivateKey(try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyActivateKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_cancel_key_deletion") {
                    return .teamEncryptionKeyCancelKeyDeletion(try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCancelKeyDeletion.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_create_key") {
                    return .teamEncryptionKeyCreateKey(try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCreateKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_deactivate_key") {
                    return .teamEncryptionKeyDeactivateKey(try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDeactivateKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_delete_key") {
                    return .teamEncryptionKeyDeleteKey(try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDeleteKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_disable_key") {
                    return .teamEncryptionKeyDisableKey(try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDisableKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_enable_key") {
                    return .teamEncryptionKeyEnableKey(try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyEnableKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_rotate_key") {
                    return .teamEncryptionKeyRotateKey(try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyRotateKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_schedule_key_deletion") {
                    return .teamEncryptionKeyScheduleKeyDeletion(try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyScheduleKeyDeletion.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("apply_naming_convention") { return .applyNamingConvention(try Dropbox.TeamLogEventTypeArgApplyNamingConvention.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("create_folder") { return .createFolder(try Dropbox.TeamLogEventTypeArgCreateFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_add") { return .fileAdd(try Dropbox.TeamLogEventTypeArgFileAdd.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_add_from_automation") { return .fileAddFromAutomation(try Dropbox.TeamLogEventTypeArgFileAddFromAutomation.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_copy") { return .fileCopy(try Dropbox.TeamLogEventTypeArgFileCopy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_delete") { return .fileDelete(try Dropbox.TeamLogEventTypeArgFileDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_download") { return .fileDownload(try Dropbox.TeamLogEventTypeArgFileDownload.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_edit") { return .fileEdit(try Dropbox.TeamLogEventTypeArgFileEdit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_get_copy_reference") { return .fileGetCopyReference(try Dropbox.TeamLogEventTypeArgFileGetCopyReference.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_locking_lock_status_changed") {
                    return .fileLockingLockStatusChanged(try Dropbox.TeamLogEventTypeArgFileLockingLockStatusChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_move") { return .fileMove(try Dropbox.TeamLogEventTypeArgFileMove.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_permanently_delete") { return .filePermanentlyDelete(try Dropbox.TeamLogEventTypeArgFilePermanentlyDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_preview") { return .filePreview(try Dropbox.TeamLogEventTypeArgFilePreview.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_rename") { return .fileRename(try Dropbox.TeamLogEventTypeArgFileRename.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_restore") { return .fileRestore(try Dropbox.TeamLogEventTypeArgFileRestore.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_revert") { return .fileRevert(try Dropbox.TeamLogEventTypeArgFileRevert.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_rollback_changes") { return .fileRollbackChanges(try Dropbox.TeamLogEventTypeArgFileRollbackChanges.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_save_copy_reference") { return .fileSaveCopyReference(try Dropbox.TeamLogEventTypeArgFileSaveCopyReference.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder_overview_description_changed") {
                    return .folderOverviewDescriptionChanged(try Dropbox.TeamLogEventTypeArgFolderOverviewDescriptionChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folder_overview_item_pinned") {
                    return .folderOverviewItemPinned(try Dropbox.TeamLogEventTypeArgFolderOverviewItemPinned.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folder_overview_item_unpinned") {
                    return .folderOverviewItemUnpinned(try Dropbox.TeamLogEventTypeArgFolderOverviewItemUnpinned.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_file_downloaded") {
                    return .mediaHubFileDownloaded(try Dropbox.TeamLogEventTypeArgMediaHubFileDownloaded.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("object_label_added") { return .objectLabelAdded(try Dropbox.TeamLogEventTypeArgObjectLabelAdded.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("object_label_removed") { return .objectLabelRemoved(try Dropbox.TeamLogEventTypeArgObjectLabelRemoved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("object_label_updated_value") {
                    return .objectLabelUpdatedValue(try Dropbox.TeamLogEventTypeArgObjectLabelUpdatedValue.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("organize_folder_with_tidy") {
                    return .organizeFolderWithTidy(try Dropbox.TeamLogEventTypeArgOrganizeFolderWithTidy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_file_delete") { return .replayFileDelete(try Dropbox.TeamLogEventTypeArgReplayFileDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("replay_file_downloaded") { return .replayFileDownloaded(try Dropbox.TeamLogEventTypeArgReplayFileDownloaded.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("replay_team_project_created") {
                    return .replayTeamProjectCreated(try Dropbox.TeamLogEventTypeArgReplayTeamProjectCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("rewind_folder") { return .rewindFolder(try Dropbox.TeamLogEventTypeArgRewindFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("undo_naming_convention") { return .undoNamingConvention(try Dropbox.TeamLogEventTypeArgUndoNamingConvention.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("undo_organize_folder_with_tidy") {
                    return .undoOrganizeFolderWithTidy(try Dropbox.TeamLogEventTypeArgUndoOrganizeFolderWithTidy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("user_tags_added") { return .userTagsAdded(try Dropbox.TeamLogEventTypeArgUserTagsAdded.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_tags_removed") { return .userTagsRemoved(try Dropbox.TeamLogEventTypeArgUserTagsRemoved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("email_ingest_receive_file") {
                    return .emailIngestReceiveFile(try Dropbox.TeamLogEventTypeArgEmailIngestReceiveFile.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_request_auto_close") { return .fileRequestAutoClose(try Dropbox.TeamLogEventTypeArgFileRequestAutoClose.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_request_change") { return .fileRequestChange(try Dropbox.TeamLogEventTypeArgFileRequestChange.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_request_close") { return .fileRequestClose(try Dropbox.TeamLogEventTypeArgFileRequestClose.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_request_create") { return .fileRequestCreate(try Dropbox.TeamLogEventTypeArgFileRequestCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_request_delete") { return .fileRequestDelete(try Dropbox.TeamLogEventTypeArgFileRequestDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_request_receive_file") {
                    return .fileRequestReceiveFile(try Dropbox.TeamLogEventTypeArgFileRequestReceiveFile.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_add_external_id") { return .groupAddExternalId(try Dropbox.TeamLogEventTypeArgGroupAddExternalId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_add_member") { return .groupAddMember(try Dropbox.TeamLogEventTypeArgGroupAddMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_change_external_id") { return .groupChangeExternalId(try Dropbox.TeamLogEventTypeArgGroupChangeExternalId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_change_management_type") {
                    return .groupChangeManagementType(try Dropbox.TeamLogEventTypeArgGroupChangeManagementType.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_change_member_role") { return .groupChangeMemberRole(try Dropbox.TeamLogEventTypeArgGroupChangeMemberRole.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_create") { return .groupCreate(try Dropbox.TeamLogEventTypeArgGroupCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_delete") { return .groupDelete(try Dropbox.TeamLogEventTypeArgGroupDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_description_updated") {
                    return .groupDescriptionUpdated(try Dropbox.TeamLogEventTypeArgGroupDescriptionUpdated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_external_sharing_setting_override_changed") {
                    return .groupExternalSharingSettingOverrideChanged(try Dropbox.TeamLogEventTypeArgGroupExternalSharingSettingOverrideChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_join_policy_updated") {
                    return .groupJoinPolicyUpdated(try Dropbox.TeamLogEventTypeArgGroupJoinPolicyUpdated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_moved") { return .groupMoved(try Dropbox.TeamLogEventTypeArgGroupMoved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_remove_external_id") { return .groupRemoveExternalId(try Dropbox.TeamLogEventTypeArgGroupRemoveExternalId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_remove_member") { return .groupRemoveMember(try Dropbox.TeamLogEventTypeArgGroupRemoveMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_rename") { return .groupRename(try Dropbox.TeamLogEventTypeArgGroupRename.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("account_lock_or_unlocked") { return .accountLockOrUnlocked(try Dropbox.TeamLogEventTypeArgAccountLockOrUnlocked.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("emm_error") { return .emmError(try Dropbox.TeamLogEventTypeArgEmmError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("guest_admin_signed_in_via_trusted_teams") {
                    return .guestAdminSignedInViaTrustedTeams(try Dropbox.TeamLogEventTypeArgGuestAdminSignedInViaTrustedTeams.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("guest_admin_signed_out_via_trusted_teams") {
                    return .guestAdminSignedOutViaTrustedTeams(try Dropbox.TeamLogEventTypeArgGuestAdminSignedOutViaTrustedTeams.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("login_fail") { return .loginFail(try Dropbox.TeamLogEventTypeArgLoginFail.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("login_success") { return .loginSuccess(try Dropbox.TeamLogEventTypeArgLoginSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("logout") { return .logout(try Dropbox.TeamLogEventTypeArgLogout.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("reseller_support_session_end") {
                    return .resellerSupportSessionEnd(try Dropbox.TeamLogEventTypeArgResellerSupportSessionEnd.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("reseller_support_session_start") {
                    return .resellerSupportSessionStart(try Dropbox.TeamLogEventTypeArgResellerSupportSessionStart.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_in_as_session_end") { return .signInAsSessionEnd(try Dropbox.TeamLogEventTypeArgSignInAsSessionEnd.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sign_in_as_session_start") { return .signInAsSessionStart(try Dropbox.TeamLogEventTypeArgSignInAsSessionStart.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_error") { return .ssoError(try Dropbox.TeamLogEventTypeArgSsoError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("addon_assigned") { return .addonAssigned(try Dropbox.TeamLogEventTypeArgAddonAssigned.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("addon_removed") { return .addonRemoved(try Dropbox.TeamLogEventTypeArgAddonRemoved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("backup_admin_invitation_sent") {
                    return .backupAdminInvitationSent(try Dropbox.TeamLogEventTypeArgBackupAdminInvitationSent.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("backup_invitation_opened") {
                    return .backupInvitationOpened(try Dropbox.TeamLogEventTypeArgBackupInvitationOpened.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("create_team_invite_link") { return .createTeamInviteLink(try Dropbox.TeamLogEventTypeArgCreateTeamInviteLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("delete_team_invite_link") { return .deleteTeamInviteLink(try Dropbox.TeamLogEventTypeArgDeleteTeamInviteLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_add_external_id") { return .memberAddExternalId(try Dropbox.TeamLogEventTypeArgMemberAddExternalId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_add_name") { return .memberAddName(try Dropbox.TeamLogEventTypeArgMemberAddName.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_change_admin_role") { return .memberChangeAdminRole(try Dropbox.TeamLogEventTypeArgMemberChangeAdminRole.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_change_email") { return .memberChangeEmail(try Dropbox.TeamLogEventTypeArgMemberChangeEmail.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_change_external_id") {
                    return .memberChangeExternalId(try Dropbox.TeamLogEventTypeArgMemberChangeExternalId.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_change_membership_type") {
                    return .memberChangeMembershipType(try Dropbox.TeamLogEventTypeArgMemberChangeMembershipType.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_change_name") { return .memberChangeName(try Dropbox.TeamLogEventTypeArgMemberChangeName.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_change_reseller_role") {
                    return .memberChangeResellerRole(try Dropbox.TeamLogEventTypeArgMemberChangeResellerRole.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_change_status") { return .memberChangeStatus(try Dropbox.TeamLogEventTypeArgMemberChangeStatus.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_delete_manual_contacts") {
                    return .memberDeleteManualContacts(try Dropbox.TeamLogEventTypeArgMemberDeleteManualContacts.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_delete_profile_photo") {
                    return .memberDeleteProfilePhoto(try Dropbox.TeamLogEventTypeArgMemberDeleteProfilePhoto.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_folder_contents_accessed") {
                    return .memberFolderContentsAccessed(try Dropbox.TeamLogEventTypeArgMemberFolderContentsAccessed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_permanently_delete_account_contents") {
                    return .memberPermanentlyDeleteAccountContents(try Dropbox.TeamLogEventTypeArgMemberPermanentlyDeleteAccountContents.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_remove_external_id") {
                    return .memberRemoveExternalId(try Dropbox.TeamLogEventTypeArgMemberRemoveExternalId.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_set_profile_photo") { return .memberSetProfilePhoto(try Dropbox.TeamLogEventTypeArgMemberSetProfilePhoto.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_space_limits_add_custom_quota") {
                    return .memberSpaceLimitsAddCustomQuota(try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsAddCustomQuota.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_change_custom_quota") {
                    return .memberSpaceLimitsChangeCustomQuota(try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCustomQuota.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_change_status") {
                    return .memberSpaceLimitsChangeStatus(try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeStatus.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_remove_custom_quota") {
                    return .memberSpaceLimitsRemoveCustomQuota(try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsRemoveCustomQuota.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_suggest") { return .memberSuggest(try Dropbox.TeamLogEventTypeArgMemberSuggest.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_transfer_account_contents") {
                    return .memberTransferAccountContents(try Dropbox.TeamLogEventTypeArgMemberTransferAccountContents.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("pending_secondary_email_added") {
                    return .pendingSecondaryEmailAdded(try Dropbox.TeamLogEventTypeArgPendingSecondaryEmailAdded.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("product_assigned_to_member") {
                    return .productAssignedToMember(try Dropbox.TeamLogEventTypeArgProductAssignedToMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("product_removed_from_member") {
                    return .productRemovedFromMember(try Dropbox.TeamLogEventTypeArgProductRemovedFromMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("secondary_email_deleted") { return .secondaryEmailDeleted(try Dropbox.TeamLogEventTypeArgSecondaryEmailDeleted.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("secondary_email_verified") {
                    return .secondaryEmailVerified(try Dropbox.TeamLogEventTypeArgSecondaryEmailVerified.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("secondary_mails_policy_changed") {
                    return .secondaryMailsPolicyChanged(try Dropbox.TeamLogEventTypeArgSecondaryMailsPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("binder_add_page") { return .binderAddPage(try Dropbox.TeamLogEventTypeArgBinderAddPage.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_add_section") { return .binderAddSection(try Dropbox.TeamLogEventTypeArgBinderAddSection.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_remove_page") { return .binderRemovePage(try Dropbox.TeamLogEventTypeArgBinderRemovePage.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_remove_section") { return .binderRemoveSection(try Dropbox.TeamLogEventTypeArgBinderRemoveSection.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_rename_page") { return .binderRenamePage(try Dropbox.TeamLogEventTypeArgBinderRenamePage.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_rename_section") { return .binderRenameSection(try Dropbox.TeamLogEventTypeArgBinderRenameSection.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_reorder_page") { return .binderReorderPage(try Dropbox.TeamLogEventTypeArgBinderReorderPage.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_reorder_section") { return .binderReorderSection(try Dropbox.TeamLogEventTypeArgBinderReorderSection.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_content_add_member") { return .paperContentAddMember(try Dropbox.TeamLogEventTypeArgPaperContentAddMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_content_add_to_folder") {
                    return .paperContentAddToFolder(try Dropbox.TeamLogEventTypeArgPaperContentAddToFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_archive") { return .paperContentArchive(try Dropbox.TeamLogEventTypeArgPaperContentArchive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_content_create") { return .paperContentCreate(try Dropbox.TeamLogEventTypeArgPaperContentCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_content_permanently_delete") {
                    return .paperContentPermanentlyDelete(try Dropbox.TeamLogEventTypeArgPaperContentPermanentlyDelete.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_remove_from_folder") {
                    return .paperContentRemoveFromFolder(try Dropbox.TeamLogEventTypeArgPaperContentRemoveFromFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_remove_member") {
                    return .paperContentRemoveMember(try Dropbox.TeamLogEventTypeArgPaperContentRemoveMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_rename") { return .paperContentRename(try Dropbox.TeamLogEventTypeArgPaperContentRename.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_content_restore") { return .paperContentRestore(try Dropbox.TeamLogEventTypeArgPaperContentRestore.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_add_comment") { return .paperDocAddComment(try Dropbox.TeamLogEventTypeArgPaperDocAddComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_change_member_role") {
                    return .paperDocChangeMemberRole(try Dropbox.TeamLogEventTypeArgPaperDocChangeMemberRole.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_change_sharing_policy") {
                    return .paperDocChangeSharingPolicy(try Dropbox.TeamLogEventTypeArgPaperDocChangeSharingPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_change_subscription") {
                    return .paperDocChangeSubscription(try Dropbox.TeamLogEventTypeArgPaperDocChangeSubscription.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_deleted") { return .paperDocDeleted(try Dropbox.TeamLogEventTypeArgPaperDocDeleted.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_delete_comment") { return .paperDocDeleteComment(try Dropbox.TeamLogEventTypeArgPaperDocDeleteComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_download") { return .paperDocDownload(try Dropbox.TeamLogEventTypeArgPaperDocDownload.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_edit") { return .paperDocEdit(try Dropbox.TeamLogEventTypeArgPaperDocEdit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_edit_comment") { return .paperDocEditComment(try Dropbox.TeamLogEventTypeArgPaperDocEditComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_followed") { return .paperDocFollowed(try Dropbox.TeamLogEventTypeArgPaperDocFollowed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_mention") { return .paperDocMention(try Dropbox.TeamLogEventTypeArgPaperDocMention.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_ownership_changed") {
                    return .paperDocOwnershipChanged(try Dropbox.TeamLogEventTypeArgPaperDocOwnershipChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_request_access") { return .paperDocRequestAccess(try Dropbox.TeamLogEventTypeArgPaperDocRequestAccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_resolve_comment") {
                    return .paperDocResolveComment(try Dropbox.TeamLogEventTypeArgPaperDocResolveComment.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_revert") { return .paperDocRevert(try Dropbox.TeamLogEventTypeArgPaperDocRevert.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_slack_share") { return .paperDocSlackShare(try Dropbox.TeamLogEventTypeArgPaperDocSlackShare.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_team_invite") { return .paperDocTeamInvite(try Dropbox.TeamLogEventTypeArgPaperDocTeamInvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_trashed") { return .paperDocTrashed(try Dropbox.TeamLogEventTypeArgPaperDocTrashed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_unresolve_comment") {
                    return .paperDocUnresolveComment(try Dropbox.TeamLogEventTypeArgPaperDocUnresolveComment.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_untrashed") { return .paperDocUntrashed(try Dropbox.TeamLogEventTypeArgPaperDocUntrashed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_view") { return .paperDocView(try Dropbox.TeamLogEventTypeArgPaperDocView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_external_view_allow") {
                    return .paperExternalViewAllow(try Dropbox.TeamLogEventTypeArgPaperExternalViewAllow.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_external_view_default_team") {
                    return .paperExternalViewDefaultTeam(try Dropbox.TeamLogEventTypeArgPaperExternalViewDefaultTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_external_view_forbid") {
                    return .paperExternalViewForbid(try Dropbox.TeamLogEventTypeArgPaperExternalViewForbid.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_folder_change_subscription") {
                    return .paperFolderChangeSubscription(try Dropbox.TeamLogEventTypeArgPaperFolderChangeSubscription.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_folder_deleted") { return .paperFolderDeleted(try Dropbox.TeamLogEventTypeArgPaperFolderDeleted.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_folder_followed") { return .paperFolderFollowed(try Dropbox.TeamLogEventTypeArgPaperFolderFollowed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_folder_team_invite") { return .paperFolderTeamInvite(try Dropbox.TeamLogEventTypeArgPaperFolderTeamInvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_published_link_change_permission") {
                    return .paperPublishedLinkChangePermission(try Dropbox.TeamLogEventTypeArgPaperPublishedLinkChangePermission.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_published_link_create") {
                    return .paperPublishedLinkCreate(try Dropbox.TeamLogEventTypeArgPaperPublishedLinkCreate.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_published_link_disabled") {
                    return .paperPublishedLinkDisabled(try Dropbox.TeamLogEventTypeArgPaperPublishedLinkDisabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_published_link_view") {
                    return .paperPublishedLinkView(try Dropbox.TeamLogEventTypeArgPaperPublishedLinkView.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("password_change") { return .passwordChange(try Dropbox.TeamLogEventTypeArgPasswordChange.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password_reset") { return .passwordReset(try Dropbox.TeamLogEventTypeArgPasswordReset.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password_reset_all") { return .passwordResetAll(try Dropbox.TeamLogEventTypeArgPasswordResetAll.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_action_add_collaborator") {
                    return .protectActionAddCollaborator(try Dropbox.TeamLogEventTypeArgProtectActionAddCollaborator.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_add_link") { return .protectActionAddLink(try Dropbox.TeamLogEventTypeArgProtectActionAddLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_action_delete") { return .protectActionDelete(try Dropbox.TeamLogEventTypeArgProtectActionDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_action_export") { return .protectActionExport(try Dropbox.TeamLogEventTypeArgProtectActionExport.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_action_remove_collaborator") {
                    return .protectActionRemoveCollaborator(try Dropbox.TeamLogEventTypeArgProtectActionRemoveCollaborator.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_remove_domains") {
                    return .protectActionRemoveDomains(try Dropbox.TeamLogEventTypeArgProtectActionRemoveDomains.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_remove_link") {
                    return .protectActionRemoveLink(try Dropbox.TeamLogEventTypeArgProtectActionRemoveLink.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_stop_sharing") {
                    return .protectActionStopSharing(try Dropbox.TeamLogEventTypeArgProtectActionStopSharing.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_created") {
                    return .protectCustomDataTypeCreated(try Dropbox.TeamLogEventTypeArgProtectCustomDataTypeCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_deleted") {
                    return .protectCustomDataTypeDeleted(try Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDeleted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_disabled") {
                    return .protectCustomDataTypeDisabled(try Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDisabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_enabled") {
                    return .protectCustomDataTypeEnabled(try Dropbox.TeamLogEventTypeArgProtectCustomDataTypeEnabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_modified") {
                    return .protectCustomDataTypeModified(try Dropbox.TeamLogEventTypeArgProtectCustomDataTypeModified.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_internal_domains_changed") {
                    return .protectInternalDomainsChanged(try Dropbox.TeamLogEventTypeArgProtectInternalDomainsChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_policy_activated") {
                    return .protectPolicyActivated(try Dropbox.TeamLogEventTypeArgProtectPolicyActivated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_policy_deactivated") {
                    return .protectPolicyDeactivated(try Dropbox.TeamLogEventTypeArgProtectPolicyDeactivated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_policy_scheduled") {
                    return .protectPolicyScheduled(try Dropbox.TeamLogEventTypeArgProtectPolicyScheduled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_policy_updated") { return .protectPolicyUpdated(try Dropbox.TeamLogEventTypeArgProtectPolicyUpdated.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_report_view") { return .protectReportView(try Dropbox.TeamLogEventTypeArgProtectReportView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_trusted_collaborators_list_created") {
                    return .protectTrustedCollaboratorsListCreated(try Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_trusted_collaborators_list_deleted") {
                    return .protectTrustedCollaboratorsListDeleted(try Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListDeleted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_trusted_collaborators_list_modified") {
                    return .protectTrustedCollaboratorsListModified(try Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListModified.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("classification_create_report") {
                    return .classificationCreateReport(try Dropbox.TeamLogEventTypeArgClassificationCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("classification_create_report_fail") {
                    return .classificationCreateReportFail(try Dropbox.TeamLogEventTypeArgClassificationCreateReportFail.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_create_exceptions_report") {
                    return .emmCreateExceptionsReport(try Dropbox.TeamLogEventTypeArgEmmCreateExceptionsReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_create_usage_report") { return .emmCreateUsageReport(try Dropbox.TeamLogEventTypeArgEmmCreateUsageReport.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("export_members_report") { return .exportMembersReport(try Dropbox.TeamLogEventTypeArgExportMembersReport.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("export_members_report_fail") {
                    return .exportMembersReportFail(try Dropbox.TeamLogEventTypeArgExportMembersReportFail.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_sharing_create_report") {
                    return .externalSharingCreateReport(try Dropbox.TeamLogEventTypeArgExternalSharingCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_sharing_report_failed") {
                    return .externalSharingReportFailed(try Dropbox.TeamLogEventTypeArgExternalSharingReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_access_details_create_report") {
                    return .memberAccessDetailsCreateReport(try Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_access_details_create_report_failed") {
                    return .memberAccessDetailsCreateReportFailed(try Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_expiration_link_gen_create_report") {
                    return .noExpirationLinkGenCreateReport(try Dropbox.TeamLogEventTypeArgNoExpirationLinkGenCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_expiration_link_gen_report_failed") {
                    return .noExpirationLinkGenReportFailed(try Dropbox.TeamLogEventTypeArgNoExpirationLinkGenReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_password_link_gen_create_report") {
                    return .noPasswordLinkGenCreateReport(try Dropbox.TeamLogEventTypeArgNoPasswordLinkGenCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_password_link_gen_report_failed") {
                    return .noPasswordLinkGenReportFailed(try Dropbox.TeamLogEventTypeArgNoPasswordLinkGenReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_password_link_view_create_report") {
                    return .noPasswordLinkViewCreateReport(try Dropbox.TeamLogEventTypeArgNoPasswordLinkViewCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_password_link_view_report_failed") {
                    return .noPasswordLinkViewReportFailed(try Dropbox.TeamLogEventTypeArgNoPasswordLinkViewReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("outdated_link_view_create_report") {
                    return .outdatedLinkViewCreateReport(try Dropbox.TeamLogEventTypeArgOutdatedLinkViewCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("outdated_link_view_report_failed") {
                    return .outdatedLinkViewReportFailed(try Dropbox.TeamLogEventTypeArgOutdatedLinkViewReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_admin_export_start") { return .paperAdminExportStart(try Dropbox.TeamLogEventTypeArgPaperAdminExportStart.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("ransomware_alert_create_report") {
                    return .ransomwareAlertCreateReport(try Dropbox.TeamLogEventTypeArgRansomwareAlertCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ransomware_alert_create_report_failed") {
                    return .ransomwareAlertCreateReportFailed(try Dropbox.TeamLogEventTypeArgRansomwareAlertCreateReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folders_create_report") {
                    return .sharedFoldersCreateReport(try Dropbox.TeamLogEventTypeArgSharedFoldersCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folders_create_report_failed") {
                    return .sharedFoldersCreateReportFailed(try Dropbox.TeamLogEventTypeArgSharedFoldersCreateReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("smart_sync_create_admin_privilege_report") {
                    return .smartSyncCreateAdminPrivilegeReport(try Dropbox.TeamLogEventTypeArgSmartSyncCreateAdminPrivilegeReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_activity_create_report") {
                    return .teamActivityCreateReport(try Dropbox.TeamLogEventTypeArgTeamActivityCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_activity_create_report_fail") {
                    return .teamActivityCreateReportFail(try Dropbox.TeamLogEventTypeArgTeamActivityCreateReportFail.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folders_create_report") {
                    return .teamFoldersCreateReport(try Dropbox.TeamLogEventTypeArgTeamFoldersCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folders_create_report_failed") {
                    return .teamFoldersCreateReportFailed(try Dropbox.TeamLogEventTypeArgTeamFoldersCreateReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_storage_create_report") {
                    return .teamStorageCreateReport(try Dropbox.TeamLogEventTypeArgTeamStorageCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_storage_create_report_failed") {
                    return .teamStorageCreateReportFailed(try Dropbox.TeamLogEventTypeArgTeamStorageCreateReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("collection_share") { return .collectionShare(try Dropbox.TeamLogEventTypeArgCollectionShare.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_transfers_file_add") { return .fileTransfersFileAdd(try Dropbox.TeamLogEventTypeArgFileTransfersFileAdd.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_transfers_transfer_delete") {
                    return .fileTransfersTransferDelete(try Dropbox.TeamLogEventTypeArgFileTransfersTransferDelete.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_transfer_download") {
                    return .fileTransfersTransferDownload(try Dropbox.TeamLogEventTypeArgFileTransfersTransferDownload.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_transfer_send") {
                    return .fileTransfersTransferSend(try Dropbox.TeamLogEventTypeArgFileTransfersTransferSend.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_transfer_view") {
                    return .fileTransfersTransferView(try Dropbox.TeamLogEventTypeArgFileTransfersTransferView.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_project_team_add") {
                    return .mediaHubProjectTeamAdd(try Dropbox.TeamLogEventTypeArgMediaHubProjectTeamAdd.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_project_team_delete") {
                    return .mediaHubProjectTeamDelete(try Dropbox.TeamLogEventTypeArgMediaHubProjectTeamDelete.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_project_team_role_changed") {
                    return .mediaHubProjectTeamRoleChanged(try Dropbox.TeamLogEventTypeArgMediaHubProjectTeamRoleChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_shared_link_audience_changed") {
                    return .mediaHubSharedLinkAudienceChanged(try Dropbox.TeamLogEventTypeArgMediaHubSharedLinkAudienceChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_shared_link_created") {
                    return .mediaHubSharedLinkCreated(try Dropbox.TeamLogEventTypeArgMediaHubSharedLinkCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_shared_link_download_setting_changed") {
                    return .mediaHubSharedLinkDownloadSettingChanged(try Dropbox.TeamLogEventTypeArgMediaHubSharedLinkDownloadSettingChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_shared_link_revoked") {
                    return .mediaHubSharedLinkRevoked(try Dropbox.TeamLogEventTypeArgMediaHubSharedLinkRevoked.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("note_acl_invite_only") { return .noteAclInviteOnly(try Dropbox.TeamLogEventTypeArgNoteAclInviteOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("note_acl_link") { return .noteAclLink(try Dropbox.TeamLogEventTypeArgNoteAclLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("note_acl_team_link") { return .noteAclTeamLink(try Dropbox.TeamLogEventTypeArgNoteAclTeamLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("note_shared") { return .noteShared(try Dropbox.TeamLogEventTypeArgNoteShared.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("note_share_receive") { return .noteShareReceive(try Dropbox.TeamLogEventTypeArgNoteShareReceive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("open_note_shared") { return .openNoteShared(try Dropbox.TeamLogEventTypeArgOpenNoteShared.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("replay_file_shared_link_created") {
                    return .replayFileSharedLinkCreated(try Dropbox.TeamLogEventTypeArgReplayFileSharedLinkCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_file_shared_link_modified") {
                    return .replayFileSharedLinkModified(try Dropbox.TeamLogEventTypeArgReplayFileSharedLinkModified.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_project_team_add") { return .replayProjectTeamAdd(try Dropbox.TeamLogEventTypeArgReplayProjectTeamAdd.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("replay_project_team_delete") {
                    return .replayProjectTeamDelete(try Dropbox.TeamLogEventTypeArgReplayProjectTeamDelete.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_file_added") {
                    return .sendAndTrackFileAdded(try Dropbox.TeamLogEventTypeArgSendAndTrackFileAdded.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_file_renamed") {
                    return .sendAndTrackFileRenamed(try Dropbox.TeamLogEventTypeArgSendAndTrackFileRenamed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_file_updated") {
                    return .sendAndTrackFileUpdated(try Dropbox.TeamLogEventTypeArgSendAndTrackFileUpdated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_link_created") {
                    return .sendAndTrackLinkCreated(try Dropbox.TeamLogEventTypeArgSendAndTrackLinkCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_link_deleted") {
                    return .sendAndTrackLinkDeleted(try Dropbox.TeamLogEventTypeArgSendAndTrackLinkDeleted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_link_updated") {
                    return .sendAndTrackLinkUpdated(try Dropbox.TeamLogEventTypeArgSendAndTrackLinkUpdated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_link_viewed") {
                    return .sendAndTrackLinkViewed(try Dropbox.TeamLogEventTypeArgSendAndTrackLinkViewed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_removed_file_and_associated_links") {
                    return .sendAndTrackRemovedFileAndAssociatedLinks(try Dropbox.TeamLogEventTypeArgSendAndTrackRemovedFileAndAssociatedLinks.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_add_group") { return .sfAddGroup(try Dropbox.TeamLogEventTypeArgSfAddGroup.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_allow_non_members_to_view_shared_links") {
                    return .sfAllowNonMembersToViewSharedLinks(try Dropbox.TeamLogEventTypeArgSfAllowNonMembersToViewSharedLinks.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_external_invite_warn") { return .sfExternalInviteWarn(try Dropbox.TeamLogEventTypeArgSfExternalInviteWarn.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_fb_invite") { return .sfFbInvite(try Dropbox.TeamLogEventTypeArgSfFbInvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_fb_invite_change_role") { return .sfFbInviteChangeRole(try Dropbox.TeamLogEventTypeArgSfFbInviteChangeRole.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_fb_uninvite") { return .sfFbUninvite(try Dropbox.TeamLogEventTypeArgSfFbUninvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_invite_group") { return .sfInviteGroup(try Dropbox.TeamLogEventTypeArgSfInviteGroup.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_team_grant_access") { return .sfTeamGrantAccess(try Dropbox.TeamLogEventTypeArgSfTeamGrantAccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_team_invite") { return .sfTeamInvite(try Dropbox.TeamLogEventTypeArgSfTeamInvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_team_invite_change_role") {
                    return .sfTeamInviteChangeRole(try Dropbox.TeamLogEventTypeArgSfTeamInviteChangeRole.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_team_join") { return .sfTeamJoin(try Dropbox.TeamLogEventTypeArgSfTeamJoin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_team_join_from_oob_link") {
                    return .sfTeamJoinFromOobLink(try Dropbox.TeamLogEventTypeArgSfTeamJoinFromOobLink.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_team_uninvite") { return .sfTeamUninvite(try Dropbox.TeamLogEventTypeArgSfTeamUninvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_content_add_invitees") {
                    return .sharedContentAddInvitees(try Dropbox.TeamLogEventTypeArgSharedContentAddInvitees.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_add_link_expiry") {
                    return .sharedContentAddLinkExpiry(try Dropbox.TeamLogEventTypeArgSharedContentAddLinkExpiry.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_add_link_password") {
                    return .sharedContentAddLinkPassword(try Dropbox.TeamLogEventTypeArgSharedContentAddLinkPassword.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_add_member") {
                    return .sharedContentAddMember(try Dropbox.TeamLogEventTypeArgSharedContentAddMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_downloads_policy") {
                    return .sharedContentChangeDownloadsPolicy(try Dropbox.TeamLogEventTypeArgSharedContentChangeDownloadsPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_invitee_role") {
                    return .sharedContentChangeInviteeRole(try Dropbox.TeamLogEventTypeArgSharedContentChangeInviteeRole.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_link_audience") {
                    return .sharedContentChangeLinkAudience(try Dropbox.TeamLogEventTypeArgSharedContentChangeLinkAudience.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_link_expiry") {
                    return .sharedContentChangeLinkExpiry(try Dropbox.TeamLogEventTypeArgSharedContentChangeLinkExpiry.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_link_password") {
                    return .sharedContentChangeLinkPassword(try Dropbox.TeamLogEventTypeArgSharedContentChangeLinkPassword.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_member_role") {
                    return .sharedContentChangeMemberRole(try Dropbox.TeamLogEventTypeArgSharedContentChangeMemberRole.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_viewer_info_policy") {
                    return .sharedContentChangeViewerInfoPolicy(try Dropbox.TeamLogEventTypeArgSharedContentChangeViewerInfoPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_claim_invitation") {
                    return .sharedContentClaimInvitation(try Dropbox.TeamLogEventTypeArgSharedContentClaimInvitation.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_copy") { return .sharedContentCopy(try Dropbox.TeamLogEventTypeArgSharedContentCopy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_content_download") { return .sharedContentDownload(try Dropbox.TeamLogEventTypeArgSharedContentDownload.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_content_relinquish_membership") {
                    return .sharedContentRelinquishMembership(try Dropbox.TeamLogEventTypeArgSharedContentRelinquishMembership.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_remove_invitees") {
                    return .sharedContentRemoveInvitees(try Dropbox.TeamLogEventTypeArgSharedContentRemoveInvitees.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_remove_link_expiry") {
                    return .sharedContentRemoveLinkExpiry(try Dropbox.TeamLogEventTypeArgSharedContentRemoveLinkExpiry.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_remove_link_password") {
                    return .sharedContentRemoveLinkPassword(try Dropbox.TeamLogEventTypeArgSharedContentRemoveLinkPassword.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_remove_member") {
                    return .sharedContentRemoveMember(try Dropbox.TeamLogEventTypeArgSharedContentRemoveMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_request_access") {
                    return .sharedContentRequestAccess(try Dropbox.TeamLogEventTypeArgSharedContentRequestAccess.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_restore_invitees") {
                    return .sharedContentRestoreInvitees(try Dropbox.TeamLogEventTypeArgSharedContentRestoreInvitees.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_restore_member") {
                    return .sharedContentRestoreMember(try Dropbox.TeamLogEventTypeArgSharedContentRestoreMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_unshare") { return .sharedContentUnshare(try Dropbox.TeamLogEventTypeArgSharedContentUnshare.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_content_view") { return .sharedContentView(try Dropbox.TeamLogEventTypeArgSharedContentView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_folder_change_link_policy") {
                    return .sharedFolderChangeLinkPolicy(try Dropbox.TeamLogEventTypeArgSharedFolderChangeLinkPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_change_members_inheritance_policy") {
                    return .sharedFolderChangeMembersInheritancePolicy(try Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersInheritancePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_change_members_management_policy") {
                    return .sharedFolderChangeMembersManagementPolicy(try Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersManagementPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_change_members_policy") {
                    return .sharedFolderChangeMembersPolicy(try Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_create") { return .sharedFolderCreate(try Dropbox.TeamLogEventTypeArgSharedFolderCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_folder_decline_invitation") {
                    return .sharedFolderDeclineInvitation(try Dropbox.TeamLogEventTypeArgSharedFolderDeclineInvitation.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_mount") { return .sharedFolderMount(try Dropbox.TeamLogEventTypeArgSharedFolderMount.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_folder_nest") { return .sharedFolderNest(try Dropbox.TeamLogEventTypeArgSharedFolderNest.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_folder_transfer_membership") {
                    return .sharedFolderTransferMembership(try Dropbox.TeamLogEventTypeArgSharedFolderTransferMembership.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_transfer_ownership") {
                    return .sharedFolderTransferOwnership(try Dropbox.TeamLogEventTypeArgSharedFolderTransferOwnership.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_unmount") { return .sharedFolderUnmount(try Dropbox.TeamLogEventTypeArgSharedFolderUnmount.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_add_expiry") { return .sharedLinkAddExpiry(try Dropbox.TeamLogEventTypeArgSharedLinkAddExpiry.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_change_expiry") {
                    return .sharedLinkChangeExpiry(try Dropbox.TeamLogEventTypeArgSharedLinkChangeExpiry.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_change_visibility") {
                    return .sharedLinkChangeVisibility(try Dropbox.TeamLogEventTypeArgSharedLinkChangeVisibility.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_copy") { return .sharedLinkCopy(try Dropbox.TeamLogEventTypeArgSharedLinkCopy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_create") { return .sharedLinkCreate(try Dropbox.TeamLogEventTypeArgSharedLinkCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_disable") { return .sharedLinkDisable(try Dropbox.TeamLogEventTypeArgSharedLinkDisable.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_download") { return .sharedLinkDownload(try Dropbox.TeamLogEventTypeArgSharedLinkDownload.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_remove_expiry") {
                    return .sharedLinkRemoveExpiry(try Dropbox.TeamLogEventTypeArgSharedLinkRemoveExpiry.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_remove_visitor") {
                    return .sharedLinkRemoveVisitor(try Dropbox.TeamLogEventTypeArgSharedLinkRemoveVisitor.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_add_expiration") {
                    return .sharedLinkSettingsAddExpiration(try Dropbox.TeamLogEventTypeArgSharedLinkSettingsAddExpiration.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_add_password") {
                    return .sharedLinkSettingsAddPassword(try Dropbox.TeamLogEventTypeArgSharedLinkSettingsAddPassword.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_allow_download_disabled") {
                    return .sharedLinkSettingsAllowDownloadDisabled(try Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadDisabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_allow_download_enabled") {
                    return .sharedLinkSettingsAllowDownloadEnabled(try Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadEnabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_change_audience") {
                    return .sharedLinkSettingsChangeAudience(try Dropbox.TeamLogEventTypeArgSharedLinkSettingsChangeAudience.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_change_expiration") {
                    return .sharedLinkSettingsChangeExpiration(try Dropbox.TeamLogEventTypeArgSharedLinkSettingsChangeExpiration.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_change_password") {
                    return .sharedLinkSettingsChangePassword(try Dropbox.TeamLogEventTypeArgSharedLinkSettingsChangePassword.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_remove_expiration") {
                    return .sharedLinkSettingsRemoveExpiration(try Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemoveExpiration.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_remove_password") {
                    return .sharedLinkSettingsRemovePassword(try Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemovePassword.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_share") { return .sharedLinkShare(try Dropbox.TeamLogEventTypeArgSharedLinkShare.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_view") { return .sharedLinkView(try Dropbox.TeamLogEventTypeArgSharedLinkView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_note_opened") { return .sharedNoteOpened(try Dropbox.TeamLogEventTypeArgSharedNoteOpened.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shmodel_disable_downloads") {
                    return .shmodelDisableDownloads(try Dropbox.TeamLogEventTypeArgShmodelDisableDownloads.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shmodel_enable_downloads") {
                    return .shmodelEnableDownloads(try Dropbox.TeamLogEventTypeArgShmodelEnableDownloads.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shmodel_group_share") { return .shmodelGroupShare(try Dropbox.TeamLogEventTypeArgShmodelGroupShare.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_access_granted") { return .showcaseAccessGranted(try Dropbox.TeamLogEventTypeArgShowcaseAccessGranted.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_add_member") { return .showcaseAddMember(try Dropbox.TeamLogEventTypeArgShowcaseAddMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_archived") { return .showcaseArchived(try Dropbox.TeamLogEventTypeArgShowcaseArchived.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_created") { return .showcaseCreated(try Dropbox.TeamLogEventTypeArgShowcaseCreated.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_delete_comment") { return .showcaseDeleteComment(try Dropbox.TeamLogEventTypeArgShowcaseDeleteComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_edited") { return .showcaseEdited(try Dropbox.TeamLogEventTypeArgShowcaseEdited.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_edit_comment") { return .showcaseEditComment(try Dropbox.TeamLogEventTypeArgShowcaseEditComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_file_added") { return .showcaseFileAdded(try Dropbox.TeamLogEventTypeArgShowcaseFileAdded.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_file_download") { return .showcaseFileDownload(try Dropbox.TeamLogEventTypeArgShowcaseFileDownload.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_file_removed") { return .showcaseFileRemoved(try Dropbox.TeamLogEventTypeArgShowcaseFileRemoved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_file_view") { return .showcaseFileView(try Dropbox.TeamLogEventTypeArgShowcaseFileView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_permanently_deleted") {
                    return .showcasePermanentlyDeleted(try Dropbox.TeamLogEventTypeArgShowcasePermanentlyDeleted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_post_comment") { return .showcasePostComment(try Dropbox.TeamLogEventTypeArgShowcasePostComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_remove_member") { return .showcaseRemoveMember(try Dropbox.TeamLogEventTypeArgShowcaseRemoveMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_renamed") { return .showcaseRenamed(try Dropbox.TeamLogEventTypeArgShowcaseRenamed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_request_access") { return .showcaseRequestAccess(try Dropbox.TeamLogEventTypeArgShowcaseRequestAccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_resolve_comment") {
                    return .showcaseResolveComment(try Dropbox.TeamLogEventTypeArgShowcaseResolveComment.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_restored") { return .showcaseRestored(try Dropbox.TeamLogEventTypeArgShowcaseRestored.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_trashed") { return .showcaseTrashed(try Dropbox.TeamLogEventTypeArgShowcaseTrashed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_trashed_deprecated") {
                    return .showcaseTrashedDeprecated(try Dropbox.TeamLogEventTypeArgShowcaseTrashedDeprecated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_unresolve_comment") {
                    return .showcaseUnresolveComment(try Dropbox.TeamLogEventTypeArgShowcaseUnresolveComment.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_untrashed") { return .showcaseUntrashed(try Dropbox.TeamLogEventTypeArgShowcaseUntrashed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_untrashed_deprecated") {
                    return .showcaseUntrashedDeprecated(try Dropbox.TeamLogEventTypeArgShowcaseUntrashedDeprecated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_view") { return .showcaseView(try Dropbox.TeamLogEventTypeArgShowcaseView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sign_signature_request_canceled") {
                    return .signSignatureRequestCanceled(try Dropbox.TeamLogEventTypeArgSignSignatureRequestCanceled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_completed") {
                    return .signSignatureRequestCompleted(try Dropbox.TeamLogEventTypeArgSignSignatureRequestCompleted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_declined") {
                    return .signSignatureRequestDeclined(try Dropbox.TeamLogEventTypeArgSignSignatureRequestDeclined.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_opened") {
                    return .signSignatureRequestOpened(try Dropbox.TeamLogEventTypeArgSignSignatureRequestOpened.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_reminder_sent") {
                    return .signSignatureRequestReminderSent(try Dropbox.TeamLogEventTypeArgSignSignatureRequestReminderSent.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_sent") {
                    return .signSignatureRequestSent(try Dropbox.TeamLogEventTypeArgSignSignatureRequestSent.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_template_created") { return .signTemplateCreated(try Dropbox.TeamLogEventTypeArgSignTemplateCreated.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sign_template_shared") { return .signTemplateShared(try Dropbox.TeamLogEventTypeArgSignTemplateShared.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("risc_security_event") { return .riscSecurityEvent(try Dropbox.TeamLogEventTypeArgRiscSecurityEvent.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_add_cert") { return .ssoAddCert(try Dropbox.TeamLogEventTypeArgSsoAddCert.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_add_login_url") { return .ssoAddLoginUrl(try Dropbox.TeamLogEventTypeArgSsoAddLoginUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_add_logout_url") { return .ssoAddLogoutUrl(try Dropbox.TeamLogEventTypeArgSsoAddLogoutUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_change_cert") { return .ssoChangeCert(try Dropbox.TeamLogEventTypeArgSsoChangeCert.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_change_login_url") { return .ssoChangeLoginUrl(try Dropbox.TeamLogEventTypeArgSsoChangeLoginUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_change_logout_url") { return .ssoChangeLogoutUrl(try Dropbox.TeamLogEventTypeArgSsoChangeLogoutUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_change_saml_identity_mode") {
                    return .ssoChangeSamlIdentityMode(try Dropbox.TeamLogEventTypeArgSsoChangeSamlIdentityMode.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sso_remove_cert") { return .ssoRemoveCert(try Dropbox.TeamLogEventTypeArgSsoRemoveCert.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_remove_login_url") { return .ssoRemoveLoginUrl(try Dropbox.TeamLogEventTypeArgSsoRemoveLoginUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_remove_logout_url") { return .ssoRemoveLogoutUrl(try Dropbox.TeamLogEventTypeArgSsoRemoveLogoutUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("freeze_team_folder") { return .freezeTeamFolder(try Dropbox.TeamLogEventTypeArgFreezeTeamFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("retrieve_frozen_file") { return .retrieveFrozenFile(try Dropbox.TeamLogEventTypeArgRetrieveFrozenFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder_change_status") {
                    return .teamFolderChangeStatus(try Dropbox.TeamLogEventTypeArgTeamFolderChangeStatus.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_create") { return .teamFolderCreate(try Dropbox.TeamLogEventTypeArgTeamFolderCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder_downgrade") { return .teamFolderDowngrade(try Dropbox.TeamLogEventTypeArgTeamFolderDowngrade.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder_permanently_delete") {
                    return .teamFolderPermanentlyDelete(try Dropbox.TeamLogEventTypeArgTeamFolderPermanentlyDelete.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_rename") { return .teamFolderRename(try Dropbox.TeamLogEventTypeArgTeamFolderRename.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder_space_limits_change_caps_type") {
                    return .teamFolderSpaceLimitsChangeCapsType(try Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeCapsType.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_space_limits_change_limit") {
                    return .teamFolderSpaceLimitsChangeLimit(try Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeLimit.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_space_limits_change_notification_target") {
                    return .teamFolderSpaceLimitsChangeNotificationTarget(try Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeNotificationTarget.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_selective_sync_settings_changed") {
                    return .teamSelectiveSyncSettingsChanged(try Dropbox.TeamLogEventTypeArgTeamSelectiveSyncSettingsChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("thaw_team_folder") { return .thawTeamFolder(try Dropbox.TeamLogEventTypeArgThawTeamFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("account_capture_change_policy") {
                    return .accountCaptureChangePolicy(try Dropbox.TeamLogEventTypeArgAccountCaptureChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("admin_email_reminders_changed") {
                    return .adminEmailRemindersChanged(try Dropbox.TeamLogEventTypeArgAdminEmailRemindersChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ai_third_party_sharing_dropbox_base_policy_changed") {
                    return .aiThirdPartySharingDropboxBasePolicyChanged(try Dropbox.TeamLogEventTypeArgAiThirdPartySharingDropboxBasePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("allow_download_disabled") { return .allowDownloadDisabled(try Dropbox.TeamLogEventTypeArgAllowDownloadDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("allow_download_enabled") { return .allowDownloadEnabled(try Dropbox.TeamLogEventTypeArgAllowDownloadEnabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("apple_login_change_policy") {
                    return .appleLoginChangePolicy(try Dropbox.TeamLogEventTypeArgAppleLoginChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("app_permissions_changed") { return .appPermissionsChanged(try Dropbox.TeamLogEventTypeArgAppPermissionsChanged.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("camera_uploads_policy_changed") {
                    return .cameraUploadsPolicyChanged(try Dropbox.TeamLogEventTypeArgCameraUploadsPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("capture_team_space_policy_changed") {
                    return .captureTeamSpacePolicyChanged(try Dropbox.TeamLogEventTypeArgCaptureTeamSpacePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("capture_transcript_policy_changed") {
                    return .captureTranscriptPolicyChanged(try Dropbox.TeamLogEventTypeArgCaptureTranscriptPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("classification_change_policy") {
                    return .classificationChangePolicy(try Dropbox.TeamLogEventTypeArgClassificationChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("computer_backup_policy_changed") {
                    return .computerBackupPolicyChanged(try Dropbox.TeamLogEventTypeArgComputerBackupPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("content_administration_policy_changed") {
                    return .contentAdministrationPolicyChanged(try Dropbox.TeamLogEventTypeArgContentAdministrationPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("content_deletion_protection_change_policy") {
                    return .contentDeletionProtectionChangePolicy(try Dropbox.TeamLogEventTypeArgContentDeletionProtectionChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_external_sharing_policy_changed") {
                    return .dashExternalSharingPolicyChanged(try Dropbox.TeamLogEventTypeArgDashExternalSharingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("data_placement_restriction_change_policy") {
                    return .dataPlacementRestrictionChangePolicy(try Dropbox.TeamLogEventTypeArgDataPlacementRestrictionChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("data_placement_restriction_satisfy_policy") {
                    return .dataPlacementRestrictionSatisfyPolicy(try Dropbox.TeamLogEventTypeArgDataPlacementRestrictionSatisfyPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("default_team_folder_sync_policy_changed") {
                    return .defaultTeamFolderSyncPolicyChanged(try Dropbox.TeamLogEventTypeArgDefaultTeamFolderSyncPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_add_exception") {
                    return .deviceApprovalsAddException(try Dropbox.TeamLogEventTypeArgDeviceApprovalsAddException.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_change_desktop_policy") {
                    return .deviceApprovalsChangeDesktopPolicy(try Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeDesktopPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_change_mobile_policy") {
                    return .deviceApprovalsChangeMobilePolicy(try Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeMobilePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_change_overage_action") {
                    return .deviceApprovalsChangeOverageAction(try Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeOverageAction.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_change_unlink_action") {
                    return .deviceApprovalsChangeUnlinkAction(try Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeUnlinkAction.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_remove_exception") {
                    return .deviceApprovalsRemoveException(try Dropbox.TeamLogEventTypeArgDeviceApprovalsRemoveException.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("directory_restrictions_add_members") {
                    return .directoryRestrictionsAddMembers(try Dropbox.TeamLogEventTypeArgDirectoryRestrictionsAddMembers.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("directory_restrictions_remove_members") {
                    return .directoryRestrictionsRemoveMembers(try Dropbox.TeamLogEventTypeArgDirectoryRestrictionsRemoveMembers.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dropbox_passwords_policy_changed") {
                    return .dropboxPasswordsPolicyChanged(try Dropbox.TeamLogEventTypeArgDropboxPasswordsPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("email_ingest_policy_changed") {
                    return .emailIngestPolicyChanged(try Dropbox.TeamLogEventTypeArgEmailIngestPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_add_exception") { return .emmAddException(try Dropbox.TeamLogEventTypeArgEmmAddException.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("emm_change_policy") { return .emmChangePolicy(try Dropbox.TeamLogEventTypeArgEmmChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("emm_remove_exception") { return .emmRemoveException(try Dropbox.TeamLogEventTypeArgEmmRemoveException.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enterprise_managed_auth_policy_changed") {
                    return .enterpriseManagedAuthPolicyChanged(try Dropbox.TeamLogEventTypeArgEnterpriseManagedAuthPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("extended_version_history_change_policy") {
                    return .extendedVersionHistoryChangePolicy(try Dropbox.TeamLogEventTypeArgExtendedVersionHistoryChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_drive_backup_policy_changed") {
                    return .externalDriveBackupPolicyChanged(try Dropbox.TeamLogEventTypeArgExternalDriveBackupPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_comments_change_policy") {
                    return .fileCommentsChangePolicy(try Dropbox.TeamLogEventTypeArgFileCommentsChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_locking_policy_changed") {
                    return .fileLockingPolicyChanged(try Dropbox.TeamLogEventTypeArgFileLockingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_provider_migration_policy_changed") {
                    return .fileProviderMigrationPolicyChanged(try Dropbox.TeamLogEventTypeArgFileProviderMigrationPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_requests_change_policy") {
                    return .fileRequestsChangePolicy(try Dropbox.TeamLogEventTypeArgFileRequestsChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_requests_emails_enabled") {
                    return .fileRequestsEmailsEnabled(try Dropbox.TeamLogEventTypeArgFileRequestsEmailsEnabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_requests_emails_restricted_to_team_only") {
                    return .fileRequestsEmailsRestrictedToTeamOnly(try Dropbox.TeamLogEventTypeArgFileRequestsEmailsRestrictedToTeamOnly.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_policy_changed") {
                    return .fileTransfersPolicyChanged(try Dropbox.TeamLogEventTypeArgFileTransfersPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("flexible_file_names_policy_changed") {
                    return .flexibleFileNamesPolicyChanged(try Dropbox.TeamLogEventTypeArgFlexibleFileNamesPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folder_link_restriction_policy_changed") {
                    return .folderLinkRestrictionPolicyChanged(try Dropbox.TeamLogEventTypeArgFolderLinkRestrictionPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("google_sso_change_policy") { return .googleSsoChangePolicy(try Dropbox.TeamLogEventTypeArgGoogleSsoChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_user_management_change_policy") {
                    return .groupUserManagementChangePolicy(try Dropbox.TeamLogEventTypeArgGroupUserManagementChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("integration_policy_changed") {
                    return .integrationPolicyChanged(try Dropbox.TeamLogEventTypeArgIntegrationPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("invite_acceptance_email_policy_changed") {
                    return .inviteAcceptanceEmailPolicyChanged(try Dropbox.TeamLogEventTypeArgInviteAcceptanceEmailPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_adding_people_policy_changed") {
                    return .mediaHubAddingPeoplePolicyChanged(try Dropbox.TeamLogEventTypeArgMediaHubAddingPeoplePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_download_policy_changed") {
                    return .mediaHubDownloadPolicyChanged(try Dropbox.TeamLogEventTypeArgMediaHubDownloadPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_link_sharing_policy_changed") {
                    return .mediaHubLinkSharingPolicyChanged(try Dropbox.TeamLogEventTypeArgMediaHubLinkSharingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_requests_change_policy") {
                    return .memberRequestsChangePolicy(try Dropbox.TeamLogEventTypeArgMemberRequestsChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_send_invite_policy_changed") {
                    return .memberSendInvitePolicyChanged(try Dropbox.TeamLogEventTypeArgMemberSendInvitePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_add_exception") {
                    return .memberSpaceLimitsAddException(try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsAddException.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_change_caps_type_policy") {
                    return .memberSpaceLimitsChangeCapsTypePolicy(try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCapsTypePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_change_policy") {
                    return .memberSpaceLimitsChangePolicy(try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_remove_exception") {
                    return .memberSpaceLimitsRemoveException(try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsRemoveException.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_suggestions_change_policy") {
                    return .memberSuggestionsChangePolicy(try Dropbox.TeamLogEventTypeArgMemberSuggestionsChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("microsoft_login_change_policy") {
                    return .microsoftLoginChangePolicy(try Dropbox.TeamLogEventTypeArgMicrosoftLoginChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("microsoft_office_addin_change_policy") {
                    return .microsoftOfficeAddinChangePolicy(try Dropbox.TeamLogEventTypeArgMicrosoftOfficeAddinChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("multi_team_identity_policy_changed") {
                    return .multiTeamIdentityPolicyChanged(try Dropbox.TeamLogEventTypeArgMultiTeamIdentityPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("network_control_change_policy") {
                    return .networkControlChangePolicy(try Dropbox.TeamLogEventTypeArgNetworkControlChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_change_deployment_policy") {
                    return .paperChangeDeploymentPolicy(try Dropbox.TeamLogEventTypeArgPaperChangeDeploymentPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_change_member_link_policy") {
                    return .paperChangeMemberLinkPolicy(try Dropbox.TeamLogEventTypeArgPaperChangeMemberLinkPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_change_member_policy") {
                    return .paperChangeMemberPolicy(try Dropbox.TeamLogEventTypeArgPaperChangeMemberPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_change_policy") { return .paperChangePolicy(try Dropbox.TeamLogEventTypeArgPaperChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_default_folder_policy_changed") {
                    return .paperDefaultFolderPolicyChanged(try Dropbox.TeamLogEventTypeArgPaperDefaultFolderPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_desktop_policy_changed") {
                    return .paperDesktopPolicyChanged(try Dropbox.TeamLogEventTypeArgPaperDesktopPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_enabled_users_group_addition") {
                    return .paperEnabledUsersGroupAddition(try Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupAddition.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_enabled_users_group_removal") {
                    return .paperEnabledUsersGroupRemoval(try Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupRemoval.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_offline_mode_policy_changed") {
                    return .paperOfflineModePolicyChanged(try Dropbox.TeamLogEventTypeArgPaperOfflineModePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("passkey_login_policy_changed") {
                    return .passkeyLoginPolicyChanged(try Dropbox.TeamLogEventTypeArgPasskeyLoginPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("password_strength_requirements_change_policy") {
                    return .passwordStrengthRequirementsChangePolicy(try Dropbox.TeamLogEventTypeArgPasswordStrengthRequirementsChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("permanent_delete_change_policy") {
                    return .permanentDeleteChangePolicy(try Dropbox.TeamLogEventTypeArgPermanentDeleteChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("previews_ai_policy_changed") {
                    return .previewsAiPolicyChanged(try Dropbox.TeamLogEventTypeArgPreviewsAiPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_adding_people_policy_changed") {
                    return .replayAddingPeoplePolicyChanged(try Dropbox.TeamLogEventTypeArgReplayAddingPeoplePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_sharing_policy_changed") {
                    return .replaySharingPolicyChanged(try Dropbox.TeamLogEventTypeArgReplaySharingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("reseller_support_change_policy") {
                    return .resellerSupportChangePolicy(try Dropbox.TeamLogEventTypeArgResellerSupportChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("rewind_policy_changed") { return .rewindPolicyChanged(try Dropbox.TeamLogEventTypeArgRewindPolicyChanged.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("send_and_track_policy_changed") {
                    return .sendAndTrackPolicyChanged(try Dropbox.TeamLogEventTypeArgSendAndTrackPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_external_sharing_policy_changed") {
                    return .sendExternalSharingPolicyChanged(try Dropbox.TeamLogEventTypeArgSendExternalSharingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_for_signature_policy_changed") {
                    return .sendForSignaturePolicyChanged(try Dropbox.TeamLogEventTypeArgSendForSignaturePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_default_permissions_policy_changed") {
                    return .sharedLinkDefaultPermissionsPolicyChanged(try Dropbox.TeamLogEventTypeArgSharedLinkDefaultPermissionsPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_folder_join_policy") {
                    return .sharingChangeFolderJoinPolicy(try Dropbox.TeamLogEventTypeArgSharingChangeFolderJoinPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_link_allow_change_expiration_policy") {
                    return .sharingChangeLinkAllowChangeExpirationPolicy(try Dropbox.TeamLogEventTypeArgSharingChangeLinkAllowChangeExpirationPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_link_default_expiration_policy") {
                    return .sharingChangeLinkDefaultExpirationPolicy(try Dropbox.TeamLogEventTypeArgSharingChangeLinkDefaultExpirationPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_link_enforce_password_policy") {
                    return .sharingChangeLinkEnforcePasswordPolicy(try Dropbox.TeamLogEventTypeArgSharingChangeLinkEnforcePasswordPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_link_policy") {
                    return .sharingChangeLinkPolicy(try Dropbox.TeamLogEventTypeArgSharingChangeLinkPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_member_policy") {
                    return .sharingChangeMemberPolicy(try Dropbox.TeamLogEventTypeArgSharingChangeMemberPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_change_download_policy") {
                    return .showcaseChangeDownloadPolicy(try Dropbox.TeamLogEventTypeArgShowcaseChangeDownloadPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_change_enabled_policy") {
                    return .showcaseChangeEnabledPolicy(try Dropbox.TeamLogEventTypeArgShowcaseChangeEnabledPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_change_external_sharing_policy") {
                    return .showcaseChangeExternalSharingPolicy(try Dropbox.TeamLogEventTypeArgShowcaseChangeExternalSharingPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_external_sharing_policy_changed") {
                    return .signExternalSharingPolicyChanged(try Dropbox.TeamLogEventTypeArgSignExternalSharingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_template_creation_permission_changed") {
                    return .signTemplateCreationPermissionChanged(try Dropbox.TeamLogEventTypeArgSignTemplateCreationPermissionChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("smarter_smart_sync_policy_changed") {
                    return .smarterSmartSyncPolicyChanged(try Dropbox.TeamLogEventTypeArgSmarterSmartSyncPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("smart_sync_change_policy") { return .smartSyncChangePolicy(try Dropbox.TeamLogEventTypeArgSmartSyncChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("smart_sync_not_opt_out") { return .smartSyncNotOptOut(try Dropbox.TeamLogEventTypeArgSmartSyncNotOptOut.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("smart_sync_opt_out") { return .smartSyncOptOut(try Dropbox.TeamLogEventTypeArgSmartSyncOptOut.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_change_policy") { return .ssoChangePolicy(try Dropbox.TeamLogEventTypeArgSsoChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("stack_cross_team_access_policy_changed") {
                    return .stackCrossTeamAccessPolicyChanged(try Dropbox.TeamLogEventTypeArgStackCrossTeamAccessPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_branding_policy_changed") {
                    return .teamBrandingPolicyChanged(try Dropbox.TeamLogEventTypeArgTeamBrandingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_extensions_policy_changed") {
                    return .teamExtensionsPolicyChanged(try Dropbox.TeamLogEventTypeArgTeamExtensionsPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_external_sharing_controls_activation_state_changed") {
                    return .teamExternalSharingControlsActivationStateChanged(try Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsActivationStateChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_external_sharing_controls_recipient_lists_changed") {
                    return .teamExternalSharingControlsRecipientListsChanged(try Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsRecipientListsChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_member_storage_request_policy_changed") {
                    return .teamMemberStorageRequestPolicyChanged(try Dropbox.TeamLogEventTypeArgTeamMemberStorageRequestPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_selective_sync_policy_changed") {
                    return .teamSelectiveSyncPolicyChanged(try Dropbox.TeamLogEventTypeArgTeamSelectiveSyncPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_sharing_whitelist_subjects_changed") {
                    return .teamSharingWhitelistSubjectsChanged(try Dropbox.TeamLogEventTypeArgTeamSharingWhitelistSubjectsChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("tfa_add_exception") { return .tfaAddException(try Dropbox.TeamLogEventTypeArgTfaAddException.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_change_policy") { return .tfaChangePolicy(try Dropbox.TeamLogEventTypeArgTfaChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_remove_exception") { return .tfaRemoveException(try Dropbox.TeamLogEventTypeArgTfaRemoveException.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("top_level_content_policy_changed") {
                    return .topLevelContentPolicyChanged(try Dropbox.TeamLogEventTypeArgTopLevelContentPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("two_account_change_policy") {
                    return .twoAccountChangePolicy(try Dropbox.TeamLogEventTypeArgTwoAccountChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("viewer_info_policy_changed") {
                    return .viewerInfoPolicyChanged(try Dropbox.TeamLogEventTypeArgViewerInfoPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("watermarking_policy_changed") {
                    return .watermarkingPolicyChanged(try Dropbox.TeamLogEventTypeArgWatermarkingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("web_sessions_change_active_session_limit") {
                    return .webSessionsChangeActiveSessionLimit(try Dropbox.TeamLogEventTypeArgWebSessionsChangeActiveSessionLimit.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("web_sessions_change_fixed_length_policy") {
                    return .webSessionsChangeFixedLengthPolicy(try Dropbox.TeamLogEventTypeArgWebSessionsChangeFixedLengthPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("web_sessions_change_idle_length_policy") {
                    return .webSessionsChangeIdleLengthPolicy(try Dropbox.TeamLogEventTypeArgWebSessionsChangeIdleLengthPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("data_residency_migration_request_successful") {
                    return .dataResidencyMigrationRequestSuccessful(try Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestSuccessful.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("data_residency_migration_request_unsuccessful") {
                    return .dataResidencyMigrationRequestUnsuccessful(try Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestUnsuccessful.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_from") { return .teamMergeFrom(try Dropbox.TeamLogEventTypeArgTeamMergeFrom.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_merge_to") { return .teamMergeTo(try Dropbox.TeamLogEventTypeArgTeamMergeTo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_profile_add_background") {
                    return .teamProfileAddBackground(try Dropbox.TeamLogEventTypeArgTeamProfileAddBackground.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_add_logo") { return .teamProfileAddLogo(try Dropbox.TeamLogEventTypeArgTeamProfileAddLogo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_profile_change_background") {
                    return .teamProfileChangeBackground(try Dropbox.TeamLogEventTypeArgTeamProfileChangeBackground.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_change_default_language") {
                    return .teamProfileChangeDefaultLanguage(try Dropbox.TeamLogEventTypeArgTeamProfileChangeDefaultLanguage.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_change_logo") { return .teamProfileChangeLogo(try Dropbox.TeamLogEventTypeArgTeamProfileChangeLogo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_profile_change_name") { return .teamProfileChangeName(try Dropbox.TeamLogEventTypeArgTeamProfileChangeName.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_profile_remove_background") {
                    return .teamProfileRemoveBackground(try Dropbox.TeamLogEventTypeArgTeamProfileRemoveBackground.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_remove_logo") { return .teamProfileRemoveLogo(try Dropbox.TeamLogEventTypeArgTeamProfileRemoveLogo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("passkey_add") { return .passkeyAdd(try Dropbox.TeamLogEventTypeArgPasskeyAdd.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("passkey_remove") { return .passkeyRemove(try Dropbox.TeamLogEventTypeArgPasskeyRemove.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_add_backup_phone") { return .tfaAddBackupPhone(try Dropbox.TeamLogEventTypeArgTfaAddBackupPhone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_add_security_key") { return .tfaAddSecurityKey(try Dropbox.TeamLogEventTypeArgTfaAddSecurityKey.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_change_backup_phone") { return .tfaChangeBackupPhone(try Dropbox.TeamLogEventTypeArgTfaChangeBackupPhone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_change_status") { return .tfaChangeStatus(try Dropbox.TeamLogEventTypeArgTfaChangeStatus.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_remove_backup_phone") { return .tfaRemoveBackupPhone(try Dropbox.TeamLogEventTypeArgTfaRemoveBackupPhone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_remove_security_key") { return .tfaRemoveSecurityKey(try Dropbox.TeamLogEventTypeArgTfaRemoveSecurityKey.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_reset") { return .tfaReset(try Dropbox.TeamLogEventTypeArgTfaReset.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("changed_enterprise_admin_role") {
                    return .changedEnterpriseAdminRole(try Dropbox.TeamLogEventTypeArgChangedEnterpriseAdminRole.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("changed_enterprise_connected_team_status") {
                    return .changedEnterpriseConnectedTeamStatus(try Dropbox.TeamLogEventTypeArgChangedEnterpriseConnectedTeamStatus.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ended_enterprise_admin_session") {
                    return .endedEnterpriseAdminSession(try Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSession.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ended_enterprise_admin_session_deprecated") {
                    return .endedEnterpriseAdminSessionDeprecated(try Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSessionDeprecated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("enterprise_settings_locking") {
                    return .enterpriseSettingsLocking(try Dropbox.TeamLogEventTypeArgEnterpriseSettingsLocking.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("guest_admin_change_status") {
                    return .guestAdminChangeStatus(try Dropbox.TeamLogEventTypeArgGuestAdminChangeStatus.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("started_enterprise_admin_session") {
                    return .startedEnterpriseAdminSession(try Dropbox.TeamLogEventTypeArgStartedEnterpriseAdminSession.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_accepted") {
                    return .teamMergeRequestAccepted(try Dropbox.TeamLogEventTypeArgTeamMergeRequestAccepted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_accepted_shown_to_primary_team") {
                    return .teamMergeRequestAcceptedShownToPrimaryTeam(try Dropbox.TeamLogEventTypeArgTeamMergeRequestAcceptedShownToPrimaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_accepted_shown_to_secondary_team") {
                    return .teamMergeRequestAcceptedShownToSecondaryTeam(try Dropbox.TeamLogEventTypeArgTeamMergeRequestAcceptedShownToSecondaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_auto_canceled") {
                    return .teamMergeRequestAutoCanceled(try Dropbox.TeamLogEventTypeArgTeamMergeRequestAutoCanceled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_canceled") {
                    return .teamMergeRequestCanceled(try Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_canceled_shown_to_primary_team") {
                    return .teamMergeRequestCanceledShownToPrimaryTeam(try Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceledShownToPrimaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_canceled_shown_to_secondary_team") {
                    return .teamMergeRequestCanceledShownToSecondaryTeam(try Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceledShownToSecondaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_expired") {
                    return .teamMergeRequestExpired(try Dropbox.TeamLogEventTypeArgTeamMergeRequestExpired.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_expired_shown_to_primary_team") {
                    return .teamMergeRequestExpiredShownToPrimaryTeam(try Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToPrimaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_expired_shown_to_secondary_team") {
                    return .teamMergeRequestExpiredShownToSecondaryTeam(try Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToSecondaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_rejected_shown_to_primary_team") {
                    return .teamMergeRequestRejectedShownToPrimaryTeam(try Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToPrimaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_rejected_shown_to_secondary_team") {
                    return .teamMergeRequestRejectedShownToSecondaryTeam(try Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToSecondaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_reminder") {
                    return .teamMergeRequestReminder(try Dropbox.TeamLogEventTypeArgTeamMergeRequestReminder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_reminder_shown_to_primary_team") {
                    return .teamMergeRequestReminderShownToPrimaryTeam(try Dropbox.TeamLogEventTypeArgTeamMergeRequestReminderShownToPrimaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_reminder_shown_to_secondary_team") {
                    return .teamMergeRequestReminderShownToSecondaryTeam(try Dropbox.TeamLogEventTypeArgTeamMergeRequestReminderShownToSecondaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_revoked") {
                    return .teamMergeRequestRevoked(try Dropbox.TeamLogEventTypeArgTeamMergeRequestRevoked.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_sent_shown_to_primary_team") {
                    return .teamMergeRequestSentShownToPrimaryTeam(try Dropbox.TeamLogEventTypeArgTeamMergeRequestSentShownToPrimaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_sent_shown_to_secondary_team") {
                    return .teamMergeRequestSentShownToSecondaryTeam(try Dropbox.TeamLogEventTypeArgTeamMergeRequestSentShownToSecondaryTeam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                if case .other(let value) = value { return value }
                switch value {
                case .adminAlertingAlertStateChanged(let value): return try Dropbox.TeamLogEventTypeArgAdminAlertingAlertStateChanged.coder.json(value)
                case .adminAlertingChangedAlertConfig(let value): return try Dropbox.TeamLogEventTypeArgAdminAlertingChangedAlertConfig.coder.json(value)
                case .adminAlertingTriggeredAlert(let value): return try Dropbox.TeamLogEventTypeArgAdminAlertingTriggeredAlert.coder.json(value)
                case .ransomwareRestoreProcessCompleted(let value): return try Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessCompleted.coder.json(value)
                case .ransomwareRestoreProcessStarted(let value): return try Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessStarted.coder.json(value)
                case .appBlockedByPermissions(let value): return try Dropbox.TeamLogEventTypeArgAppBlockedByPermissions.coder.json(value)
                case .appLinkTeam(let value): return try Dropbox.TeamLogEventTypeArgAppLinkTeam.coder.json(value)
                case .appLinkUser(let value): return try Dropbox.TeamLogEventTypeArgAppLinkUser.coder.json(value)
                case .appUnlinkTeam(let value): return try Dropbox.TeamLogEventTypeArgAppUnlinkTeam.coder.json(value)
                case .appUnlinkUser(let value): return try Dropbox.TeamLogEventTypeArgAppUnlinkUser.coder.json(value)
                case .integrationConnected(let value): return try Dropbox.TeamLogEventTypeArgIntegrationConnected.coder.json(value)
                case .integrationDisconnected(let value): return try Dropbox.TeamLogEventTypeArgIntegrationDisconnected.coder.json(value)
                case .fileAddComment(let value): return try Dropbox.TeamLogEventTypeArgFileAddComment.coder.json(value)
                case .fileChangeCommentSubscription(let value): return try Dropbox.TeamLogEventTypeArgFileChangeCommentSubscription.coder.json(value)
                case .fileDeleteComment(let value): return try Dropbox.TeamLogEventTypeArgFileDeleteComment.coder.json(value)
                case .fileEditComment(let value): return try Dropbox.TeamLogEventTypeArgFileEditComment.coder.json(value)
                case .fileLikeComment(let value): return try Dropbox.TeamLogEventTypeArgFileLikeComment.coder.json(value)
                case .fileResolveComment(let value): return try Dropbox.TeamLogEventTypeArgFileResolveComment.coder.json(value)
                case .fileUnlikeComment(let value): return try Dropbox.TeamLogEventTypeArgFileUnlikeComment.coder.json(value)
                case .fileUnresolveComment(let value): return try Dropbox.TeamLogEventTypeArgFileUnresolveComment.coder.json(value)
                case .dashAddedCommentToStack(let value): return try Dropbox.TeamLogEventTypeArgDashAddedCommentToStack.coder.json(value)
                case .dashAddedConnector(let value): return try Dropbox.TeamLogEventTypeArgDashAddedConnector.coder.json(value)
                case .dashAddedLinkToStack(let value): return try Dropbox.TeamLogEventTypeArgDashAddedLinkToStack.coder.json(value)
                case .dashAddedTeamEmailDomainAllowlist(let value): return try Dropbox.TeamLogEventTypeArgDashAddedTeamEmailDomainAllowlist.coder.json(value)
                case .dashAdminAddedOrgWideConnector(let value): return try Dropbox.TeamLogEventTypeArgDashAdminAddedOrgWideConnector.coder.json(value)
                case .dashAdminDisabledConnector(let value): return try Dropbox.TeamLogEventTypeArgDashAdminDisabledConnector.coder.json(value)
                case .dashAdminEnabledConnector(let value): return try Dropbox.TeamLogEventTypeArgDashAdminEnabledConnector.coder.json(value)
                case .dashAdminRemovedOrgWideConnector(let value): return try Dropbox.TeamLogEventTypeArgDashAdminRemovedOrgWideConnector.coder.json(value)
                case .dashArchivedStack(let value): return try Dropbox.TeamLogEventTypeArgDashArchivedStack.coder.json(value)
                case .dashChangedAudienceOfSharedLinkToStack(let value): return try Dropbox.TeamLogEventTypeArgDashChangedAudienceOfSharedLinkToStack.coder.json(value)
                case .dashClonedStack(let value): return try Dropbox.TeamLogEventTypeArgDashClonedStack.coder.json(value)
                case .dashConnectorToolsCall(let value): return try Dropbox.TeamLogEventTypeArgDashConnectorToolsCall.coder.json(value)
                case .dashCreatedStack(let value): return try Dropbox.TeamLogEventTypeArgDashCreatedStack.coder.json(value)
                case .dashDeletedCommentFromStack(let value): return try Dropbox.TeamLogEventTypeArgDashDeletedCommentFromStack.coder.json(value)
                case .dashDeletedStack(let value): return try Dropbox.TeamLogEventTypeArgDashDeletedStack.coder.json(value)
                case .dashEditedCommentInStack(let value): return try Dropbox.TeamLogEventTypeArgDashEditedCommentInStack.coder.json(value)
                case .dashExternalUserOpenedStack(let value): return try Dropbox.TeamLogEventTypeArgDashExternalUserOpenedStack.coder.json(value)
                case .dashFirstLaunchedDesktop(let value): return try Dropbox.TeamLogEventTypeArgDashFirstLaunchedDesktop.coder.json(value)
                case .dashFirstLaunchedExtension(let value): return try Dropbox.TeamLogEventTypeArgDashFirstLaunchedExtension.coder.json(value)
                case .dashFirstLaunchedWebStartPage(let value): return try Dropbox.TeamLogEventTypeArgDashFirstLaunchedWebStartPage.coder.json(value)
                case .dashOpenedSharedLinkToStack(let value): return try Dropbox.TeamLogEventTypeArgDashOpenedSharedLinkToStack.coder.json(value)
                case .dashOpenedStack(let value): return try Dropbox.TeamLogEventTypeArgDashOpenedStack.coder.json(value)
                case .dashPreviewOptOutStatusChanged(let value): return try Dropbox.TeamLogEventTypeArgDashPreviewOptOutStatusChanged.coder.json(value)
                case .dashRemovedConnector(let value): return try Dropbox.TeamLogEventTypeArgDashRemovedConnector.coder.json(value)
                case .dashRemovedLinkFromStack(let value): return try Dropbox.TeamLogEventTypeArgDashRemovedLinkFromStack.coder.json(value)
                case .dashRemovedSharedLinkToStack(let value): return try Dropbox.TeamLogEventTypeArgDashRemovedSharedLinkToStack.coder.json(value)
                case .dashRemovedTeamEmailDomainAllowlist(let value): return try Dropbox.TeamLogEventTypeArgDashRemovedTeamEmailDomainAllowlist.coder.json(value)
                case .dashRenamedStack(let value): return try Dropbox.TeamLogEventTypeArgDashRenamedStack.coder.json(value)
                case .dashSharedLinkToStack(let value): return try Dropbox.TeamLogEventTypeArgDashSharedLinkToStack.coder.json(value)
                case .dashUnarchivedStack(let value): return try Dropbox.TeamLogEventTypeArgDashUnarchivedStack.coder.json(value)
                case .dashViewedCompanyStack(let value): return try Dropbox.TeamLogEventTypeArgDashViewedCompanyStack.coder.json(value)
                case .dashViewedExternalAiActivityReport(let value): return try Dropbox.TeamLogEventTypeArgDashViewedExternalAiActivityReport.coder.json(value)
                case .governancePolicyAddFolders(let value): return try Dropbox.TeamLogEventTypeArgGovernancePolicyAddFolders.coder.json(value)
                case .governancePolicyAddFolderFailed(let value): return try Dropbox.TeamLogEventTypeArgGovernancePolicyAddFolderFailed.coder.json(value)
                case .governancePolicyContentDisposed(let value): return try Dropbox.TeamLogEventTypeArgGovernancePolicyContentDisposed.coder.json(value)
                case .governancePolicyCreate(let value): return try Dropbox.TeamLogEventTypeArgGovernancePolicyCreate.coder.json(value)
                case .governancePolicyDelete(let value): return try Dropbox.TeamLogEventTypeArgGovernancePolicyDelete.coder.json(value)
                case .governancePolicyEditDetails(let value): return try Dropbox.TeamLogEventTypeArgGovernancePolicyEditDetails.coder.json(value)
                case .governancePolicyEditDuration(let value): return try Dropbox.TeamLogEventTypeArgGovernancePolicyEditDuration.coder.json(value)
                case .governancePolicyExportCreated(let value): return try Dropbox.TeamLogEventTypeArgGovernancePolicyExportCreated.coder.json(value)
                case .governancePolicyExportRemoved(let value): return try Dropbox.TeamLogEventTypeArgGovernancePolicyExportRemoved.coder.json(value)
                case .governancePolicyRemoveFolders(let value): return try Dropbox.TeamLogEventTypeArgGovernancePolicyRemoveFolders.coder.json(value)
                case .governancePolicyReportCreated(let value): return try Dropbox.TeamLogEventTypeArgGovernancePolicyReportCreated.coder.json(value)
                case .governancePolicyZipPartDownloaded(let value): return try Dropbox.TeamLogEventTypeArgGovernancePolicyZipPartDownloaded.coder.json(value)
                case .legalHoldsActivateAHold(let value): return try Dropbox.TeamLogEventTypeArgLegalHoldsActivateAHold.coder.json(value)
                case .legalHoldsAddMembers(let value): return try Dropbox.TeamLogEventTypeArgLegalHoldsAddMembers.coder.json(value)
                case .legalHoldsChangeHoldDetails(let value): return try Dropbox.TeamLogEventTypeArgLegalHoldsChangeHoldDetails.coder.json(value)
                case .legalHoldsChangeHoldName(let value): return try Dropbox.TeamLogEventTypeArgLegalHoldsChangeHoldName.coder.json(value)
                case .legalHoldsExportAHold(let value): return try Dropbox.TeamLogEventTypeArgLegalHoldsExportAHold.coder.json(value)
                case .legalHoldsExportCancelled(let value): return try Dropbox.TeamLogEventTypeArgLegalHoldsExportCancelled.coder.json(value)
                case .legalHoldsExportDownloaded(let value): return try Dropbox.TeamLogEventTypeArgLegalHoldsExportDownloaded.coder.json(value)
                case .legalHoldsExportRemoved(let value): return try Dropbox.TeamLogEventTypeArgLegalHoldsExportRemoved.coder.json(value)
                case .legalHoldsReleaseAHold(let value): return try Dropbox.TeamLogEventTypeArgLegalHoldsReleaseAHold.coder.json(value)
                case .legalHoldsRemoveMembers(let value): return try Dropbox.TeamLogEventTypeArgLegalHoldsRemoveMembers.coder.json(value)
                case .legalHoldsReportAHold(let value): return try Dropbox.TeamLogEventTypeArgLegalHoldsReportAHold.coder.json(value)
                case .deviceChangeIpDesktop(let value): return try Dropbox.TeamLogEventTypeArgDeviceChangeIpDesktop.coder.json(value)
                case .deviceChangeIpMobile(let value): return try Dropbox.TeamLogEventTypeArgDeviceChangeIpMobile.coder.json(value)
                case .deviceChangeIpWeb(let value): return try Dropbox.TeamLogEventTypeArgDeviceChangeIpWeb.coder.json(value)
                case .deviceDeleteOnUnlinkFail(let value): return try Dropbox.TeamLogEventTypeArgDeviceDeleteOnUnlinkFail.coder.json(value)
                case .deviceDeleteOnUnlinkSuccess(let value): return try Dropbox.TeamLogEventTypeArgDeviceDeleteOnUnlinkSuccess.coder.json(value)
                case .deviceLinkFail(let value): return try Dropbox.TeamLogEventTypeArgDeviceLinkFail.coder.json(value)
                case .deviceLinkSuccess(let value): return try Dropbox.TeamLogEventTypeArgDeviceLinkSuccess.coder.json(value)
                case .deviceManagementDisabled(let value): return try Dropbox.TeamLogEventTypeArgDeviceManagementDisabled.coder.json(value)
                case .deviceManagementEnabled(let value): return try Dropbox.TeamLogEventTypeArgDeviceManagementEnabled.coder.json(value)
                case .deviceSyncBackupStatusChanged(let value): return try Dropbox.TeamLogEventTypeArgDeviceSyncBackupStatusChanged.coder.json(value)
                case .deviceUnlink(let value): return try Dropbox.TeamLogEventTypeArgDeviceUnlink.coder.json(value)
                case .dropboxPasswordsExported(let value): return try Dropbox.TeamLogEventTypeArgDropboxPasswordsExported.coder.json(value)
                case .dropboxPasswordsNewDeviceEnrolled(let value): return try Dropbox.TeamLogEventTypeArgDropboxPasswordsNewDeviceEnrolled.coder.json(value)
                case .emmRefreshAuthToken(let value): return try Dropbox.TeamLogEventTypeArgEmmRefreshAuthToken.coder.json(value)
                case .externalDriveBackupEligibilityStatusChecked(let value): return try Dropbox.TeamLogEventTypeArgExternalDriveBackupEligibilityStatusChecked.coder.json(value)
                case .externalDriveBackupStatusChanged(let value): return try Dropbox.TeamLogEventTypeArgExternalDriveBackupStatusChanged.coder.json(value)
                case .accountCaptureChangeAvailability(let value): return try Dropbox.TeamLogEventTypeArgAccountCaptureChangeAvailability.coder.json(value)
                case .accountCaptureMigrateAccount(let value): return try Dropbox.TeamLogEventTypeArgAccountCaptureMigrateAccount.coder.json(value)
                case .accountCaptureNotificationEmailsSent(let value): return try Dropbox.TeamLogEventTypeArgAccountCaptureNotificationEmailsSent.coder.json(value)
                case .accountCaptureRelinquishAccount(let value): return try Dropbox.TeamLogEventTypeArgAccountCaptureRelinquishAccount.coder.json(value)
                case .disabledDomainInvites(let value): return try Dropbox.TeamLogEventTypeArgDisabledDomainInvites.coder.json(value)
                case .domainInvitesApproveRequestToJoinTeam(let value): return try Dropbox.TeamLogEventTypeArgDomainInvitesApproveRequestToJoinTeam.coder.json(value)
                case .domainInvitesDeclineRequestToJoinTeam(let value): return try Dropbox.TeamLogEventTypeArgDomainInvitesDeclineRequestToJoinTeam.coder.json(value)
                case .domainInvitesEmailExistingUsers(let value): return try Dropbox.TeamLogEventTypeArgDomainInvitesEmailExistingUsers.coder.json(value)
                case .domainInvitesRequestToJoinTeam(let value): return try Dropbox.TeamLogEventTypeArgDomainInvitesRequestToJoinTeam.coder.json(value)
                default: break
                }
                switch value {
                case .domainInvitesSetInviteNewUserPrefToNo(let value): return try Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToNo.coder.json(value)
                case .domainInvitesSetInviteNewUserPrefToYes(let value): return try Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToYes.coder.json(value)
                case .domainVerificationAddDomainFail(let value): return try Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainFail.coder.json(value)
                case .domainVerificationAddDomainSuccess(let value): return try Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainSuccess.coder.json(value)
                case .domainVerificationRemoveDomain(let value): return try Dropbox.TeamLogEventTypeArgDomainVerificationRemoveDomain.coder.json(value)
                case .enabledDomainInvites(let value): return try Dropbox.TeamLogEventTypeArgEnabledDomainInvites.coder.json(value)
                case .encryptedFolderCancelTeamKeyRotation(let value): return try Dropbox.TeamLogEventTypeArgEncryptedFolderCancelTeamKeyRotation.coder.json(value)
                case .encryptedFolderEnrollBackupKey(let value): return try Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollBackupKey.coder.json(value)
                case .encryptedFolderEnrollClient(let value): return try Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollClient.coder.json(value)
                case .encryptedFolderEnrollTeam(let value): return try Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollTeam.coder.json(value)
                case .encryptedFolderFinishTeamUnenrollment(let value): return try Dropbox.TeamLogEventTypeArgEncryptedFolderFinishTeamUnenrollment.coder.json(value)
                case .encryptedFolderInitTeamKeyRotation(let value): return try Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamKeyRotation.coder.json(value)
                case .encryptedFolderInitTeamUnenrollment(let value): return try Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamUnenrollment.coder.json(value)
                case .encryptedFolderRemoveBackupKey(let value): return try Dropbox.TeamLogEventTypeArgEncryptedFolderRemoveBackupKey.coder.json(value)
                case .encryptedFolderRotateTeamKey(let value): return try Dropbox.TeamLogEventTypeArgEncryptedFolderRotateTeamKey.coder.json(value)
                case .encryptedFolderUnenrollClient(let value): return try Dropbox.TeamLogEventTypeArgEncryptedFolderUnenrollClient.coder.json(value)
                case .teamEncryptionKeyActivateKey(let value): return try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyActivateKey.coder.json(value)
                case .teamEncryptionKeyCancelKeyDeletion(let value): return try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCancelKeyDeletion.coder.json(value)
                case .teamEncryptionKeyCreateKey(let value): return try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCreateKey.coder.json(value)
                case .teamEncryptionKeyDeactivateKey(let value): return try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDeactivateKey.coder.json(value)
                case .teamEncryptionKeyDeleteKey(let value): return try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDeleteKey.coder.json(value)
                case .teamEncryptionKeyDisableKey(let value): return try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDisableKey.coder.json(value)
                case .teamEncryptionKeyEnableKey(let value): return try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyEnableKey.coder.json(value)
                case .teamEncryptionKeyRotateKey(let value): return try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyRotateKey.coder.json(value)
                case .teamEncryptionKeyScheduleKeyDeletion(let value): return try Dropbox.TeamLogEventTypeArgTeamEncryptionKeyScheduleKeyDeletion.coder.json(value)
                case .applyNamingConvention(let value): return try Dropbox.TeamLogEventTypeArgApplyNamingConvention.coder.json(value)
                case .createFolder(let value): return try Dropbox.TeamLogEventTypeArgCreateFolder.coder.json(value)
                case .fileAdd(let value): return try Dropbox.TeamLogEventTypeArgFileAdd.coder.json(value)
                case .fileAddFromAutomation(let value): return try Dropbox.TeamLogEventTypeArgFileAddFromAutomation.coder.json(value)
                case .fileCopy(let value): return try Dropbox.TeamLogEventTypeArgFileCopy.coder.json(value)
                case .fileDelete(let value): return try Dropbox.TeamLogEventTypeArgFileDelete.coder.json(value)
                case .fileDownload(let value): return try Dropbox.TeamLogEventTypeArgFileDownload.coder.json(value)
                case .fileEdit(let value): return try Dropbox.TeamLogEventTypeArgFileEdit.coder.json(value)
                case .fileGetCopyReference(let value): return try Dropbox.TeamLogEventTypeArgFileGetCopyReference.coder.json(value)
                case .fileLockingLockStatusChanged(let value): return try Dropbox.TeamLogEventTypeArgFileLockingLockStatusChanged.coder.json(value)
                case .fileMove(let value): return try Dropbox.TeamLogEventTypeArgFileMove.coder.json(value)
                case .filePermanentlyDelete(let value): return try Dropbox.TeamLogEventTypeArgFilePermanentlyDelete.coder.json(value)
                case .filePreview(let value): return try Dropbox.TeamLogEventTypeArgFilePreview.coder.json(value)
                case .fileRename(let value): return try Dropbox.TeamLogEventTypeArgFileRename.coder.json(value)
                case .fileRestore(let value): return try Dropbox.TeamLogEventTypeArgFileRestore.coder.json(value)
                case .fileRevert(let value): return try Dropbox.TeamLogEventTypeArgFileRevert.coder.json(value)
                case .fileRollbackChanges(let value): return try Dropbox.TeamLogEventTypeArgFileRollbackChanges.coder.json(value)
                case .fileSaveCopyReference(let value): return try Dropbox.TeamLogEventTypeArgFileSaveCopyReference.coder.json(value)
                case .folderOverviewDescriptionChanged(let value): return try Dropbox.TeamLogEventTypeArgFolderOverviewDescriptionChanged.coder.json(value)
                case .folderOverviewItemPinned(let value): return try Dropbox.TeamLogEventTypeArgFolderOverviewItemPinned.coder.json(value)
                case .folderOverviewItemUnpinned(let value): return try Dropbox.TeamLogEventTypeArgFolderOverviewItemUnpinned.coder.json(value)
                case .mediaHubFileDownloaded(let value): return try Dropbox.TeamLogEventTypeArgMediaHubFileDownloaded.coder.json(value)
                case .objectLabelAdded(let value): return try Dropbox.TeamLogEventTypeArgObjectLabelAdded.coder.json(value)
                case .objectLabelRemoved(let value): return try Dropbox.TeamLogEventTypeArgObjectLabelRemoved.coder.json(value)
                case .objectLabelUpdatedValue(let value): return try Dropbox.TeamLogEventTypeArgObjectLabelUpdatedValue.coder.json(value)
                case .organizeFolderWithTidy(let value): return try Dropbox.TeamLogEventTypeArgOrganizeFolderWithTidy.coder.json(value)
                case .replayFileDelete(let value): return try Dropbox.TeamLogEventTypeArgReplayFileDelete.coder.json(value)
                case .replayFileDownloaded(let value): return try Dropbox.TeamLogEventTypeArgReplayFileDownloaded.coder.json(value)
                case .replayTeamProjectCreated(let value): return try Dropbox.TeamLogEventTypeArgReplayTeamProjectCreated.coder.json(value)
                case .rewindFolder(let value): return try Dropbox.TeamLogEventTypeArgRewindFolder.coder.json(value)
                case .undoNamingConvention(let value): return try Dropbox.TeamLogEventTypeArgUndoNamingConvention.coder.json(value)
                case .undoOrganizeFolderWithTidy(let value): return try Dropbox.TeamLogEventTypeArgUndoOrganizeFolderWithTidy.coder.json(value)
                case .userTagsAdded(let value): return try Dropbox.TeamLogEventTypeArgUserTagsAdded.coder.json(value)
                case .userTagsRemoved(let value): return try Dropbox.TeamLogEventTypeArgUserTagsRemoved.coder.json(value)
                case .emailIngestReceiveFile(let value): return try Dropbox.TeamLogEventTypeArgEmailIngestReceiveFile.coder.json(value)
                case .fileRequestAutoClose(let value): return try Dropbox.TeamLogEventTypeArgFileRequestAutoClose.coder.json(value)
                case .fileRequestChange(let value): return try Dropbox.TeamLogEventTypeArgFileRequestChange.coder.json(value)
                case .fileRequestClose(let value): return try Dropbox.TeamLogEventTypeArgFileRequestClose.coder.json(value)
                case .fileRequestCreate(let value): return try Dropbox.TeamLogEventTypeArgFileRequestCreate.coder.json(value)
                case .fileRequestDelete(let value): return try Dropbox.TeamLogEventTypeArgFileRequestDelete.coder.json(value)
                case .fileRequestReceiveFile(let value): return try Dropbox.TeamLogEventTypeArgFileRequestReceiveFile.coder.json(value)
                case .groupAddExternalId(let value): return try Dropbox.TeamLogEventTypeArgGroupAddExternalId.coder.json(value)
                case .groupAddMember(let value): return try Dropbox.TeamLogEventTypeArgGroupAddMember.coder.json(value)
                case .groupChangeExternalId(let value): return try Dropbox.TeamLogEventTypeArgGroupChangeExternalId.coder.json(value)
                case .groupChangeManagementType(let value): return try Dropbox.TeamLogEventTypeArgGroupChangeManagementType.coder.json(value)
                case .groupChangeMemberRole(let value): return try Dropbox.TeamLogEventTypeArgGroupChangeMemberRole.coder.json(value)
                case .groupCreate(let value): return try Dropbox.TeamLogEventTypeArgGroupCreate.coder.json(value)
                case .groupDelete(let value): return try Dropbox.TeamLogEventTypeArgGroupDelete.coder.json(value)
                case .groupDescriptionUpdated(let value): return try Dropbox.TeamLogEventTypeArgGroupDescriptionUpdated.coder.json(value)
                case .groupExternalSharingSettingOverrideChanged(let value): return try Dropbox.TeamLogEventTypeArgGroupExternalSharingSettingOverrideChanged.coder.json(value)
                case .groupJoinPolicyUpdated(let value): return try Dropbox.TeamLogEventTypeArgGroupJoinPolicyUpdated.coder.json(value)
                case .groupMoved(let value): return try Dropbox.TeamLogEventTypeArgGroupMoved.coder.json(value)
                case .groupRemoveExternalId(let value): return try Dropbox.TeamLogEventTypeArgGroupRemoveExternalId.coder.json(value)
                case .groupRemoveMember(let value): return try Dropbox.TeamLogEventTypeArgGroupRemoveMember.coder.json(value)
                case .groupRename(let value): return try Dropbox.TeamLogEventTypeArgGroupRename.coder.json(value)
                case .accountLockOrUnlocked(let value): return try Dropbox.TeamLogEventTypeArgAccountLockOrUnlocked.coder.json(value)
                case .emmError(let value): return try Dropbox.TeamLogEventTypeArgEmmError.coder.json(value)
                case .guestAdminSignedInViaTrustedTeams(let value): return try Dropbox.TeamLogEventTypeArgGuestAdminSignedInViaTrustedTeams.coder.json(value)
                case .guestAdminSignedOutViaTrustedTeams(let value): return try Dropbox.TeamLogEventTypeArgGuestAdminSignedOutViaTrustedTeams.coder.json(value)
                case .loginFail(let value): return try Dropbox.TeamLogEventTypeArgLoginFail.coder.json(value)
                case .loginSuccess(let value): return try Dropbox.TeamLogEventTypeArgLoginSuccess.coder.json(value)
                case .logout(let value): return try Dropbox.TeamLogEventTypeArgLogout.coder.json(value)
                case .resellerSupportSessionEnd(let value): return try Dropbox.TeamLogEventTypeArgResellerSupportSessionEnd.coder.json(value)
                case .resellerSupportSessionStart(let value): return try Dropbox.TeamLogEventTypeArgResellerSupportSessionStart.coder.json(value)
                case .signInAsSessionEnd(let value): return try Dropbox.TeamLogEventTypeArgSignInAsSessionEnd.coder.json(value)
                case .signInAsSessionStart(let value): return try Dropbox.TeamLogEventTypeArgSignInAsSessionStart.coder.json(value)
                case .ssoError(let value): return try Dropbox.TeamLogEventTypeArgSsoError.coder.json(value)
                case .addonAssigned(let value): return try Dropbox.TeamLogEventTypeArgAddonAssigned.coder.json(value)
                case .addonRemoved(let value): return try Dropbox.TeamLogEventTypeArgAddonRemoved.coder.json(value)
                case .backupAdminInvitationSent(let value): return try Dropbox.TeamLogEventTypeArgBackupAdminInvitationSent.coder.json(value)
                case .backupInvitationOpened(let value): return try Dropbox.TeamLogEventTypeArgBackupInvitationOpened.coder.json(value)
                case .createTeamInviteLink(let value): return try Dropbox.TeamLogEventTypeArgCreateTeamInviteLink.coder.json(value)
                case .deleteTeamInviteLink(let value): return try Dropbox.TeamLogEventTypeArgDeleteTeamInviteLink.coder.json(value)
                case .memberAddExternalId(let value): return try Dropbox.TeamLogEventTypeArgMemberAddExternalId.coder.json(value)
                case .memberAddName(let value): return try Dropbox.TeamLogEventTypeArgMemberAddName.coder.json(value)
                default: break
                }
                switch value {
                case .memberChangeAdminRole(let value): return try Dropbox.TeamLogEventTypeArgMemberChangeAdminRole.coder.json(value)
                case .memberChangeEmail(let value): return try Dropbox.TeamLogEventTypeArgMemberChangeEmail.coder.json(value)
                case .memberChangeExternalId(let value): return try Dropbox.TeamLogEventTypeArgMemberChangeExternalId.coder.json(value)
                case .memberChangeMembershipType(let value): return try Dropbox.TeamLogEventTypeArgMemberChangeMembershipType.coder.json(value)
                case .memberChangeName(let value): return try Dropbox.TeamLogEventTypeArgMemberChangeName.coder.json(value)
                case .memberChangeResellerRole(let value): return try Dropbox.TeamLogEventTypeArgMemberChangeResellerRole.coder.json(value)
                case .memberChangeStatus(let value): return try Dropbox.TeamLogEventTypeArgMemberChangeStatus.coder.json(value)
                case .memberDeleteManualContacts(let value): return try Dropbox.TeamLogEventTypeArgMemberDeleteManualContacts.coder.json(value)
                case .memberDeleteProfilePhoto(let value): return try Dropbox.TeamLogEventTypeArgMemberDeleteProfilePhoto.coder.json(value)
                case .memberFolderContentsAccessed(let value): return try Dropbox.TeamLogEventTypeArgMemberFolderContentsAccessed.coder.json(value)
                case .memberPermanentlyDeleteAccountContents(let value): return try Dropbox.TeamLogEventTypeArgMemberPermanentlyDeleteAccountContents.coder.json(value)
                case .memberRemoveExternalId(let value): return try Dropbox.TeamLogEventTypeArgMemberRemoveExternalId.coder.json(value)
                case .memberSetProfilePhoto(let value): return try Dropbox.TeamLogEventTypeArgMemberSetProfilePhoto.coder.json(value)
                case .memberSpaceLimitsAddCustomQuota(let value): return try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsAddCustomQuota.coder.json(value)
                case .memberSpaceLimitsChangeCustomQuota(let value): return try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCustomQuota.coder.json(value)
                case .memberSpaceLimitsChangeStatus(let value): return try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeStatus.coder.json(value)
                case .memberSpaceLimitsRemoveCustomQuota(let value): return try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsRemoveCustomQuota.coder.json(value)
                case .memberSuggest(let value): return try Dropbox.TeamLogEventTypeArgMemberSuggest.coder.json(value)
                case .memberTransferAccountContents(let value): return try Dropbox.TeamLogEventTypeArgMemberTransferAccountContents.coder.json(value)
                case .pendingSecondaryEmailAdded(let value): return try Dropbox.TeamLogEventTypeArgPendingSecondaryEmailAdded.coder.json(value)
                case .productAssignedToMember(let value): return try Dropbox.TeamLogEventTypeArgProductAssignedToMember.coder.json(value)
                case .productRemovedFromMember(let value): return try Dropbox.TeamLogEventTypeArgProductRemovedFromMember.coder.json(value)
                case .secondaryEmailDeleted(let value): return try Dropbox.TeamLogEventTypeArgSecondaryEmailDeleted.coder.json(value)
                case .secondaryEmailVerified(let value): return try Dropbox.TeamLogEventTypeArgSecondaryEmailVerified.coder.json(value)
                case .secondaryMailsPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgSecondaryMailsPolicyChanged.coder.json(value)
                case .binderAddPage(let value): return try Dropbox.TeamLogEventTypeArgBinderAddPage.coder.json(value)
                case .binderAddSection(let value): return try Dropbox.TeamLogEventTypeArgBinderAddSection.coder.json(value)
                case .binderRemovePage(let value): return try Dropbox.TeamLogEventTypeArgBinderRemovePage.coder.json(value)
                case .binderRemoveSection(let value): return try Dropbox.TeamLogEventTypeArgBinderRemoveSection.coder.json(value)
                case .binderRenamePage(let value): return try Dropbox.TeamLogEventTypeArgBinderRenamePage.coder.json(value)
                case .binderRenameSection(let value): return try Dropbox.TeamLogEventTypeArgBinderRenameSection.coder.json(value)
                case .binderReorderPage(let value): return try Dropbox.TeamLogEventTypeArgBinderReorderPage.coder.json(value)
                case .binderReorderSection(let value): return try Dropbox.TeamLogEventTypeArgBinderReorderSection.coder.json(value)
                case .paperContentAddMember(let value): return try Dropbox.TeamLogEventTypeArgPaperContentAddMember.coder.json(value)
                case .paperContentAddToFolder(let value): return try Dropbox.TeamLogEventTypeArgPaperContentAddToFolder.coder.json(value)
                case .paperContentArchive(let value): return try Dropbox.TeamLogEventTypeArgPaperContentArchive.coder.json(value)
                case .paperContentCreate(let value): return try Dropbox.TeamLogEventTypeArgPaperContentCreate.coder.json(value)
                case .paperContentPermanentlyDelete(let value): return try Dropbox.TeamLogEventTypeArgPaperContentPermanentlyDelete.coder.json(value)
                case .paperContentRemoveFromFolder(let value): return try Dropbox.TeamLogEventTypeArgPaperContentRemoveFromFolder.coder.json(value)
                case .paperContentRemoveMember(let value): return try Dropbox.TeamLogEventTypeArgPaperContentRemoveMember.coder.json(value)
                case .paperContentRename(let value): return try Dropbox.TeamLogEventTypeArgPaperContentRename.coder.json(value)
                case .paperContentRestore(let value): return try Dropbox.TeamLogEventTypeArgPaperContentRestore.coder.json(value)
                case .paperDocAddComment(let value): return try Dropbox.TeamLogEventTypeArgPaperDocAddComment.coder.json(value)
                case .paperDocChangeMemberRole(let value): return try Dropbox.TeamLogEventTypeArgPaperDocChangeMemberRole.coder.json(value)
                case .paperDocChangeSharingPolicy(let value): return try Dropbox.TeamLogEventTypeArgPaperDocChangeSharingPolicy.coder.json(value)
                case .paperDocChangeSubscription(let value): return try Dropbox.TeamLogEventTypeArgPaperDocChangeSubscription.coder.json(value)
                case .paperDocDeleted(let value): return try Dropbox.TeamLogEventTypeArgPaperDocDeleted.coder.json(value)
                case .paperDocDeleteComment(let value): return try Dropbox.TeamLogEventTypeArgPaperDocDeleteComment.coder.json(value)
                case .paperDocDownload(let value): return try Dropbox.TeamLogEventTypeArgPaperDocDownload.coder.json(value)
                case .paperDocEdit(let value): return try Dropbox.TeamLogEventTypeArgPaperDocEdit.coder.json(value)
                case .paperDocEditComment(let value): return try Dropbox.TeamLogEventTypeArgPaperDocEditComment.coder.json(value)
                case .paperDocFollowed(let value): return try Dropbox.TeamLogEventTypeArgPaperDocFollowed.coder.json(value)
                case .paperDocMention(let value): return try Dropbox.TeamLogEventTypeArgPaperDocMention.coder.json(value)
                case .paperDocOwnershipChanged(let value): return try Dropbox.TeamLogEventTypeArgPaperDocOwnershipChanged.coder.json(value)
                case .paperDocRequestAccess(let value): return try Dropbox.TeamLogEventTypeArgPaperDocRequestAccess.coder.json(value)
                case .paperDocResolveComment(let value): return try Dropbox.TeamLogEventTypeArgPaperDocResolveComment.coder.json(value)
                case .paperDocRevert(let value): return try Dropbox.TeamLogEventTypeArgPaperDocRevert.coder.json(value)
                case .paperDocSlackShare(let value): return try Dropbox.TeamLogEventTypeArgPaperDocSlackShare.coder.json(value)
                case .paperDocTeamInvite(let value): return try Dropbox.TeamLogEventTypeArgPaperDocTeamInvite.coder.json(value)
                case .paperDocTrashed(let value): return try Dropbox.TeamLogEventTypeArgPaperDocTrashed.coder.json(value)
                case .paperDocUnresolveComment(let value): return try Dropbox.TeamLogEventTypeArgPaperDocUnresolveComment.coder.json(value)
                case .paperDocUntrashed(let value): return try Dropbox.TeamLogEventTypeArgPaperDocUntrashed.coder.json(value)
                case .paperDocView(let value): return try Dropbox.TeamLogEventTypeArgPaperDocView.coder.json(value)
                case .paperExternalViewAllow(let value): return try Dropbox.TeamLogEventTypeArgPaperExternalViewAllow.coder.json(value)
                case .paperExternalViewDefaultTeam(let value): return try Dropbox.TeamLogEventTypeArgPaperExternalViewDefaultTeam.coder.json(value)
                case .paperExternalViewForbid(let value): return try Dropbox.TeamLogEventTypeArgPaperExternalViewForbid.coder.json(value)
                case .paperFolderChangeSubscription(let value): return try Dropbox.TeamLogEventTypeArgPaperFolderChangeSubscription.coder.json(value)
                case .paperFolderDeleted(let value): return try Dropbox.TeamLogEventTypeArgPaperFolderDeleted.coder.json(value)
                case .paperFolderFollowed(let value): return try Dropbox.TeamLogEventTypeArgPaperFolderFollowed.coder.json(value)
                case .paperFolderTeamInvite(let value): return try Dropbox.TeamLogEventTypeArgPaperFolderTeamInvite.coder.json(value)
                case .paperPublishedLinkChangePermission(let value): return try Dropbox.TeamLogEventTypeArgPaperPublishedLinkChangePermission.coder.json(value)
                case .paperPublishedLinkCreate(let value): return try Dropbox.TeamLogEventTypeArgPaperPublishedLinkCreate.coder.json(value)
                case .paperPublishedLinkDisabled(let value): return try Dropbox.TeamLogEventTypeArgPaperPublishedLinkDisabled.coder.json(value)
                case .paperPublishedLinkView(let value): return try Dropbox.TeamLogEventTypeArgPaperPublishedLinkView.coder.json(value)
                case .passwordChange(let value): return try Dropbox.TeamLogEventTypeArgPasswordChange.coder.json(value)
                case .passwordReset(let value): return try Dropbox.TeamLogEventTypeArgPasswordReset.coder.json(value)
                case .passwordResetAll(let value): return try Dropbox.TeamLogEventTypeArgPasswordResetAll.coder.json(value)
                case .protectActionAddCollaborator(let value): return try Dropbox.TeamLogEventTypeArgProtectActionAddCollaborator.coder.json(value)
                case .protectActionAddLink(let value): return try Dropbox.TeamLogEventTypeArgProtectActionAddLink.coder.json(value)
                case .protectActionDelete(let value): return try Dropbox.TeamLogEventTypeArgProtectActionDelete.coder.json(value)
                case .protectActionExport(let value): return try Dropbox.TeamLogEventTypeArgProtectActionExport.coder.json(value)
                case .protectActionRemoveCollaborator(let value): return try Dropbox.TeamLogEventTypeArgProtectActionRemoveCollaborator.coder.json(value)
                case .protectActionRemoveDomains(let value): return try Dropbox.TeamLogEventTypeArgProtectActionRemoveDomains.coder.json(value)
                case .protectActionRemoveLink(let value): return try Dropbox.TeamLogEventTypeArgProtectActionRemoveLink.coder.json(value)
                case .protectActionStopSharing(let value): return try Dropbox.TeamLogEventTypeArgProtectActionStopSharing.coder.json(value)
                case .protectCustomDataTypeCreated(let value): return try Dropbox.TeamLogEventTypeArgProtectCustomDataTypeCreated.coder.json(value)
                case .protectCustomDataTypeDeleted(let value): return try Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDeleted.coder.json(value)
                case .protectCustomDataTypeDisabled(let value): return try Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDisabled.coder.json(value)
                case .protectCustomDataTypeEnabled(let value): return try Dropbox.TeamLogEventTypeArgProtectCustomDataTypeEnabled.coder.json(value)
                case .protectCustomDataTypeModified(let value): return try Dropbox.TeamLogEventTypeArgProtectCustomDataTypeModified.coder.json(value)
                case .protectInternalDomainsChanged(let value): return try Dropbox.TeamLogEventTypeArgProtectInternalDomainsChanged.coder.json(value)
                case .protectPolicyActivated(let value): return try Dropbox.TeamLogEventTypeArgProtectPolicyActivated.coder.json(value)
                case .protectPolicyDeactivated(let value): return try Dropbox.TeamLogEventTypeArgProtectPolicyDeactivated.coder.json(value)
                case .protectPolicyScheduled(let value): return try Dropbox.TeamLogEventTypeArgProtectPolicyScheduled.coder.json(value)
                case .protectPolicyUpdated(let value): return try Dropbox.TeamLogEventTypeArgProtectPolicyUpdated.coder.json(value)
                case .protectReportView(let value): return try Dropbox.TeamLogEventTypeArgProtectReportView.coder.json(value)
                case .protectTrustedCollaboratorsListCreated(let value): return try Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListCreated.coder.json(value)
                case .protectTrustedCollaboratorsListDeleted(let value): return try Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListDeleted.coder.json(value)
                case .protectTrustedCollaboratorsListModified(let value): return try Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListModified.coder.json(value)
                case .classificationCreateReport(let value): return try Dropbox.TeamLogEventTypeArgClassificationCreateReport.coder.json(value)
                default: break
                }
                switch value {
                case .classificationCreateReportFail(let value): return try Dropbox.TeamLogEventTypeArgClassificationCreateReportFail.coder.json(value)
                case .emmCreateExceptionsReport(let value): return try Dropbox.TeamLogEventTypeArgEmmCreateExceptionsReport.coder.json(value)
                case .emmCreateUsageReport(let value): return try Dropbox.TeamLogEventTypeArgEmmCreateUsageReport.coder.json(value)
                case .exportMembersReport(let value): return try Dropbox.TeamLogEventTypeArgExportMembersReport.coder.json(value)
                case .exportMembersReportFail(let value): return try Dropbox.TeamLogEventTypeArgExportMembersReportFail.coder.json(value)
                case .externalSharingCreateReport(let value): return try Dropbox.TeamLogEventTypeArgExternalSharingCreateReport.coder.json(value)
                case .externalSharingReportFailed(let value): return try Dropbox.TeamLogEventTypeArgExternalSharingReportFailed.coder.json(value)
                case .memberAccessDetailsCreateReport(let value): return try Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReport.coder.json(value)
                case .memberAccessDetailsCreateReportFailed(let value): return try Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReportFailed.coder.json(value)
                case .noExpirationLinkGenCreateReport(let value): return try Dropbox.TeamLogEventTypeArgNoExpirationLinkGenCreateReport.coder.json(value)
                case .noExpirationLinkGenReportFailed(let value): return try Dropbox.TeamLogEventTypeArgNoExpirationLinkGenReportFailed.coder.json(value)
                case .noPasswordLinkGenCreateReport(let value): return try Dropbox.TeamLogEventTypeArgNoPasswordLinkGenCreateReport.coder.json(value)
                case .noPasswordLinkGenReportFailed(let value): return try Dropbox.TeamLogEventTypeArgNoPasswordLinkGenReportFailed.coder.json(value)
                case .noPasswordLinkViewCreateReport(let value): return try Dropbox.TeamLogEventTypeArgNoPasswordLinkViewCreateReport.coder.json(value)
                case .noPasswordLinkViewReportFailed(let value): return try Dropbox.TeamLogEventTypeArgNoPasswordLinkViewReportFailed.coder.json(value)
                case .outdatedLinkViewCreateReport(let value): return try Dropbox.TeamLogEventTypeArgOutdatedLinkViewCreateReport.coder.json(value)
                case .outdatedLinkViewReportFailed(let value): return try Dropbox.TeamLogEventTypeArgOutdatedLinkViewReportFailed.coder.json(value)
                case .paperAdminExportStart(let value): return try Dropbox.TeamLogEventTypeArgPaperAdminExportStart.coder.json(value)
                case .ransomwareAlertCreateReport(let value): return try Dropbox.TeamLogEventTypeArgRansomwareAlertCreateReport.coder.json(value)
                case .ransomwareAlertCreateReportFailed(let value): return try Dropbox.TeamLogEventTypeArgRansomwareAlertCreateReportFailed.coder.json(value)
                case .sharedFoldersCreateReport(let value): return try Dropbox.TeamLogEventTypeArgSharedFoldersCreateReport.coder.json(value)
                case .sharedFoldersCreateReportFailed(let value): return try Dropbox.TeamLogEventTypeArgSharedFoldersCreateReportFailed.coder.json(value)
                case .smartSyncCreateAdminPrivilegeReport(let value): return try Dropbox.TeamLogEventTypeArgSmartSyncCreateAdminPrivilegeReport.coder.json(value)
                case .teamActivityCreateReport(let value): return try Dropbox.TeamLogEventTypeArgTeamActivityCreateReport.coder.json(value)
                case .teamActivityCreateReportFail(let value): return try Dropbox.TeamLogEventTypeArgTeamActivityCreateReportFail.coder.json(value)
                case .teamFoldersCreateReport(let value): return try Dropbox.TeamLogEventTypeArgTeamFoldersCreateReport.coder.json(value)
                case .teamFoldersCreateReportFailed(let value): return try Dropbox.TeamLogEventTypeArgTeamFoldersCreateReportFailed.coder.json(value)
                case .teamStorageCreateReport(let value): return try Dropbox.TeamLogEventTypeArgTeamStorageCreateReport.coder.json(value)
                case .teamStorageCreateReportFailed(let value): return try Dropbox.TeamLogEventTypeArgTeamStorageCreateReportFailed.coder.json(value)
                case .collectionShare(let value): return try Dropbox.TeamLogEventTypeArgCollectionShare.coder.json(value)
                case .fileTransfersFileAdd(let value): return try Dropbox.TeamLogEventTypeArgFileTransfersFileAdd.coder.json(value)
                case .fileTransfersTransferDelete(let value): return try Dropbox.TeamLogEventTypeArgFileTransfersTransferDelete.coder.json(value)
                case .fileTransfersTransferDownload(let value): return try Dropbox.TeamLogEventTypeArgFileTransfersTransferDownload.coder.json(value)
                case .fileTransfersTransferSend(let value): return try Dropbox.TeamLogEventTypeArgFileTransfersTransferSend.coder.json(value)
                case .fileTransfersTransferView(let value): return try Dropbox.TeamLogEventTypeArgFileTransfersTransferView.coder.json(value)
                case .mediaHubProjectTeamAdd(let value): return try Dropbox.TeamLogEventTypeArgMediaHubProjectTeamAdd.coder.json(value)
                case .mediaHubProjectTeamDelete(let value): return try Dropbox.TeamLogEventTypeArgMediaHubProjectTeamDelete.coder.json(value)
                case .mediaHubProjectTeamRoleChanged(let value): return try Dropbox.TeamLogEventTypeArgMediaHubProjectTeamRoleChanged.coder.json(value)
                case .mediaHubSharedLinkAudienceChanged(let value): return try Dropbox.TeamLogEventTypeArgMediaHubSharedLinkAudienceChanged.coder.json(value)
                case .mediaHubSharedLinkCreated(let value): return try Dropbox.TeamLogEventTypeArgMediaHubSharedLinkCreated.coder.json(value)
                case .mediaHubSharedLinkDownloadSettingChanged(let value): return try Dropbox.TeamLogEventTypeArgMediaHubSharedLinkDownloadSettingChanged.coder.json(value)
                case .mediaHubSharedLinkRevoked(let value): return try Dropbox.TeamLogEventTypeArgMediaHubSharedLinkRevoked.coder.json(value)
                case .noteAclInviteOnly(let value): return try Dropbox.TeamLogEventTypeArgNoteAclInviteOnly.coder.json(value)
                case .noteAclLink(let value): return try Dropbox.TeamLogEventTypeArgNoteAclLink.coder.json(value)
                case .noteAclTeamLink(let value): return try Dropbox.TeamLogEventTypeArgNoteAclTeamLink.coder.json(value)
                case .noteShared(let value): return try Dropbox.TeamLogEventTypeArgNoteShared.coder.json(value)
                case .noteShareReceive(let value): return try Dropbox.TeamLogEventTypeArgNoteShareReceive.coder.json(value)
                case .openNoteShared(let value): return try Dropbox.TeamLogEventTypeArgOpenNoteShared.coder.json(value)
                case .replayFileSharedLinkCreated(let value): return try Dropbox.TeamLogEventTypeArgReplayFileSharedLinkCreated.coder.json(value)
                case .replayFileSharedLinkModified(let value): return try Dropbox.TeamLogEventTypeArgReplayFileSharedLinkModified.coder.json(value)
                case .replayProjectTeamAdd(let value): return try Dropbox.TeamLogEventTypeArgReplayProjectTeamAdd.coder.json(value)
                case .replayProjectTeamDelete(let value): return try Dropbox.TeamLogEventTypeArgReplayProjectTeamDelete.coder.json(value)
                case .sendAndTrackFileAdded(let value): return try Dropbox.TeamLogEventTypeArgSendAndTrackFileAdded.coder.json(value)
                case .sendAndTrackFileRenamed(let value): return try Dropbox.TeamLogEventTypeArgSendAndTrackFileRenamed.coder.json(value)
                case .sendAndTrackFileUpdated(let value): return try Dropbox.TeamLogEventTypeArgSendAndTrackFileUpdated.coder.json(value)
                case .sendAndTrackLinkCreated(let value): return try Dropbox.TeamLogEventTypeArgSendAndTrackLinkCreated.coder.json(value)
                case .sendAndTrackLinkDeleted(let value): return try Dropbox.TeamLogEventTypeArgSendAndTrackLinkDeleted.coder.json(value)
                case .sendAndTrackLinkUpdated(let value): return try Dropbox.TeamLogEventTypeArgSendAndTrackLinkUpdated.coder.json(value)
                case .sendAndTrackLinkViewed(let value): return try Dropbox.TeamLogEventTypeArgSendAndTrackLinkViewed.coder.json(value)
                case .sendAndTrackRemovedFileAndAssociatedLinks(let value): return try Dropbox.TeamLogEventTypeArgSendAndTrackRemovedFileAndAssociatedLinks.coder.json(value)
                case .sfAddGroup(let value): return try Dropbox.TeamLogEventTypeArgSfAddGroup.coder.json(value)
                case .sfAllowNonMembersToViewSharedLinks(let value): return try Dropbox.TeamLogEventTypeArgSfAllowNonMembersToViewSharedLinks.coder.json(value)
                case .sfExternalInviteWarn(let value): return try Dropbox.TeamLogEventTypeArgSfExternalInviteWarn.coder.json(value)
                case .sfFbInvite(let value): return try Dropbox.TeamLogEventTypeArgSfFbInvite.coder.json(value)
                case .sfFbInviteChangeRole(let value): return try Dropbox.TeamLogEventTypeArgSfFbInviteChangeRole.coder.json(value)
                case .sfFbUninvite(let value): return try Dropbox.TeamLogEventTypeArgSfFbUninvite.coder.json(value)
                case .sfInviteGroup(let value): return try Dropbox.TeamLogEventTypeArgSfInviteGroup.coder.json(value)
                case .sfTeamGrantAccess(let value): return try Dropbox.TeamLogEventTypeArgSfTeamGrantAccess.coder.json(value)
                case .sfTeamInvite(let value): return try Dropbox.TeamLogEventTypeArgSfTeamInvite.coder.json(value)
                case .sfTeamInviteChangeRole(let value): return try Dropbox.TeamLogEventTypeArgSfTeamInviteChangeRole.coder.json(value)
                case .sfTeamJoin(let value): return try Dropbox.TeamLogEventTypeArgSfTeamJoin.coder.json(value)
                case .sfTeamJoinFromOobLink(let value): return try Dropbox.TeamLogEventTypeArgSfTeamJoinFromOobLink.coder.json(value)
                case .sfTeamUninvite(let value): return try Dropbox.TeamLogEventTypeArgSfTeamUninvite.coder.json(value)
                case .sharedContentAddInvitees(let value): return try Dropbox.TeamLogEventTypeArgSharedContentAddInvitees.coder.json(value)
                case .sharedContentAddLinkExpiry(let value): return try Dropbox.TeamLogEventTypeArgSharedContentAddLinkExpiry.coder.json(value)
                case .sharedContentAddLinkPassword(let value): return try Dropbox.TeamLogEventTypeArgSharedContentAddLinkPassword.coder.json(value)
                case .sharedContentAddMember(let value): return try Dropbox.TeamLogEventTypeArgSharedContentAddMember.coder.json(value)
                case .sharedContentChangeDownloadsPolicy(let value): return try Dropbox.TeamLogEventTypeArgSharedContentChangeDownloadsPolicy.coder.json(value)
                case .sharedContentChangeInviteeRole(let value): return try Dropbox.TeamLogEventTypeArgSharedContentChangeInviteeRole.coder.json(value)
                case .sharedContentChangeLinkAudience(let value): return try Dropbox.TeamLogEventTypeArgSharedContentChangeLinkAudience.coder.json(value)
                case .sharedContentChangeLinkExpiry(let value): return try Dropbox.TeamLogEventTypeArgSharedContentChangeLinkExpiry.coder.json(value)
                case .sharedContentChangeLinkPassword(let value): return try Dropbox.TeamLogEventTypeArgSharedContentChangeLinkPassword.coder.json(value)
                case .sharedContentChangeMemberRole(let value): return try Dropbox.TeamLogEventTypeArgSharedContentChangeMemberRole.coder.json(value)
                case .sharedContentChangeViewerInfoPolicy(let value): return try Dropbox.TeamLogEventTypeArgSharedContentChangeViewerInfoPolicy.coder.json(value)
                case .sharedContentClaimInvitation(let value): return try Dropbox.TeamLogEventTypeArgSharedContentClaimInvitation.coder.json(value)
                case .sharedContentCopy(let value): return try Dropbox.TeamLogEventTypeArgSharedContentCopy.coder.json(value)
                case .sharedContentDownload(let value): return try Dropbox.TeamLogEventTypeArgSharedContentDownload.coder.json(value)
                case .sharedContentRelinquishMembership(let value): return try Dropbox.TeamLogEventTypeArgSharedContentRelinquishMembership.coder.json(value)
                case .sharedContentRemoveInvitees(let value): return try Dropbox.TeamLogEventTypeArgSharedContentRemoveInvitees.coder.json(value)
                case .sharedContentRemoveLinkExpiry(let value): return try Dropbox.TeamLogEventTypeArgSharedContentRemoveLinkExpiry.coder.json(value)
                case .sharedContentRemoveLinkPassword(let value): return try Dropbox.TeamLogEventTypeArgSharedContentRemoveLinkPassword.coder.json(value)
                case .sharedContentRemoveMember(let value): return try Dropbox.TeamLogEventTypeArgSharedContentRemoveMember.coder.json(value)
                case .sharedContentRequestAccess(let value): return try Dropbox.TeamLogEventTypeArgSharedContentRequestAccess.coder.json(value)
                case .sharedContentRestoreInvitees(let value): return try Dropbox.TeamLogEventTypeArgSharedContentRestoreInvitees.coder.json(value)
                case .sharedContentRestoreMember(let value): return try Dropbox.TeamLogEventTypeArgSharedContentRestoreMember.coder.json(value)
                case .sharedContentUnshare(let value): return try Dropbox.TeamLogEventTypeArgSharedContentUnshare.coder.json(value)
                case .sharedContentView(let value): return try Dropbox.TeamLogEventTypeArgSharedContentView.coder.json(value)
                case .sharedFolderChangeLinkPolicy(let value): return try Dropbox.TeamLogEventTypeArgSharedFolderChangeLinkPolicy.coder.json(value)
                case .sharedFolderChangeMembersInheritancePolicy(let value): return try Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersInheritancePolicy.coder.json(value)
                case .sharedFolderChangeMembersManagementPolicy(let value): return try Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersManagementPolicy.coder.json(value)
                default: break
                }
                switch value {
                case .sharedFolderChangeMembersPolicy(let value): return try Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersPolicy.coder.json(value)
                case .sharedFolderCreate(let value): return try Dropbox.TeamLogEventTypeArgSharedFolderCreate.coder.json(value)
                case .sharedFolderDeclineInvitation(let value): return try Dropbox.TeamLogEventTypeArgSharedFolderDeclineInvitation.coder.json(value)
                case .sharedFolderMount(let value): return try Dropbox.TeamLogEventTypeArgSharedFolderMount.coder.json(value)
                case .sharedFolderNest(let value): return try Dropbox.TeamLogEventTypeArgSharedFolderNest.coder.json(value)
                case .sharedFolderTransferMembership(let value): return try Dropbox.TeamLogEventTypeArgSharedFolderTransferMembership.coder.json(value)
                case .sharedFolderTransferOwnership(let value): return try Dropbox.TeamLogEventTypeArgSharedFolderTransferOwnership.coder.json(value)
                case .sharedFolderUnmount(let value): return try Dropbox.TeamLogEventTypeArgSharedFolderUnmount.coder.json(value)
                case .sharedLinkAddExpiry(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkAddExpiry.coder.json(value)
                case .sharedLinkChangeExpiry(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkChangeExpiry.coder.json(value)
                case .sharedLinkChangeVisibility(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkChangeVisibility.coder.json(value)
                case .sharedLinkCopy(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkCopy.coder.json(value)
                case .sharedLinkCreate(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkCreate.coder.json(value)
                case .sharedLinkDisable(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkDisable.coder.json(value)
                case .sharedLinkDownload(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkDownload.coder.json(value)
                case .sharedLinkRemoveExpiry(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkRemoveExpiry.coder.json(value)
                case .sharedLinkRemoveVisitor(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkRemoveVisitor.coder.json(value)
                case .sharedLinkSettingsAddExpiration(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkSettingsAddExpiration.coder.json(value)
                case .sharedLinkSettingsAddPassword(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkSettingsAddPassword.coder.json(value)
                case .sharedLinkSettingsAllowDownloadDisabled(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadDisabled.coder.json(value)
                case .sharedLinkSettingsAllowDownloadEnabled(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadEnabled.coder.json(value)
                case .sharedLinkSettingsChangeAudience(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkSettingsChangeAudience.coder.json(value)
                case .sharedLinkSettingsChangeExpiration(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkSettingsChangeExpiration.coder.json(value)
                case .sharedLinkSettingsChangePassword(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkSettingsChangePassword.coder.json(value)
                case .sharedLinkSettingsRemoveExpiration(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemoveExpiration.coder.json(value)
                case .sharedLinkSettingsRemovePassword(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemovePassword.coder.json(value)
                case .sharedLinkShare(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkShare.coder.json(value)
                case .sharedLinkView(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkView.coder.json(value)
                case .sharedNoteOpened(let value): return try Dropbox.TeamLogEventTypeArgSharedNoteOpened.coder.json(value)
                case .shmodelDisableDownloads(let value): return try Dropbox.TeamLogEventTypeArgShmodelDisableDownloads.coder.json(value)
                case .shmodelEnableDownloads(let value): return try Dropbox.TeamLogEventTypeArgShmodelEnableDownloads.coder.json(value)
                case .shmodelGroupShare(let value): return try Dropbox.TeamLogEventTypeArgShmodelGroupShare.coder.json(value)
                case .showcaseAccessGranted(let value): return try Dropbox.TeamLogEventTypeArgShowcaseAccessGranted.coder.json(value)
                case .showcaseAddMember(let value): return try Dropbox.TeamLogEventTypeArgShowcaseAddMember.coder.json(value)
                case .showcaseArchived(let value): return try Dropbox.TeamLogEventTypeArgShowcaseArchived.coder.json(value)
                case .showcaseCreated(let value): return try Dropbox.TeamLogEventTypeArgShowcaseCreated.coder.json(value)
                case .showcaseDeleteComment(let value): return try Dropbox.TeamLogEventTypeArgShowcaseDeleteComment.coder.json(value)
                case .showcaseEdited(let value): return try Dropbox.TeamLogEventTypeArgShowcaseEdited.coder.json(value)
                case .showcaseEditComment(let value): return try Dropbox.TeamLogEventTypeArgShowcaseEditComment.coder.json(value)
                case .showcaseFileAdded(let value): return try Dropbox.TeamLogEventTypeArgShowcaseFileAdded.coder.json(value)
                case .showcaseFileDownload(let value): return try Dropbox.TeamLogEventTypeArgShowcaseFileDownload.coder.json(value)
                case .showcaseFileRemoved(let value): return try Dropbox.TeamLogEventTypeArgShowcaseFileRemoved.coder.json(value)
                case .showcaseFileView(let value): return try Dropbox.TeamLogEventTypeArgShowcaseFileView.coder.json(value)
                case .showcasePermanentlyDeleted(let value): return try Dropbox.TeamLogEventTypeArgShowcasePermanentlyDeleted.coder.json(value)
                case .showcasePostComment(let value): return try Dropbox.TeamLogEventTypeArgShowcasePostComment.coder.json(value)
                case .showcaseRemoveMember(let value): return try Dropbox.TeamLogEventTypeArgShowcaseRemoveMember.coder.json(value)
                case .showcaseRenamed(let value): return try Dropbox.TeamLogEventTypeArgShowcaseRenamed.coder.json(value)
                case .showcaseRequestAccess(let value): return try Dropbox.TeamLogEventTypeArgShowcaseRequestAccess.coder.json(value)
                case .showcaseResolveComment(let value): return try Dropbox.TeamLogEventTypeArgShowcaseResolveComment.coder.json(value)
                case .showcaseRestored(let value): return try Dropbox.TeamLogEventTypeArgShowcaseRestored.coder.json(value)
                case .showcaseTrashed(let value): return try Dropbox.TeamLogEventTypeArgShowcaseTrashed.coder.json(value)
                case .showcaseTrashedDeprecated(let value): return try Dropbox.TeamLogEventTypeArgShowcaseTrashedDeprecated.coder.json(value)
                case .showcaseUnresolveComment(let value): return try Dropbox.TeamLogEventTypeArgShowcaseUnresolveComment.coder.json(value)
                case .showcaseUntrashed(let value): return try Dropbox.TeamLogEventTypeArgShowcaseUntrashed.coder.json(value)
                case .showcaseUntrashedDeprecated(let value): return try Dropbox.TeamLogEventTypeArgShowcaseUntrashedDeprecated.coder.json(value)
                case .showcaseView(let value): return try Dropbox.TeamLogEventTypeArgShowcaseView.coder.json(value)
                case .signSignatureRequestCanceled(let value): return try Dropbox.TeamLogEventTypeArgSignSignatureRequestCanceled.coder.json(value)
                case .signSignatureRequestCompleted(let value): return try Dropbox.TeamLogEventTypeArgSignSignatureRequestCompleted.coder.json(value)
                case .signSignatureRequestDeclined(let value): return try Dropbox.TeamLogEventTypeArgSignSignatureRequestDeclined.coder.json(value)
                case .signSignatureRequestOpened(let value): return try Dropbox.TeamLogEventTypeArgSignSignatureRequestOpened.coder.json(value)
                case .signSignatureRequestReminderSent(let value): return try Dropbox.TeamLogEventTypeArgSignSignatureRequestReminderSent.coder.json(value)
                case .signSignatureRequestSent(let value): return try Dropbox.TeamLogEventTypeArgSignSignatureRequestSent.coder.json(value)
                case .signTemplateCreated(let value): return try Dropbox.TeamLogEventTypeArgSignTemplateCreated.coder.json(value)
                case .signTemplateShared(let value): return try Dropbox.TeamLogEventTypeArgSignTemplateShared.coder.json(value)
                case .riscSecurityEvent(let value): return try Dropbox.TeamLogEventTypeArgRiscSecurityEvent.coder.json(value)
                case .ssoAddCert(let value): return try Dropbox.TeamLogEventTypeArgSsoAddCert.coder.json(value)
                case .ssoAddLoginUrl(let value): return try Dropbox.TeamLogEventTypeArgSsoAddLoginUrl.coder.json(value)
                case .ssoAddLogoutUrl(let value): return try Dropbox.TeamLogEventTypeArgSsoAddLogoutUrl.coder.json(value)
                case .ssoChangeCert(let value): return try Dropbox.TeamLogEventTypeArgSsoChangeCert.coder.json(value)
                case .ssoChangeLoginUrl(let value): return try Dropbox.TeamLogEventTypeArgSsoChangeLoginUrl.coder.json(value)
                case .ssoChangeLogoutUrl(let value): return try Dropbox.TeamLogEventTypeArgSsoChangeLogoutUrl.coder.json(value)
                case .ssoChangeSamlIdentityMode(let value): return try Dropbox.TeamLogEventTypeArgSsoChangeSamlIdentityMode.coder.json(value)
                case .ssoRemoveCert(let value): return try Dropbox.TeamLogEventTypeArgSsoRemoveCert.coder.json(value)
                case .ssoRemoveLoginUrl(let value): return try Dropbox.TeamLogEventTypeArgSsoRemoveLoginUrl.coder.json(value)
                case .ssoRemoveLogoutUrl(let value): return try Dropbox.TeamLogEventTypeArgSsoRemoveLogoutUrl.coder.json(value)
                case .freezeTeamFolder(let value): return try Dropbox.TeamLogEventTypeArgFreezeTeamFolder.coder.json(value)
                case .retrieveFrozenFile(let value): return try Dropbox.TeamLogEventTypeArgRetrieveFrozenFile.coder.json(value)
                case .teamFolderChangeStatus(let value): return try Dropbox.TeamLogEventTypeArgTeamFolderChangeStatus.coder.json(value)
                case .teamFolderCreate(let value): return try Dropbox.TeamLogEventTypeArgTeamFolderCreate.coder.json(value)
                case .teamFolderDowngrade(let value): return try Dropbox.TeamLogEventTypeArgTeamFolderDowngrade.coder.json(value)
                case .teamFolderPermanentlyDelete(let value): return try Dropbox.TeamLogEventTypeArgTeamFolderPermanentlyDelete.coder.json(value)
                case .teamFolderRename(let value): return try Dropbox.TeamLogEventTypeArgTeamFolderRename.coder.json(value)
                case .teamFolderSpaceLimitsChangeCapsType(let value): return try Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeCapsType.coder.json(value)
                case .teamFolderSpaceLimitsChangeLimit(let value): return try Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeLimit.coder.json(value)
                case .teamFolderSpaceLimitsChangeNotificationTarget(let value): return try Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeNotificationTarget.coder.json(value)
                case .teamSelectiveSyncSettingsChanged(let value): return try Dropbox.TeamLogEventTypeArgTeamSelectiveSyncSettingsChanged.coder.json(value)
                case .thawTeamFolder(let value): return try Dropbox.TeamLogEventTypeArgThawTeamFolder.coder.json(value)
                case .accountCaptureChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgAccountCaptureChangePolicy.coder.json(value)
                case .adminEmailRemindersChanged(let value): return try Dropbox.TeamLogEventTypeArgAdminEmailRemindersChanged.coder.json(value)
                case .aiThirdPartySharingDropboxBasePolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgAiThirdPartySharingDropboxBasePolicyChanged.coder.json(value)
                case .allowDownloadDisabled(let value): return try Dropbox.TeamLogEventTypeArgAllowDownloadDisabled.coder.json(value)
                case .allowDownloadEnabled(let value): return try Dropbox.TeamLogEventTypeArgAllowDownloadEnabled.coder.json(value)
                case .appleLoginChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgAppleLoginChangePolicy.coder.json(value)
                case .appPermissionsChanged(let value): return try Dropbox.TeamLogEventTypeArgAppPermissionsChanged.coder.json(value)
                case .cameraUploadsPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgCameraUploadsPolicyChanged.coder.json(value)
                case .captureTeamSpacePolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgCaptureTeamSpacePolicyChanged.coder.json(value)
                case .captureTranscriptPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgCaptureTranscriptPolicyChanged.coder.json(value)
                case .classificationChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgClassificationChangePolicy.coder.json(value)
                case .computerBackupPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgComputerBackupPolicyChanged.coder.json(value)
                case .contentAdministrationPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgContentAdministrationPolicyChanged.coder.json(value)
                default: break
                }
                switch value {
                case .contentDeletionProtectionChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgContentDeletionProtectionChangePolicy.coder.json(value)
                case .dashExternalSharingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgDashExternalSharingPolicyChanged.coder.json(value)
                case .dataPlacementRestrictionChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgDataPlacementRestrictionChangePolicy.coder.json(value)
                case .dataPlacementRestrictionSatisfyPolicy(let value): return try Dropbox.TeamLogEventTypeArgDataPlacementRestrictionSatisfyPolicy.coder.json(value)
                case .defaultTeamFolderSyncPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgDefaultTeamFolderSyncPolicyChanged.coder.json(value)
                case .deviceApprovalsAddException(let value): return try Dropbox.TeamLogEventTypeArgDeviceApprovalsAddException.coder.json(value)
                case .deviceApprovalsChangeDesktopPolicy(let value): return try Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeDesktopPolicy.coder.json(value)
                case .deviceApprovalsChangeMobilePolicy(let value): return try Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeMobilePolicy.coder.json(value)
                case .deviceApprovalsChangeOverageAction(let value): return try Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeOverageAction.coder.json(value)
                case .deviceApprovalsChangeUnlinkAction(let value): return try Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeUnlinkAction.coder.json(value)
                case .deviceApprovalsRemoveException(let value): return try Dropbox.TeamLogEventTypeArgDeviceApprovalsRemoveException.coder.json(value)
                case .directoryRestrictionsAddMembers(let value): return try Dropbox.TeamLogEventTypeArgDirectoryRestrictionsAddMembers.coder.json(value)
                case .directoryRestrictionsRemoveMembers(let value): return try Dropbox.TeamLogEventTypeArgDirectoryRestrictionsRemoveMembers.coder.json(value)
                case .dropboxPasswordsPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgDropboxPasswordsPolicyChanged.coder.json(value)
                case .emailIngestPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgEmailIngestPolicyChanged.coder.json(value)
                case .emmAddException(let value): return try Dropbox.TeamLogEventTypeArgEmmAddException.coder.json(value)
                case .emmChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgEmmChangePolicy.coder.json(value)
                case .emmRemoveException(let value): return try Dropbox.TeamLogEventTypeArgEmmRemoveException.coder.json(value)
                case .enterpriseManagedAuthPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgEnterpriseManagedAuthPolicyChanged.coder.json(value)
                case .extendedVersionHistoryChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgExtendedVersionHistoryChangePolicy.coder.json(value)
                case .externalDriveBackupPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgExternalDriveBackupPolicyChanged.coder.json(value)
                case .fileCommentsChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgFileCommentsChangePolicy.coder.json(value)
                case .fileLockingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgFileLockingPolicyChanged.coder.json(value)
                case .fileProviderMigrationPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgFileProviderMigrationPolicyChanged.coder.json(value)
                case .fileRequestsChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgFileRequestsChangePolicy.coder.json(value)
                case .fileRequestsEmailsEnabled(let value): return try Dropbox.TeamLogEventTypeArgFileRequestsEmailsEnabled.coder.json(value)
                case .fileRequestsEmailsRestrictedToTeamOnly(let value): return try Dropbox.TeamLogEventTypeArgFileRequestsEmailsRestrictedToTeamOnly.coder.json(value)
                case .fileTransfersPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgFileTransfersPolicyChanged.coder.json(value)
                case .flexibleFileNamesPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgFlexibleFileNamesPolicyChanged.coder.json(value)
                case .folderLinkRestrictionPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgFolderLinkRestrictionPolicyChanged.coder.json(value)
                case .googleSsoChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgGoogleSsoChangePolicy.coder.json(value)
                case .groupUserManagementChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgGroupUserManagementChangePolicy.coder.json(value)
                case .integrationPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgIntegrationPolicyChanged.coder.json(value)
                case .inviteAcceptanceEmailPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgInviteAcceptanceEmailPolicyChanged.coder.json(value)
                case .mediaHubAddingPeoplePolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgMediaHubAddingPeoplePolicyChanged.coder.json(value)
                case .mediaHubDownloadPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgMediaHubDownloadPolicyChanged.coder.json(value)
                case .mediaHubLinkSharingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgMediaHubLinkSharingPolicyChanged.coder.json(value)
                case .memberRequestsChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgMemberRequestsChangePolicy.coder.json(value)
                case .memberSendInvitePolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgMemberSendInvitePolicyChanged.coder.json(value)
                case .memberSpaceLimitsAddException(let value): return try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsAddException.coder.json(value)
                case .memberSpaceLimitsChangeCapsTypePolicy(let value): return try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCapsTypePolicy.coder.json(value)
                case .memberSpaceLimitsChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangePolicy.coder.json(value)
                case .memberSpaceLimitsRemoveException(let value): return try Dropbox.TeamLogEventTypeArgMemberSpaceLimitsRemoveException.coder.json(value)
                case .memberSuggestionsChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgMemberSuggestionsChangePolicy.coder.json(value)
                case .microsoftLoginChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgMicrosoftLoginChangePolicy.coder.json(value)
                case .microsoftOfficeAddinChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgMicrosoftOfficeAddinChangePolicy.coder.json(value)
                case .multiTeamIdentityPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgMultiTeamIdentityPolicyChanged.coder.json(value)
                case .networkControlChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgNetworkControlChangePolicy.coder.json(value)
                case .paperChangeDeploymentPolicy(let value): return try Dropbox.TeamLogEventTypeArgPaperChangeDeploymentPolicy.coder.json(value)
                case .paperChangeMemberLinkPolicy(let value): return try Dropbox.TeamLogEventTypeArgPaperChangeMemberLinkPolicy.coder.json(value)
                case .paperChangeMemberPolicy(let value): return try Dropbox.TeamLogEventTypeArgPaperChangeMemberPolicy.coder.json(value)
                case .paperChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgPaperChangePolicy.coder.json(value)
                case .paperDefaultFolderPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgPaperDefaultFolderPolicyChanged.coder.json(value)
                case .paperDesktopPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgPaperDesktopPolicyChanged.coder.json(value)
                case .paperEnabledUsersGroupAddition(let value): return try Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupAddition.coder.json(value)
                case .paperEnabledUsersGroupRemoval(let value): return try Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupRemoval.coder.json(value)
                case .paperOfflineModePolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgPaperOfflineModePolicyChanged.coder.json(value)
                case .passkeyLoginPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgPasskeyLoginPolicyChanged.coder.json(value)
                case .passwordStrengthRequirementsChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgPasswordStrengthRequirementsChangePolicy.coder.json(value)
                case .permanentDeleteChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgPermanentDeleteChangePolicy.coder.json(value)
                case .previewsAiPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgPreviewsAiPolicyChanged.coder.json(value)
                case .replayAddingPeoplePolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgReplayAddingPeoplePolicyChanged.coder.json(value)
                case .replaySharingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgReplaySharingPolicyChanged.coder.json(value)
                case .resellerSupportChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgResellerSupportChangePolicy.coder.json(value)
                case .rewindPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgRewindPolicyChanged.coder.json(value)
                case .sendAndTrackPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgSendAndTrackPolicyChanged.coder.json(value)
                case .sendExternalSharingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgSendExternalSharingPolicyChanged.coder.json(value)
                case .sendForSignaturePolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgSendForSignaturePolicyChanged.coder.json(value)
                case .sharedLinkDefaultPermissionsPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgSharedLinkDefaultPermissionsPolicyChanged.coder.json(value)
                case .sharingChangeFolderJoinPolicy(let value): return try Dropbox.TeamLogEventTypeArgSharingChangeFolderJoinPolicy.coder.json(value)
                case .sharingChangeLinkAllowChangeExpirationPolicy(let value): return try Dropbox.TeamLogEventTypeArgSharingChangeLinkAllowChangeExpirationPolicy.coder.json(value)
                case .sharingChangeLinkDefaultExpirationPolicy(let value): return try Dropbox.TeamLogEventTypeArgSharingChangeLinkDefaultExpirationPolicy.coder.json(value)
                case .sharingChangeLinkEnforcePasswordPolicy(let value): return try Dropbox.TeamLogEventTypeArgSharingChangeLinkEnforcePasswordPolicy.coder.json(value)
                case .sharingChangeLinkPolicy(let value): return try Dropbox.TeamLogEventTypeArgSharingChangeLinkPolicy.coder.json(value)
                case .sharingChangeMemberPolicy(let value): return try Dropbox.TeamLogEventTypeArgSharingChangeMemberPolicy.coder.json(value)
                case .showcaseChangeDownloadPolicy(let value): return try Dropbox.TeamLogEventTypeArgShowcaseChangeDownloadPolicy.coder.json(value)
                case .showcaseChangeEnabledPolicy(let value): return try Dropbox.TeamLogEventTypeArgShowcaseChangeEnabledPolicy.coder.json(value)
                case .showcaseChangeExternalSharingPolicy(let value): return try Dropbox.TeamLogEventTypeArgShowcaseChangeExternalSharingPolicy.coder.json(value)
                case .signExternalSharingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgSignExternalSharingPolicyChanged.coder.json(value)
                case .signTemplateCreationPermissionChanged(let value): return try Dropbox.TeamLogEventTypeArgSignTemplateCreationPermissionChanged.coder.json(value)
                case .smarterSmartSyncPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgSmarterSmartSyncPolicyChanged.coder.json(value)
                case .smartSyncChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgSmartSyncChangePolicy.coder.json(value)
                case .smartSyncNotOptOut(let value): return try Dropbox.TeamLogEventTypeArgSmartSyncNotOptOut.coder.json(value)
                case .smartSyncOptOut(let value): return try Dropbox.TeamLogEventTypeArgSmartSyncOptOut.coder.json(value)
                case .ssoChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgSsoChangePolicy.coder.json(value)
                case .stackCrossTeamAccessPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgStackCrossTeamAccessPolicyChanged.coder.json(value)
                case .teamBrandingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgTeamBrandingPolicyChanged.coder.json(value)
                case .teamExtensionsPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgTeamExtensionsPolicyChanged.coder.json(value)
                case .teamExternalSharingControlsActivationStateChanged(let value): return try Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsActivationStateChanged.coder.json(value)
                case .teamExternalSharingControlsRecipientListsChanged(let value): return try Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsRecipientListsChanged.coder.json(value)
                case .teamMemberStorageRequestPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgTeamMemberStorageRequestPolicyChanged.coder.json(value)
                case .teamSelectiveSyncPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgTeamSelectiveSyncPolicyChanged.coder.json(value)
                case .teamSharingWhitelistSubjectsChanged(let value): return try Dropbox.TeamLogEventTypeArgTeamSharingWhitelistSubjectsChanged.coder.json(value)
                case .tfaAddException(let value): return try Dropbox.TeamLogEventTypeArgTfaAddException.coder.json(value)
                case .tfaChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgTfaChangePolicy.coder.json(value)
                case .tfaRemoveException(let value): return try Dropbox.TeamLogEventTypeArgTfaRemoveException.coder.json(value)
                case .topLevelContentPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgTopLevelContentPolicyChanged.coder.json(value)
                case .twoAccountChangePolicy(let value): return try Dropbox.TeamLogEventTypeArgTwoAccountChangePolicy.coder.json(value)
                case .viewerInfoPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgViewerInfoPolicyChanged.coder.json(value)
                case .watermarkingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeArgWatermarkingPolicyChanged.coder.json(value)
                default: break
                }
                switch value {
                case .webSessionsChangeActiveSessionLimit(let value): return try Dropbox.TeamLogEventTypeArgWebSessionsChangeActiveSessionLimit.coder.json(value)
                case .webSessionsChangeFixedLengthPolicy(let value): return try Dropbox.TeamLogEventTypeArgWebSessionsChangeFixedLengthPolicy.coder.json(value)
                case .webSessionsChangeIdleLengthPolicy(let value): return try Dropbox.TeamLogEventTypeArgWebSessionsChangeIdleLengthPolicy.coder.json(value)
                case .dataResidencyMigrationRequestSuccessful(let value): return try Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestSuccessful.coder.json(value)
                case .dataResidencyMigrationRequestUnsuccessful(let value): return try Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestUnsuccessful.coder.json(value)
                case .teamMergeFrom(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeFrom.coder.json(value)
                case .teamMergeTo(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeTo.coder.json(value)
                case .teamProfileAddBackground(let value): return try Dropbox.TeamLogEventTypeArgTeamProfileAddBackground.coder.json(value)
                case .teamProfileAddLogo(let value): return try Dropbox.TeamLogEventTypeArgTeamProfileAddLogo.coder.json(value)
                case .teamProfileChangeBackground(let value): return try Dropbox.TeamLogEventTypeArgTeamProfileChangeBackground.coder.json(value)
                case .teamProfileChangeDefaultLanguage(let value): return try Dropbox.TeamLogEventTypeArgTeamProfileChangeDefaultLanguage.coder.json(value)
                case .teamProfileChangeLogo(let value): return try Dropbox.TeamLogEventTypeArgTeamProfileChangeLogo.coder.json(value)
                case .teamProfileChangeName(let value): return try Dropbox.TeamLogEventTypeArgTeamProfileChangeName.coder.json(value)
                case .teamProfileRemoveBackground(let value): return try Dropbox.TeamLogEventTypeArgTeamProfileRemoveBackground.coder.json(value)
                case .teamProfileRemoveLogo(let value): return try Dropbox.TeamLogEventTypeArgTeamProfileRemoveLogo.coder.json(value)
                case .passkeyAdd(let value): return try Dropbox.TeamLogEventTypeArgPasskeyAdd.coder.json(value)
                case .passkeyRemove(let value): return try Dropbox.TeamLogEventTypeArgPasskeyRemove.coder.json(value)
                case .tfaAddBackupPhone(let value): return try Dropbox.TeamLogEventTypeArgTfaAddBackupPhone.coder.json(value)
                case .tfaAddSecurityKey(let value): return try Dropbox.TeamLogEventTypeArgTfaAddSecurityKey.coder.json(value)
                case .tfaChangeBackupPhone(let value): return try Dropbox.TeamLogEventTypeArgTfaChangeBackupPhone.coder.json(value)
                case .tfaChangeStatus(let value): return try Dropbox.TeamLogEventTypeArgTfaChangeStatus.coder.json(value)
                case .tfaRemoveBackupPhone(let value): return try Dropbox.TeamLogEventTypeArgTfaRemoveBackupPhone.coder.json(value)
                case .tfaRemoveSecurityKey(let value): return try Dropbox.TeamLogEventTypeArgTfaRemoveSecurityKey.coder.json(value)
                case .tfaReset(let value): return try Dropbox.TeamLogEventTypeArgTfaReset.coder.json(value)
                case .changedEnterpriseAdminRole(let value): return try Dropbox.TeamLogEventTypeArgChangedEnterpriseAdminRole.coder.json(value)
                case .changedEnterpriseConnectedTeamStatus(let value): return try Dropbox.TeamLogEventTypeArgChangedEnterpriseConnectedTeamStatus.coder.json(value)
                case .endedEnterpriseAdminSession(let value): return try Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSession.coder.json(value)
                case .endedEnterpriseAdminSessionDeprecated(let value): return try Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSessionDeprecated.coder.json(value)
                case .enterpriseSettingsLocking(let value): return try Dropbox.TeamLogEventTypeArgEnterpriseSettingsLocking.coder.json(value)
                case .guestAdminChangeStatus(let value): return try Dropbox.TeamLogEventTypeArgGuestAdminChangeStatus.coder.json(value)
                case .startedEnterpriseAdminSession(let value): return try Dropbox.TeamLogEventTypeArgStartedEnterpriseAdminSession.coder.json(value)
                case .teamMergeRequestAccepted(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestAccepted.coder.json(value)
                case .teamMergeRequestAcceptedShownToPrimaryTeam(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestAcceptedShownToPrimaryTeam.coder.json(value)
                case .teamMergeRequestAcceptedShownToSecondaryTeam(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestAcceptedShownToSecondaryTeam.coder.json(value)
                case .teamMergeRequestAutoCanceled(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestAutoCanceled.coder.json(value)
                case .teamMergeRequestCanceled(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceled.coder.json(value)
                case .teamMergeRequestCanceledShownToPrimaryTeam(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceledShownToPrimaryTeam.coder.json(value)
                case .teamMergeRequestCanceledShownToSecondaryTeam(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceledShownToSecondaryTeam.coder.json(value)
                case .teamMergeRequestExpired(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestExpired.coder.json(value)
                case .teamMergeRequestExpiredShownToPrimaryTeam(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToPrimaryTeam.coder.json(value)
                case .teamMergeRequestExpiredShownToSecondaryTeam(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToSecondaryTeam.coder.json(value)
                case .teamMergeRequestRejectedShownToPrimaryTeam(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToPrimaryTeam.coder.json(value)
                case .teamMergeRequestRejectedShownToSecondaryTeam(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToSecondaryTeam.coder.json(value)
                case .teamMergeRequestReminder(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestReminder.coder.json(value)
                case .teamMergeRequestReminderShownToPrimaryTeam(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestReminderShownToPrimaryTeam.coder.json(value)
                case .teamMergeRequestReminderShownToSecondaryTeam(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestReminderShownToSecondaryTeam.coder.json(value)
                case .teamMergeRequestRevoked(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestRevoked.coder.json(value)
                case .teamMergeRequestSentShownToPrimaryTeam(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestSentShownToPrimaryTeam.coder.json(value)
                case .teamMergeRequestSentShownToSecondaryTeam(let value): return try Dropbox.TeamLogEventTypeArgTeamMergeRequestSentShownToSecondaryTeam.coder.json(value)
                default: break
                }
                throw .unknown
            }
        )
    }
}
