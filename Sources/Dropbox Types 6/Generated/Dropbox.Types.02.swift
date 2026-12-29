public import Dropbox_Types_1
public import Dropbox_Types_2
public import Dropbox_Types_3
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogEventType: Hashable, Sendable, JSON.Coded {
        indirect case adminAlertingAlertStateChanged(Dropbox.TeamLogEventTypeAdminAlertingAlertStateChanged)
        indirect case adminAlertingChangedAlertConfig(Dropbox.TeamLogEventTypeAdminAlertingChangedAlertConfig)
        indirect case adminAlertingTriggeredAlert(Dropbox.TeamLogEventTypeAdminAlertingTriggeredAlert)
        indirect case ransomwareRestoreProcessCompleted(Dropbox.TeamLogEventTypeRansomwareRestoreProcessCompleted)
        indirect case ransomwareRestoreProcessStarted(Dropbox.TeamLogEventTypeRansomwareRestoreProcessStarted)
        indirect case appBlockedByPermissions(Dropbox.TeamLogEventTypeAppBlockedByPermissions)
        indirect case appLinkTeam(Dropbox.TeamLogEventTypeAppLinkTeam)
        indirect case appLinkUser(Dropbox.TeamLogEventTypeAppLinkUser)
        indirect case appUnlinkTeam(Dropbox.TeamLogEventTypeAppUnlinkTeam)
        indirect case appUnlinkUser(Dropbox.TeamLogEventTypeAppUnlinkUser)
        indirect case integrationConnected(Dropbox.TeamLogEventTypeIntegrationConnected)
        indirect case integrationDisconnected(Dropbox.TeamLogEventTypeIntegrationDisconnected)
        indirect case fileAddComment(Dropbox.TeamLogEventTypeFileAddComment)
        indirect case fileChangeCommentSubscription(Dropbox.TeamLogEventTypeFileChangeCommentSubscription)
        indirect case fileDeleteComment(Dropbox.TeamLogEventTypeFileDeleteComment)
        indirect case fileEditComment(Dropbox.TeamLogEventTypeFileEditComment)
        indirect case fileLikeComment(Dropbox.TeamLogEventTypeFileLikeComment)
        indirect case fileResolveComment(Dropbox.TeamLogEventTypeFileResolveComment)
        indirect case fileUnlikeComment(Dropbox.TeamLogEventTypeFileUnlikeComment)
        indirect case fileUnresolveComment(Dropbox.TeamLogEventTypeFileUnresolveComment)
        indirect case dashAddedCommentToStack(Dropbox.TeamLogEventTypeDashAddedCommentToStack)
        indirect case dashAddedConnector(Dropbox.TeamLogEventTypeDashAddedConnector)
        indirect case dashAddedLinkToStack(Dropbox.TeamLogEventTypeDashAddedLinkToStack)
        indirect case dashAddedTeamEmailDomainAllowlist(Dropbox.TeamLogEventTypeDashAddedTeamEmailDomainAllowlist)
        indirect case dashAdminAddedOrgWideConnector(Dropbox.TeamLogEventTypeDashAdminAddedOrgWideConnector)
        indirect case dashAdminDisabledConnector(Dropbox.TeamLogEventTypeDashAdminDisabledConnector)
        indirect case dashAdminEnabledConnector(Dropbox.TeamLogEventTypeDashAdminEnabledConnector)
        indirect case dashAdminRemovedOrgWideConnector(Dropbox.TeamLogEventTypeDashAdminRemovedOrgWideConnector)
        indirect case dashArchivedStack(Dropbox.TeamLogEventTypeDashArchivedStack)
        indirect case dashChangedAudienceOfSharedLinkToStack(Dropbox.TeamLogEventTypeDashChangedAudienceOfSharedLinkToStack)
        indirect case dashClonedStack(Dropbox.TeamLogEventTypeDashClonedStack)
        indirect case dashConnectorToolsCall(Dropbox.TeamLogEventTypeDashConnectorToolsCall)
        indirect case dashCreatedStack(Dropbox.TeamLogEventTypeDashCreatedStack)
        indirect case dashDeletedCommentFromStack(Dropbox.TeamLogEventTypeDashDeletedCommentFromStack)
        indirect case dashDeletedStack(Dropbox.TeamLogEventTypeDashDeletedStack)
        indirect case dashEditedCommentInStack(Dropbox.TeamLogEventTypeDashEditedCommentInStack)
        indirect case dashExternalUserOpenedStack(Dropbox.TeamLogEventTypeDashExternalUserOpenedStack)
        indirect case dashFirstLaunchedDesktop(Dropbox.TeamLogEventTypeDashFirstLaunchedDesktop)
        indirect case dashFirstLaunchedExtension(Dropbox.TeamLogEventTypeDashFirstLaunchedExtension)
        indirect case dashFirstLaunchedWebStartPage(Dropbox.TeamLogEventTypeDashFirstLaunchedWebStartPage)
        indirect case dashOpenedSharedLinkToStack(Dropbox.TeamLogEventTypeDashOpenedSharedLinkToStack)
        indirect case dashOpenedStack(Dropbox.TeamLogEventTypeDashOpenedStack)
        indirect case dashPreviewOptOutStatusChanged(Dropbox.TeamLogEventTypeDashPreviewOptOutStatusChanged)
        indirect case dashRemovedConnector(Dropbox.TeamLogEventTypeDashRemovedConnector)
        indirect case dashRemovedLinkFromStack(Dropbox.TeamLogEventTypeDashRemovedLinkFromStack)
        indirect case dashRemovedSharedLinkToStack(Dropbox.TeamLogEventTypeDashRemovedSharedLinkToStack)
        indirect case dashRemovedTeamEmailDomainAllowlist(Dropbox.TeamLogEventTypeDashRemovedTeamEmailDomainAllowlist)
        indirect case dashRenamedStack(Dropbox.TeamLogEventTypeDashRenamedStack)
        indirect case dashSharedLinkToStack(Dropbox.TeamLogEventTypeDashSharedLinkToStack)
        indirect case dashUnarchivedStack(Dropbox.TeamLogEventTypeDashUnarchivedStack)
        indirect case dashViewedCompanyStack(Dropbox.TeamLogEventTypeDashViewedCompanyStack)
        indirect case dashViewedExternalAiActivityReport(Dropbox.TeamLogEventTypeDashViewedExternalAiActivityReport)
        indirect case governancePolicyAddFolders(Dropbox.TeamLogEventTypeGovernancePolicyAddFolders)
        indirect case governancePolicyAddFolderFailed(Dropbox.TeamLogEventTypeGovernancePolicyAddFolderFailed)
        indirect case governancePolicyContentDisposed(Dropbox.TeamLogEventTypeGovernancePolicyContentDisposed)
        indirect case governancePolicyCreate(Dropbox.TeamLogEventTypeGovernancePolicyCreate)
        indirect case governancePolicyDelete(Dropbox.TeamLogEventTypeGovernancePolicyDelete)
        indirect case governancePolicyEditDetails(Dropbox.TeamLogEventTypeGovernancePolicyEditDetails)
        indirect case governancePolicyEditDuration(Dropbox.TeamLogEventTypeGovernancePolicyEditDuration)
        indirect case governancePolicyExportCreated(Dropbox.TeamLogEventTypeGovernancePolicyExportCreated)
        indirect case governancePolicyExportRemoved(Dropbox.TeamLogEventTypeGovernancePolicyExportRemoved)
        indirect case governancePolicyRemoveFolders(Dropbox.TeamLogEventTypeGovernancePolicyRemoveFolders)
        indirect case governancePolicyReportCreated(Dropbox.TeamLogEventTypeGovernancePolicyReportCreated)
        indirect case governancePolicyZipPartDownloaded(Dropbox.TeamLogEventTypeGovernancePolicyZipPartDownloaded)
        indirect case legalHoldsActivateAHold(Dropbox.TeamLogEventTypeLegalHoldsActivateAHold)
        indirect case legalHoldsAddMembers(Dropbox.TeamLogEventTypeLegalHoldsAddMembers)
        indirect case legalHoldsChangeHoldDetails(Dropbox.TeamLogEventTypeLegalHoldsChangeHoldDetails)
        indirect case legalHoldsChangeHoldName(Dropbox.TeamLogEventTypeLegalHoldsChangeHoldName)
        indirect case legalHoldsExportAHold(Dropbox.TeamLogEventTypeLegalHoldsExportAHold)
        indirect case legalHoldsExportCancelled(Dropbox.TeamLogEventTypeLegalHoldsExportCancelled)
        indirect case legalHoldsExportDownloaded(Dropbox.TeamLogEventTypeLegalHoldsExportDownloaded)
        indirect case legalHoldsExportRemoved(Dropbox.TeamLogEventTypeLegalHoldsExportRemoved)
        indirect case legalHoldsReleaseAHold(Dropbox.TeamLogEventTypeLegalHoldsReleaseAHold)
        indirect case legalHoldsRemoveMembers(Dropbox.TeamLogEventTypeLegalHoldsRemoveMembers)
        indirect case legalHoldsReportAHold(Dropbox.TeamLogEventTypeLegalHoldsReportAHold)
        indirect case deviceChangeIpDesktop(Dropbox.TeamLogEventTypeDeviceChangeIpDesktop)
        indirect case deviceChangeIpMobile(Dropbox.TeamLogEventTypeDeviceChangeIpMobile)
        indirect case deviceChangeIpWeb(Dropbox.TeamLogEventTypeDeviceChangeIpWeb)
        indirect case deviceDeleteOnUnlinkFail(Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkFail)
        indirect case deviceDeleteOnUnlinkSuccess(Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkSuccess)
        indirect case deviceLinkFail(Dropbox.TeamLogEventTypeDeviceLinkFail)
        indirect case deviceLinkSuccess(Dropbox.TeamLogEventTypeDeviceLinkSuccess)
        indirect case deviceManagementDisabled(Dropbox.TeamLogEventTypeDeviceManagementDisabled)
        indirect case deviceManagementEnabled(Dropbox.TeamLogEventTypeDeviceManagementEnabled)
        indirect case deviceSyncBackupStatusChanged(Dropbox.TeamLogEventTypeDeviceSyncBackupStatusChanged)
        indirect case deviceUnlink(Dropbox.TeamLogEventTypeDeviceUnlink)
        indirect case dropboxPasswordsExported(Dropbox.TeamLogEventTypeDropboxPasswordsExported)
        indirect case dropboxPasswordsNewDeviceEnrolled(Dropbox.TeamLogEventTypeDropboxPasswordsNewDeviceEnrolled)
        indirect case emmRefreshAuthToken(Dropbox.TeamLogEventTypeEmmRefreshAuthToken)
        indirect case externalDriveBackupEligibilityStatusChecked(Dropbox.TeamLogEventTypeExternalDriveBackupEligibilityStatusChecked)
        indirect case externalDriveBackupStatusChanged(Dropbox.TeamLogEventTypeExternalDriveBackupStatusChanged)
        indirect case accountCaptureChangeAvailability(Dropbox.TeamLogEventTypeAccountCaptureChangeAvailability)
        indirect case accountCaptureMigrateAccount(Dropbox.TeamLogEventTypeAccountCaptureMigrateAccount)
        indirect case accountCaptureNotificationEmailsSent(Dropbox.TeamLogEventTypeAccountCaptureNotificationEmailsSent)
        indirect case accountCaptureRelinquishAccount(Dropbox.TeamLogEventTypeAccountCaptureRelinquishAccount)
        indirect case disabledDomainInvites(Dropbox.TeamLogEventTypeDisabledDomainInvites)
        indirect case domainInvitesApproveRequestToJoinTeam(Dropbox.TeamLogEventTypeDomainInvitesApproveRequestToJoinTeam)
        indirect case domainInvitesDeclineRequestToJoinTeam(Dropbox.TeamLogEventTypeDomainInvitesDeclineRequestToJoinTeam)
        indirect case domainInvitesEmailExistingUsers(Dropbox.TeamLogEventTypeDomainInvitesEmailExistingUsers)
        indirect case domainInvitesRequestToJoinTeam(Dropbox.TeamLogEventTypeDomainInvitesRequestToJoinTeam)
        indirect case domainInvitesSetInviteNewUserPrefToNo(Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToNo)
        indirect case domainInvitesSetInviteNewUserPrefToYes(Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToYes)
        indirect case domainVerificationAddDomainFail(Dropbox.TeamLogEventTypeDomainVerificationAddDomainFail)
        indirect case domainVerificationAddDomainSuccess(Dropbox.TeamLogEventTypeDomainVerificationAddDomainSuccess)
        indirect case domainVerificationRemoveDomain(Dropbox.TeamLogEventTypeDomainVerificationRemoveDomain)
        indirect case enabledDomainInvites(Dropbox.TeamLogEventTypeEnabledDomainInvites)
        indirect case encryptedFolderCancelTeamKeyRotation(Dropbox.TeamLogEventTypeEncryptedFolderCancelTeamKeyRotation)
        indirect case encryptedFolderEnrollBackupKey(Dropbox.TeamLogEventTypeEncryptedFolderEnrollBackupKey)
        indirect case encryptedFolderEnrollClient(Dropbox.TeamLogEventTypeEncryptedFolderEnrollClient)
        indirect case encryptedFolderEnrollTeam(Dropbox.TeamLogEventTypeEncryptedFolderEnrollTeam)
        indirect case encryptedFolderFinishTeamUnenrollment(Dropbox.TeamLogEventTypeEncryptedFolderFinishTeamUnenrollment)
        indirect case encryptedFolderInitTeamKeyRotation(Dropbox.TeamLogEventTypeEncryptedFolderInitTeamKeyRotation)
        indirect case encryptedFolderInitTeamUnenrollment(Dropbox.TeamLogEventTypeEncryptedFolderInitTeamUnenrollment)
        indirect case encryptedFolderRemoveBackupKey(Dropbox.TeamLogEventTypeEncryptedFolderRemoveBackupKey)
        indirect case encryptedFolderRotateTeamKey(Dropbox.TeamLogEventTypeEncryptedFolderRotateTeamKey)
        indirect case encryptedFolderUnenrollClient(Dropbox.TeamLogEventTypeEncryptedFolderUnenrollClient)
        indirect case teamEncryptionKeyActivateKey(Dropbox.TeamLogEventTypeTeamEncryptionKeyActivateKey)
        indirect case teamEncryptionKeyCancelKeyDeletion(Dropbox.TeamLogEventTypeTeamEncryptionKeyCancelKeyDeletion)
        indirect case teamEncryptionKeyCreateKey(Dropbox.TeamLogEventTypeTeamEncryptionKeyCreateKey)
        indirect case teamEncryptionKeyDeactivateKey(Dropbox.TeamLogEventTypeTeamEncryptionKeyDeactivateKey)
        indirect case teamEncryptionKeyDeleteKey(Dropbox.TeamLogEventTypeTeamEncryptionKeyDeleteKey)
        indirect case teamEncryptionKeyDisableKey(Dropbox.TeamLogEventTypeTeamEncryptionKeyDisableKey)
        indirect case teamEncryptionKeyEnableKey(Dropbox.TeamLogEventTypeTeamEncryptionKeyEnableKey)
        indirect case teamEncryptionKeyRotateKey(Dropbox.TeamLogEventTypeTeamEncryptionKeyRotateKey)
        indirect case teamEncryptionKeyScheduleKeyDeletion(Dropbox.TeamLogEventTypeTeamEncryptionKeyScheduleKeyDeletion)
        indirect case applyNamingConvention(Dropbox.TeamLogEventTypeApplyNamingConvention)
        indirect case createFolder(Dropbox.TeamLogEventTypeCreateFolder)
        indirect case fileAdd(Dropbox.TeamLogEventTypeFileAdd)
        indirect case fileAddFromAutomation(Dropbox.TeamLogEventTypeFileAddFromAutomation)
        indirect case fileCopy(Dropbox.TeamLogEventTypeFileCopy)
        indirect case fileDelete(Dropbox.TeamLogEventTypeFileDelete)
        indirect case fileDownload(Dropbox.TeamLogEventTypeFileDownload)
        indirect case fileEdit(Dropbox.TeamLogEventTypeFileEdit)
        indirect case fileGetCopyReference(Dropbox.TeamLogEventTypeFileGetCopyReference)
        indirect case fileLockingLockStatusChanged(Dropbox.TeamLogEventTypeFileLockingLockStatusChanged)
        indirect case fileMove(Dropbox.TeamLogEventTypeFileMove)
        indirect case filePermanentlyDelete(Dropbox.TeamLogEventTypeFilePermanentlyDelete)
        indirect case filePreview(Dropbox.TeamLogEventTypeFilePreview)
        indirect case fileRename(Dropbox.TeamLogEventTypeFileRename)
        indirect case fileRestore(Dropbox.TeamLogEventTypeFileRestore)
        indirect case fileRevert(Dropbox.TeamLogEventTypeFileRevert)
        indirect case fileRollbackChanges(Dropbox.TeamLogEventTypeFileRollbackChanges)
        indirect case fileSaveCopyReference(Dropbox.TeamLogEventTypeFileSaveCopyReference)
        indirect case folderOverviewDescriptionChanged(Dropbox.TeamLogEventTypeFolderOverviewDescriptionChanged)
        indirect case folderOverviewItemPinned(Dropbox.TeamLogEventTypeFolderOverviewItemPinned)
        indirect case folderOverviewItemUnpinned(Dropbox.TeamLogEventTypeFolderOverviewItemUnpinned)
        indirect case mediaHubFileDownloaded(Dropbox.TeamLogEventTypeMediaHubFileDownloaded)
        indirect case objectLabelAdded(Dropbox.TeamLogEventTypeObjectLabelAdded)
        indirect case objectLabelRemoved(Dropbox.TeamLogEventTypeObjectLabelRemoved)
        indirect case objectLabelUpdatedValue(Dropbox.TeamLogEventTypeObjectLabelUpdatedValue)
        indirect case organizeFolderWithTidy(Dropbox.TeamLogEventTypeOrganizeFolderWithTidy)
        indirect case replayFileDelete(Dropbox.TeamLogEventTypeReplayFileDelete)
        indirect case replayFileDownloaded(Dropbox.TeamLogEventTypeReplayFileDownloaded)
        indirect case replayTeamProjectCreated(Dropbox.TeamLogEventTypeReplayTeamProjectCreated)
        indirect case rewindFolder(Dropbox.TeamLogEventTypeRewindFolder)
        indirect case undoNamingConvention(Dropbox.TeamLogEventTypeUndoNamingConvention)
        indirect case undoOrganizeFolderWithTidy(Dropbox.TeamLogEventTypeUndoOrganizeFolderWithTidy)
        indirect case userTagsAdded(Dropbox.TeamLogEventTypeUserTagsAdded)
        indirect case userTagsRemoved(Dropbox.TeamLogEventTypeUserTagsRemoved)
        indirect case emailIngestReceiveFile(Dropbox.TeamLogEventTypeEmailIngestReceiveFile)
        indirect case fileRequestAutoClose(Dropbox.TeamLogEventTypeFileRequestAutoClose)
        indirect case fileRequestChange(Dropbox.TeamLogEventTypeFileRequestChange)
        indirect case fileRequestClose(Dropbox.TeamLogEventTypeFileRequestClose)
        indirect case fileRequestCreate(Dropbox.TeamLogEventTypeFileRequestCreate)
        indirect case fileRequestDelete(Dropbox.TeamLogEventTypeFileRequestDelete)
        indirect case fileRequestReceiveFile(Dropbox.TeamLogEventTypeFileRequestReceiveFile)
        indirect case groupAddExternalId(Dropbox.TeamLogEventTypeGroupAddExternalId)
        indirect case groupAddMember(Dropbox.TeamLogEventTypeGroupAddMember)
        indirect case groupChangeExternalId(Dropbox.TeamLogEventTypeGroupChangeExternalId)
        indirect case groupChangeManagementType(Dropbox.TeamLogEventTypeGroupChangeManagementType)
        indirect case groupChangeMemberRole(Dropbox.TeamLogEventTypeGroupChangeMemberRole)
        indirect case groupCreate(Dropbox.TeamLogEventTypeGroupCreate)
        indirect case groupDelete(Dropbox.TeamLogEventTypeGroupDelete)
        indirect case groupDescriptionUpdated(Dropbox.TeamLogEventTypeGroupDescriptionUpdated)
        indirect case groupExternalSharingSettingOverrideChanged(Dropbox.TeamLogEventTypeGroupExternalSharingSettingOverrideChanged)
        indirect case groupJoinPolicyUpdated(Dropbox.TeamLogEventTypeGroupJoinPolicyUpdated)
        indirect case groupMoved(Dropbox.TeamLogEventTypeGroupMoved)
        indirect case groupRemoveExternalId(Dropbox.TeamLogEventTypeGroupRemoveExternalId)
        indirect case groupRemoveMember(Dropbox.TeamLogEventTypeGroupRemoveMember)
        indirect case groupRename(Dropbox.TeamLogEventTypeGroupRename)
        indirect case accountLockOrUnlocked(Dropbox.TeamLogEventTypeAccountLockOrUnlocked)
        indirect case emmError(Dropbox.TeamLogEventTypeEmmError)
        indirect case guestAdminSignedInViaTrustedTeams(Dropbox.TeamLogEventTypeGuestAdminSignedInViaTrustedTeams)
        indirect case guestAdminSignedOutViaTrustedTeams(Dropbox.TeamLogEventTypeGuestAdminSignedOutViaTrustedTeams)
        indirect case loginFail(Dropbox.TeamLogEventTypeLoginFail)
        indirect case loginSuccess(Dropbox.TeamLogEventTypeLoginSuccess)
        indirect case logout(Dropbox.TeamLogEventTypeLogout)
        indirect case resellerSupportSessionEnd(Dropbox.TeamLogEventTypeResellerSupportSessionEnd)
        indirect case resellerSupportSessionStart(Dropbox.TeamLogEventTypeResellerSupportSessionStart)
        indirect case signInAsSessionEnd(Dropbox.TeamLogEventTypeSignInAsSessionEnd)
        indirect case signInAsSessionStart(Dropbox.TeamLogEventTypeSignInAsSessionStart)
        indirect case ssoError(Dropbox.TeamLogEventTypeSsoError)
        indirect case addonAssigned(Dropbox.TeamLogEventTypeAddonAssigned)
        indirect case addonRemoved(Dropbox.TeamLogEventTypeAddonRemoved)
        indirect case backupAdminInvitationSent(Dropbox.TeamLogEventTypeBackupAdminInvitationSent)
        indirect case backupInvitationOpened(Dropbox.TeamLogEventTypeBackupInvitationOpened)
        indirect case createTeamInviteLink(Dropbox.TeamLogEventTypeCreateTeamInviteLink)
        indirect case deleteTeamInviteLink(Dropbox.TeamLogEventTypeDeleteTeamInviteLink)
        indirect case memberAddExternalId(Dropbox.TeamLogEventTypeMemberAddExternalId)
        indirect case memberAddName(Dropbox.TeamLogEventTypeMemberAddName)
        indirect case memberChangeAdminRole(Dropbox.TeamLogEventTypeMemberChangeAdminRole)
        indirect case memberChangeEmail(Dropbox.TeamLogEventTypeMemberChangeEmail)
        indirect case memberChangeExternalId(Dropbox.TeamLogEventTypeMemberChangeExternalId)
        indirect case memberChangeMembershipType(Dropbox.TeamLogEventTypeMemberChangeMembershipType)
        indirect case memberChangeName(Dropbox.TeamLogEventTypeMemberChangeName)
        indirect case memberChangeResellerRole(Dropbox.TeamLogEventTypeMemberChangeResellerRole)
        indirect case memberChangeStatus(Dropbox.TeamLogEventTypeMemberChangeStatus)
        indirect case memberDeleteManualContacts(Dropbox.TeamLogEventTypeMemberDeleteManualContacts)
        indirect case memberDeleteProfilePhoto(Dropbox.TeamLogEventTypeMemberDeleteProfilePhoto)
        indirect case memberFolderContentsAccessed(Dropbox.TeamLogEventTypeMemberFolderContentsAccessed)
        indirect case memberPermanentlyDeleteAccountContents(Dropbox.TeamLogEventTypeMemberPermanentlyDeleteAccountContents)
        indirect case memberRemoveExternalId(Dropbox.TeamLogEventTypeMemberRemoveExternalId)
        indirect case memberSetProfilePhoto(Dropbox.TeamLogEventTypeMemberSetProfilePhoto)
        indirect case memberSpaceLimitsAddCustomQuota(Dropbox.TeamLogEventTypeMemberSpaceLimitsAddCustomQuota)
        indirect case memberSpaceLimitsChangeCustomQuota(Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeCustomQuota)
        indirect case memberSpaceLimitsChangeStatus(Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeStatus)
        indirect case memberSpaceLimitsRemoveCustomQuota(Dropbox.TeamLogEventTypeMemberSpaceLimitsRemoveCustomQuota)
        indirect case memberSuggest(Dropbox.TeamLogEventTypeMemberSuggest)
        indirect case memberTransferAccountContents(Dropbox.TeamLogEventTypeMemberTransferAccountContents)
        indirect case pendingSecondaryEmailAdded(Dropbox.TeamLogEventTypePendingSecondaryEmailAdded)
        indirect case productAssignedToMember(Dropbox.TeamLogEventTypeProductAssignedToMember)
        indirect case productRemovedFromMember(Dropbox.TeamLogEventTypeProductRemovedFromMember)
        indirect case secondaryEmailDeleted(Dropbox.TeamLogEventTypeSecondaryEmailDeleted)
        indirect case secondaryEmailVerified(Dropbox.TeamLogEventTypeSecondaryEmailVerified)
        indirect case secondaryMailsPolicyChanged(Dropbox.TeamLogEventTypeSecondaryMailsPolicyChanged)
        indirect case binderAddPage(Dropbox.TeamLogEventTypeBinderAddPage)
        indirect case binderAddSection(Dropbox.TeamLogEventTypeBinderAddSection)
        indirect case binderRemovePage(Dropbox.TeamLogEventTypeBinderRemovePage)
        indirect case binderRemoveSection(Dropbox.TeamLogEventTypeBinderRemoveSection)
        indirect case binderRenamePage(Dropbox.TeamLogEventTypeBinderRenamePage)
        indirect case binderRenameSection(Dropbox.TeamLogEventTypeBinderRenameSection)
        indirect case binderReorderPage(Dropbox.TeamLogEventTypeBinderReorderPage)
        indirect case binderReorderSection(Dropbox.TeamLogEventTypeBinderReorderSection)
        indirect case paperContentAddMember(Dropbox.TeamLogEventTypePaperContentAddMember)
        indirect case paperContentAddToFolder(Dropbox.TeamLogEventTypePaperContentAddToFolder)
        indirect case paperContentArchive(Dropbox.TeamLogEventTypePaperContentArchive)
        indirect case paperContentCreate(Dropbox.TeamLogEventTypePaperContentCreate)
        indirect case paperContentPermanentlyDelete(Dropbox.TeamLogEventTypePaperContentPermanentlyDelete)
        indirect case paperContentRemoveFromFolder(Dropbox.TeamLogEventTypePaperContentRemoveFromFolder)
        indirect case paperContentRemoveMember(Dropbox.TeamLogEventTypePaperContentRemoveMember)
        indirect case paperContentRename(Dropbox.TeamLogEventTypePaperContentRename)
        indirect case paperContentRestore(Dropbox.TeamLogEventTypePaperContentRestore)
        indirect case paperDocAddComment(Dropbox.TeamLogEventTypePaperDocAddComment)
        indirect case paperDocChangeMemberRole(Dropbox.TeamLogEventTypePaperDocChangeMemberRole)
        indirect case paperDocChangeSharingPolicy(Dropbox.TeamLogEventTypePaperDocChangeSharingPolicy)
        indirect case paperDocChangeSubscription(Dropbox.TeamLogEventTypePaperDocChangeSubscription)
        indirect case paperDocDeleted(Dropbox.TeamLogEventTypePaperDocDeleted)
        indirect case paperDocDeleteComment(Dropbox.TeamLogEventTypePaperDocDeleteComment)
        indirect case paperDocDownload(Dropbox.TeamLogEventTypePaperDocDownload)
        indirect case paperDocEdit(Dropbox.TeamLogEventTypePaperDocEdit)
        indirect case paperDocEditComment(Dropbox.TeamLogEventTypePaperDocEditComment)
        indirect case paperDocFollowed(Dropbox.TeamLogEventTypePaperDocFollowed)
        indirect case paperDocMention(Dropbox.TeamLogEventTypePaperDocMention)
        indirect case paperDocOwnershipChanged(Dropbox.TeamLogEventTypePaperDocOwnershipChanged)
        indirect case paperDocRequestAccess(Dropbox.TeamLogEventTypePaperDocRequestAccess)
        indirect case paperDocResolveComment(Dropbox.TeamLogEventTypePaperDocResolveComment)
        indirect case paperDocRevert(Dropbox.TeamLogEventTypePaperDocRevert)
        indirect case paperDocSlackShare(Dropbox.TeamLogEventTypePaperDocSlackShare)
        indirect case paperDocTeamInvite(Dropbox.TeamLogEventTypePaperDocTeamInvite)
        indirect case paperDocTrashed(Dropbox.TeamLogEventTypePaperDocTrashed)
        indirect case paperDocUnresolveComment(Dropbox.TeamLogEventTypePaperDocUnresolveComment)
        indirect case paperDocUntrashed(Dropbox.TeamLogEventTypePaperDocUntrashed)
        indirect case paperDocView(Dropbox.TeamLogEventTypePaperDocView)
        indirect case paperExternalViewAllow(Dropbox.TeamLogEventTypePaperExternalViewAllow)
        indirect case paperExternalViewDefaultTeam(Dropbox.TeamLogEventTypePaperExternalViewDefaultTeam)
        indirect case paperExternalViewForbid(Dropbox.TeamLogEventTypePaperExternalViewForbid)
        indirect case paperFolderChangeSubscription(Dropbox.TeamLogEventTypePaperFolderChangeSubscription)
        indirect case paperFolderDeleted(Dropbox.TeamLogEventTypePaperFolderDeleted)
        indirect case paperFolderFollowed(Dropbox.TeamLogEventTypePaperFolderFollowed)
        indirect case paperFolderTeamInvite(Dropbox.TeamLogEventTypePaperFolderTeamInvite)
        indirect case paperPublishedLinkChangePermission(Dropbox.TeamLogEventTypePaperPublishedLinkChangePermission)
        indirect case paperPublishedLinkCreate(Dropbox.TeamLogEventTypePaperPublishedLinkCreate)
        indirect case paperPublishedLinkDisabled(Dropbox.TeamLogEventTypePaperPublishedLinkDisabled)
        indirect case paperPublishedLinkView(Dropbox.TeamLogEventTypePaperPublishedLinkView)
        indirect case passwordChange(Dropbox.TeamLogEventTypePasswordChange)
        indirect case passwordReset(Dropbox.TeamLogEventTypePasswordReset)
        indirect case passwordResetAll(Dropbox.TeamLogEventTypePasswordResetAll)
        indirect case protectActionAddCollaborator(Dropbox.TeamLogEventTypeProtectActionAddCollaborator)
        indirect case protectActionAddLink(Dropbox.TeamLogEventTypeProtectActionAddLink)
        indirect case protectActionDelete(Dropbox.TeamLogEventTypeProtectActionDelete)
        indirect case protectActionExport(Dropbox.TeamLogEventTypeProtectActionExport)
        indirect case protectActionRemoveCollaborator(Dropbox.TeamLogEventTypeProtectActionRemoveCollaborator)
        indirect case protectActionRemoveDomains(Dropbox.TeamLogEventTypeProtectActionRemoveDomains)
        indirect case protectActionRemoveLink(Dropbox.TeamLogEventTypeProtectActionRemoveLink)
        indirect case protectActionStopSharing(Dropbox.TeamLogEventTypeProtectActionStopSharing)
        indirect case protectCustomDataTypeCreated(Dropbox.TeamLogEventTypeProtectCustomDataTypeCreated)
        indirect case protectCustomDataTypeDeleted(Dropbox.TeamLogEventTypeProtectCustomDataTypeDeleted)
        indirect case protectCustomDataTypeDisabled(Dropbox.TeamLogEventTypeProtectCustomDataTypeDisabled)
        indirect case protectCustomDataTypeEnabled(Dropbox.TeamLogEventTypeProtectCustomDataTypeEnabled)
        indirect case protectCustomDataTypeModified(Dropbox.TeamLogEventTypeProtectCustomDataTypeModified)
        indirect case protectInternalDomainsChanged(Dropbox.TeamLogEventTypeProtectInternalDomainsChanged)
        indirect case protectPolicyActivated(Dropbox.TeamLogEventTypeProtectPolicyActivated)
        indirect case protectPolicyDeactivated(Dropbox.TeamLogEventTypeProtectPolicyDeactivated)
        indirect case protectPolicyScheduled(Dropbox.TeamLogEventTypeProtectPolicyScheduled)
        indirect case protectPolicyUpdated(Dropbox.TeamLogEventTypeProtectPolicyUpdated)
        indirect case protectReportView(Dropbox.TeamLogEventTypeProtectReportView)
        indirect case protectTrustedCollaboratorsListCreated(Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListCreated)
        indirect case protectTrustedCollaboratorsListDeleted(Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListDeleted)
        indirect case protectTrustedCollaboratorsListModified(Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListModified)
        indirect case classificationCreateReport(Dropbox.TeamLogEventTypeClassificationCreateReport)
        indirect case classificationCreateReportFail(Dropbox.TeamLogEventTypeClassificationCreateReportFail)
        indirect case emmCreateExceptionsReport(Dropbox.TeamLogEventTypeEmmCreateExceptionsReport)
        indirect case emmCreateUsageReport(Dropbox.TeamLogEventTypeEmmCreateUsageReport)
        indirect case exportMembersReport(Dropbox.TeamLogEventTypeExportMembersReport)
        indirect case exportMembersReportFail(Dropbox.TeamLogEventTypeExportMembersReportFail)
        indirect case externalSharingCreateReport(Dropbox.TeamLogEventTypeExternalSharingCreateReport)
        indirect case externalSharingReportFailed(Dropbox.TeamLogEventTypeExternalSharingReportFailed)
        indirect case memberAccessDetailsCreateReport(Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReport)
        indirect case memberAccessDetailsCreateReportFailed(Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReportFailed)
        indirect case noExpirationLinkGenCreateReport(Dropbox.TeamLogEventTypeNoExpirationLinkGenCreateReport)
        indirect case noExpirationLinkGenReportFailed(Dropbox.TeamLogEventTypeNoExpirationLinkGenReportFailed)
        indirect case noPasswordLinkGenCreateReport(Dropbox.TeamLogEventTypeNoPasswordLinkGenCreateReport)
        indirect case noPasswordLinkGenReportFailed(Dropbox.TeamLogEventTypeNoPasswordLinkGenReportFailed)
        indirect case noPasswordLinkViewCreateReport(Dropbox.TeamLogEventTypeNoPasswordLinkViewCreateReport)
        indirect case noPasswordLinkViewReportFailed(Dropbox.TeamLogEventTypeNoPasswordLinkViewReportFailed)
        indirect case outdatedLinkViewCreateReport(Dropbox.TeamLogEventTypeOutdatedLinkViewCreateReport)
        indirect case outdatedLinkViewReportFailed(Dropbox.TeamLogEventTypeOutdatedLinkViewReportFailed)
        indirect case paperAdminExportStart(Dropbox.TeamLogEventTypePaperAdminExportStart)
        indirect case ransomwareAlertCreateReport(Dropbox.TeamLogEventTypeRansomwareAlertCreateReport)
        indirect case ransomwareAlertCreateReportFailed(Dropbox.TeamLogEventTypeRansomwareAlertCreateReportFailed)
        indirect case sharedFoldersCreateReport(Dropbox.TeamLogEventTypeSharedFoldersCreateReport)
        indirect case sharedFoldersCreateReportFailed(Dropbox.TeamLogEventTypeSharedFoldersCreateReportFailed)
        indirect case smartSyncCreateAdminPrivilegeReport(Dropbox.TeamLogEventTypeSmartSyncCreateAdminPrivilegeReport)
        indirect case teamActivityCreateReport(Dropbox.TeamLogEventTypeTeamActivityCreateReport)
        indirect case teamActivityCreateReportFail(Dropbox.TeamLogEventTypeTeamActivityCreateReportFail)
        indirect case teamFoldersCreateReport(Dropbox.TeamLogEventTypeTeamFoldersCreateReport)
        indirect case teamFoldersCreateReportFailed(Dropbox.TeamLogEventTypeTeamFoldersCreateReportFailed)
        indirect case teamStorageCreateReport(Dropbox.TeamLogEventTypeTeamStorageCreateReport)
        indirect case teamStorageCreateReportFailed(Dropbox.TeamLogEventTypeTeamStorageCreateReportFailed)
        indirect case collectionShare(Dropbox.TeamLogEventTypeCollectionShare)
        indirect case fileTransfersFileAdd(Dropbox.TeamLogEventTypeFileTransfersFileAdd)
        indirect case fileTransfersTransferDelete(Dropbox.TeamLogEventTypeFileTransfersTransferDelete)
        indirect case fileTransfersTransferDownload(Dropbox.TeamLogEventTypeFileTransfersTransferDownload)
        indirect case fileTransfersTransferSend(Dropbox.TeamLogEventTypeFileTransfersTransferSend)
        indirect case fileTransfersTransferView(Dropbox.TeamLogEventTypeFileTransfersTransferView)
        indirect case mediaHubProjectTeamAdd(Dropbox.TeamLogEventTypeMediaHubProjectTeamAdd)
        indirect case mediaHubProjectTeamDelete(Dropbox.TeamLogEventTypeMediaHubProjectTeamDelete)
        indirect case mediaHubProjectTeamRoleChanged(Dropbox.TeamLogEventTypeMediaHubProjectTeamRoleChanged)
        indirect case mediaHubSharedLinkAudienceChanged(Dropbox.TeamLogEventTypeMediaHubSharedLinkAudienceChanged)
        indirect case mediaHubSharedLinkCreated(Dropbox.TeamLogEventTypeMediaHubSharedLinkCreated)
        indirect case mediaHubSharedLinkDownloadSettingChanged(Dropbox.TeamLogEventTypeMediaHubSharedLinkDownloadSettingChanged)
        indirect case mediaHubSharedLinkRevoked(Dropbox.TeamLogEventTypeMediaHubSharedLinkRevoked)
        indirect case noteAclInviteOnly(Dropbox.TeamLogEventTypeNoteAclInviteOnly)
        indirect case noteAclLink(Dropbox.TeamLogEventTypeNoteAclLink)
        indirect case noteAclTeamLink(Dropbox.TeamLogEventTypeNoteAclTeamLink)
        indirect case noteShared(Dropbox.TeamLogEventTypeNoteShared)
        indirect case noteShareReceive(Dropbox.TeamLogEventTypeNoteShareReceive)
        indirect case openNoteShared(Dropbox.TeamLogEventTypeOpenNoteShared)
        indirect case replayFileSharedLinkCreated(Dropbox.TeamLogEventTypeReplayFileSharedLinkCreated)
        indirect case replayFileSharedLinkModified(Dropbox.TeamLogEventTypeReplayFileSharedLinkModified)
        indirect case replayProjectTeamAdd(Dropbox.TeamLogEventTypeReplayProjectTeamAdd)
        indirect case replayProjectTeamDelete(Dropbox.TeamLogEventTypeReplayProjectTeamDelete)
        indirect case sendAndTrackFileAdded(Dropbox.TeamLogEventTypeSendAndTrackFileAdded)
        indirect case sendAndTrackFileRenamed(Dropbox.TeamLogEventTypeSendAndTrackFileRenamed)
        indirect case sendAndTrackFileUpdated(Dropbox.TeamLogEventTypeSendAndTrackFileUpdated)
        indirect case sendAndTrackLinkCreated(Dropbox.TeamLogEventTypeSendAndTrackLinkCreated)
        indirect case sendAndTrackLinkDeleted(Dropbox.TeamLogEventTypeSendAndTrackLinkDeleted)
        indirect case sendAndTrackLinkUpdated(Dropbox.TeamLogEventTypeSendAndTrackLinkUpdated)
        indirect case sendAndTrackLinkViewed(Dropbox.TeamLogEventTypeSendAndTrackLinkViewed)
        indirect case sendAndTrackRemovedFileAndAssociatedLinks(Dropbox.TeamLogEventTypeSendAndTrackRemovedFileAndAssociatedLinks)
        indirect case sfAddGroup(Dropbox.TeamLogEventTypeSfAddGroup)
        indirect case sfAllowNonMembersToViewSharedLinks(Dropbox.TeamLogEventTypeSfAllowNonMembersToViewSharedLinks)
        indirect case sfExternalInviteWarn(Dropbox.TeamLogEventTypeSfExternalInviteWarn)
        indirect case sfFbInvite(Dropbox.TeamLogEventTypeSfFbInvite)
        indirect case sfFbInviteChangeRole(Dropbox.TeamLogEventTypeSfFbInviteChangeRole)
        indirect case sfFbUninvite(Dropbox.TeamLogEventTypeSfFbUninvite)
        indirect case sfInviteGroup(Dropbox.TeamLogEventTypeSfInviteGroup)
        indirect case sfTeamGrantAccess(Dropbox.TeamLogEventTypeSfTeamGrantAccess)
        indirect case sfTeamInvite(Dropbox.TeamLogEventTypeSfTeamInvite)
        indirect case sfTeamInviteChangeRole(Dropbox.TeamLogEventTypeSfTeamInviteChangeRole)
        indirect case sfTeamJoin(Dropbox.TeamLogEventTypeSfTeamJoin)
        indirect case sfTeamJoinFromOobLink(Dropbox.TeamLogEventTypeSfTeamJoinFromOobLink)
        indirect case sfTeamUninvite(Dropbox.TeamLogEventTypeSfTeamUninvite)
        indirect case sharedContentAddInvitees(Dropbox.TeamLogEventTypeSharedContentAddInvitees)
        indirect case sharedContentAddLinkExpiry(Dropbox.TeamLogEventTypeSharedContentAddLinkExpiry)
        indirect case sharedContentAddLinkPassword(Dropbox.TeamLogEventTypeSharedContentAddLinkPassword)
        indirect case sharedContentAddMember(Dropbox.TeamLogEventTypeSharedContentAddMember)
        indirect case sharedContentChangeDownloadsPolicy(Dropbox.TeamLogEventTypeSharedContentChangeDownloadsPolicy)
        indirect case sharedContentChangeInviteeRole(Dropbox.TeamLogEventTypeSharedContentChangeInviteeRole)
        indirect case sharedContentChangeLinkAudience(Dropbox.TeamLogEventTypeSharedContentChangeLinkAudience)
        indirect case sharedContentChangeLinkExpiry(Dropbox.TeamLogEventTypeSharedContentChangeLinkExpiry)
        indirect case sharedContentChangeLinkPassword(Dropbox.TeamLogEventTypeSharedContentChangeLinkPassword)
        indirect case sharedContentChangeMemberRole(Dropbox.TeamLogEventTypeSharedContentChangeMemberRole)
        indirect case sharedContentChangeViewerInfoPolicy(Dropbox.TeamLogEventTypeSharedContentChangeViewerInfoPolicy)
        indirect case sharedContentClaimInvitation(Dropbox.TeamLogEventTypeSharedContentClaimInvitation)
        indirect case sharedContentCopy(Dropbox.TeamLogEventTypeSharedContentCopy)
        indirect case sharedContentDownload(Dropbox.TeamLogEventTypeSharedContentDownload)
        indirect case sharedContentRelinquishMembership(Dropbox.TeamLogEventTypeSharedContentRelinquishMembership)
        indirect case sharedContentRemoveInvitees(Dropbox.TeamLogEventTypeSharedContentRemoveInvitees)
        indirect case sharedContentRemoveLinkExpiry(Dropbox.TeamLogEventTypeSharedContentRemoveLinkExpiry)
        indirect case sharedContentRemoveLinkPassword(Dropbox.TeamLogEventTypeSharedContentRemoveLinkPassword)
        indirect case sharedContentRemoveMember(Dropbox.TeamLogEventTypeSharedContentRemoveMember)
        indirect case sharedContentRequestAccess(Dropbox.TeamLogEventTypeSharedContentRequestAccess)
        indirect case sharedContentRestoreInvitees(Dropbox.TeamLogEventTypeSharedContentRestoreInvitees)
        indirect case sharedContentRestoreMember(Dropbox.TeamLogEventTypeSharedContentRestoreMember)
        indirect case sharedContentUnshare(Dropbox.TeamLogEventTypeSharedContentUnshare)
        indirect case sharedContentView(Dropbox.TeamLogEventTypeSharedContentView)
        indirect case sharedFolderChangeLinkPolicy(Dropbox.TeamLogEventTypeSharedFolderChangeLinkPolicy)
        indirect case sharedFolderChangeMembersInheritancePolicy(Dropbox.TeamLogEventTypeSharedFolderChangeMembersInheritancePolicy)
        indirect case sharedFolderChangeMembersManagementPolicy(Dropbox.TeamLogEventTypeSharedFolderChangeMembersManagementPolicy)
        indirect case sharedFolderChangeMembersPolicy(Dropbox.TeamLogEventTypeSharedFolderChangeMembersPolicy)
        indirect case sharedFolderCreate(Dropbox.TeamLogEventTypeSharedFolderCreate)
        indirect case sharedFolderDeclineInvitation(Dropbox.TeamLogEventTypeSharedFolderDeclineInvitation)
        indirect case sharedFolderMount(Dropbox.TeamLogEventTypeSharedFolderMount)
        indirect case sharedFolderNest(Dropbox.TeamLogEventTypeSharedFolderNest)
        indirect case sharedFolderTransferMembership(Dropbox.TeamLogEventTypeSharedFolderTransferMembership)
        indirect case sharedFolderTransferOwnership(Dropbox.TeamLogEventTypeSharedFolderTransferOwnership)
        indirect case sharedFolderUnmount(Dropbox.TeamLogEventTypeSharedFolderUnmount)
        indirect case sharedLinkAddExpiry(Dropbox.TeamLogEventTypeSharedLinkAddExpiry)
        indirect case sharedLinkChangeExpiry(Dropbox.TeamLogEventTypeSharedLinkChangeExpiry)
        indirect case sharedLinkChangeVisibility(Dropbox.TeamLogEventTypeSharedLinkChangeVisibility)
        indirect case sharedLinkCopy(Dropbox.TeamLogEventTypeSharedLinkCopy)
        indirect case sharedLinkCreate(Dropbox.TeamLogEventTypeSharedLinkCreate)
        indirect case sharedLinkDisable(Dropbox.TeamLogEventTypeSharedLinkDisable)
        indirect case sharedLinkDownload(Dropbox.TeamLogEventTypeSharedLinkDownload)
        indirect case sharedLinkRemoveExpiry(Dropbox.TeamLogEventTypeSharedLinkRemoveExpiry)
        indirect case sharedLinkRemoveVisitor(Dropbox.TeamLogEventTypeSharedLinkRemoveVisitor)
        indirect case sharedLinkSettingsAddExpiration(Dropbox.TeamLogEventTypeSharedLinkSettingsAddExpiration)
        indirect case sharedLinkSettingsAddPassword(Dropbox.TeamLogEventTypeSharedLinkSettingsAddPassword)
        indirect case sharedLinkSettingsAllowDownloadDisabled(Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadDisabled)
        indirect case sharedLinkSettingsAllowDownloadEnabled(Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadEnabled)
        indirect case sharedLinkSettingsChangeAudience(Dropbox.TeamLogEventTypeSharedLinkSettingsChangeAudience)
        indirect case sharedLinkSettingsChangeExpiration(Dropbox.TeamLogEventTypeSharedLinkSettingsChangeExpiration)
        indirect case sharedLinkSettingsChangePassword(Dropbox.TeamLogEventTypeSharedLinkSettingsChangePassword)
        indirect case sharedLinkSettingsRemoveExpiration(Dropbox.TeamLogEventTypeSharedLinkSettingsRemoveExpiration)
        indirect case sharedLinkSettingsRemovePassword(Dropbox.TeamLogEventTypeSharedLinkSettingsRemovePassword)
        indirect case sharedLinkShare(Dropbox.TeamLogEventTypeSharedLinkShare)
        indirect case sharedLinkView(Dropbox.TeamLogEventTypeSharedLinkView)
        indirect case sharedNoteOpened(Dropbox.TeamLogEventTypeSharedNoteOpened)
        indirect case shmodelDisableDownloads(Dropbox.TeamLogEventTypeShmodelDisableDownloads)
        indirect case shmodelEnableDownloads(Dropbox.TeamLogEventTypeShmodelEnableDownloads)
        indirect case shmodelGroupShare(Dropbox.TeamLogEventTypeShmodelGroupShare)
        indirect case showcaseAccessGranted(Dropbox.TeamLogEventTypeShowcaseAccessGranted)
        indirect case showcaseAddMember(Dropbox.TeamLogEventTypeShowcaseAddMember)
        indirect case showcaseArchived(Dropbox.TeamLogEventTypeShowcaseArchived)
        indirect case showcaseCreated(Dropbox.TeamLogEventTypeShowcaseCreated)
        indirect case showcaseDeleteComment(Dropbox.TeamLogEventTypeShowcaseDeleteComment)
        indirect case showcaseEdited(Dropbox.TeamLogEventTypeShowcaseEdited)
        indirect case showcaseEditComment(Dropbox.TeamLogEventTypeShowcaseEditComment)
        indirect case showcaseFileAdded(Dropbox.TeamLogEventTypeShowcaseFileAdded)
        indirect case showcaseFileDownload(Dropbox.TeamLogEventTypeShowcaseFileDownload)
        indirect case showcaseFileRemoved(Dropbox.TeamLogEventTypeShowcaseFileRemoved)
        indirect case showcaseFileView(Dropbox.TeamLogEventTypeShowcaseFileView)
        indirect case showcasePermanentlyDeleted(Dropbox.TeamLogEventTypeShowcasePermanentlyDeleted)
        indirect case showcasePostComment(Dropbox.TeamLogEventTypeShowcasePostComment)
        indirect case showcaseRemoveMember(Dropbox.TeamLogEventTypeShowcaseRemoveMember)
        indirect case showcaseRenamed(Dropbox.TeamLogEventTypeShowcaseRenamed)
        indirect case showcaseRequestAccess(Dropbox.TeamLogEventTypeShowcaseRequestAccess)
        indirect case showcaseResolveComment(Dropbox.TeamLogEventTypeShowcaseResolveComment)
        indirect case showcaseRestored(Dropbox.TeamLogEventTypeShowcaseRestored)
        indirect case showcaseTrashed(Dropbox.TeamLogEventTypeShowcaseTrashed)
        indirect case showcaseTrashedDeprecated(Dropbox.TeamLogEventTypeShowcaseTrashedDeprecated)
        indirect case showcaseUnresolveComment(Dropbox.TeamLogEventTypeShowcaseUnresolveComment)
        indirect case showcaseUntrashed(Dropbox.TeamLogEventTypeShowcaseUntrashed)
        indirect case showcaseUntrashedDeprecated(Dropbox.TeamLogEventTypeShowcaseUntrashedDeprecated)
        indirect case showcaseView(Dropbox.TeamLogEventTypeShowcaseView)
        indirect case signSignatureRequestCanceled(Dropbox.TeamLogEventTypeSignSignatureRequestCanceled)
        indirect case signSignatureRequestCompleted(Dropbox.TeamLogEventTypeSignSignatureRequestCompleted)
        indirect case signSignatureRequestDeclined(Dropbox.TeamLogEventTypeSignSignatureRequestDeclined)
        indirect case signSignatureRequestOpened(Dropbox.TeamLogEventTypeSignSignatureRequestOpened)
        indirect case signSignatureRequestReminderSent(Dropbox.TeamLogEventTypeSignSignatureRequestReminderSent)
        indirect case signSignatureRequestSent(Dropbox.TeamLogEventTypeSignSignatureRequestSent)
        indirect case signTemplateCreated(Dropbox.TeamLogEventTypeSignTemplateCreated)
        indirect case signTemplateShared(Dropbox.TeamLogEventTypeSignTemplateShared)
        indirect case riscSecurityEvent(Dropbox.TeamLogEventTypeRiscSecurityEvent)
        indirect case ssoAddCert(Dropbox.TeamLogEventTypeSsoAddCert)
        indirect case ssoAddLoginUrl(Dropbox.TeamLogEventTypeSsoAddLoginUrl)
        indirect case ssoAddLogoutUrl(Dropbox.TeamLogEventTypeSsoAddLogoutUrl)
        indirect case ssoChangeCert(Dropbox.TeamLogEventTypeSsoChangeCert)
        indirect case ssoChangeLoginUrl(Dropbox.TeamLogEventTypeSsoChangeLoginUrl)
        indirect case ssoChangeLogoutUrl(Dropbox.TeamLogEventTypeSsoChangeLogoutUrl)
        indirect case ssoChangeSamlIdentityMode(Dropbox.TeamLogEventTypeSsoChangeSamlIdentityMode)
        indirect case ssoRemoveCert(Dropbox.TeamLogEventTypeSsoRemoveCert)
        indirect case ssoRemoveLoginUrl(Dropbox.TeamLogEventTypeSsoRemoveLoginUrl)
        indirect case ssoRemoveLogoutUrl(Dropbox.TeamLogEventTypeSsoRemoveLogoutUrl)
        indirect case freezeTeamFolder(Dropbox.TeamLogEventTypeFreezeTeamFolder)
        indirect case retrieveFrozenFile(Dropbox.TeamLogEventTypeRetrieveFrozenFile)
        indirect case teamFolderChangeStatus(Dropbox.TeamLogEventTypeTeamFolderChangeStatus)
        indirect case teamFolderCreate(Dropbox.TeamLogEventTypeTeamFolderCreate)
        indirect case teamFolderDowngrade(Dropbox.TeamLogEventTypeTeamFolderDowngrade)
        indirect case teamFolderPermanentlyDelete(Dropbox.TeamLogEventTypeTeamFolderPermanentlyDelete)
        indirect case teamFolderRename(Dropbox.TeamLogEventTypeTeamFolderRename)
        indirect case teamFolderSpaceLimitsChangeCapsType(Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeCapsType)
        indirect case teamFolderSpaceLimitsChangeLimit(Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeLimit)
        indirect case teamFolderSpaceLimitsChangeNotificationTarget(Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeNotificationTarget)
        indirect case teamSelectiveSyncSettingsChanged(Dropbox.TeamLogEventTypeTeamSelectiveSyncSettingsChanged)
        indirect case thawTeamFolder(Dropbox.TeamLogEventTypeThawTeamFolder)
        indirect case accountCaptureChangePolicy(Dropbox.TeamLogEventTypeAccountCaptureChangePolicy)
        indirect case adminEmailRemindersChanged(Dropbox.TeamLogEventTypeAdminEmailRemindersChanged)
        indirect case aiThirdPartySharingDropboxBasePolicyChanged(Dropbox.TeamLogEventTypeAiThirdPartySharingDropboxBasePolicyChanged)
        indirect case allowDownloadDisabled(Dropbox.TeamLogEventTypeAllowDownloadDisabled)
        indirect case allowDownloadEnabled(Dropbox.TeamLogEventTypeAllowDownloadEnabled)
        indirect case appleLoginChangePolicy(Dropbox.TeamLogEventTypeAppleLoginChangePolicy)
        indirect case appPermissionsChanged(Dropbox.TeamLogEventTypeAppPermissionsChanged)
        indirect case cameraUploadsPolicyChanged(Dropbox.TeamLogEventTypeCameraUploadsPolicyChanged)
        indirect case captureTeamSpacePolicyChanged(Dropbox.TeamLogEventTypeCaptureTeamSpacePolicyChanged)
        indirect case captureTranscriptPolicyChanged(Dropbox.TeamLogEventTypeCaptureTranscriptPolicyChanged)
        indirect case classificationChangePolicy(Dropbox.TeamLogEventTypeClassificationChangePolicy)
        indirect case computerBackupPolicyChanged(Dropbox.TeamLogEventTypeComputerBackupPolicyChanged)
        indirect case contentAdministrationPolicyChanged(Dropbox.TeamLogEventTypeContentAdministrationPolicyChanged)
        indirect case contentDeletionProtectionChangePolicy(Dropbox.TeamLogEventTypeContentDeletionProtectionChangePolicy)
        indirect case dashExternalSharingPolicyChanged(Dropbox.TeamLogEventTypeDashExternalSharingPolicyChanged)
        indirect case dataPlacementRestrictionChangePolicy(Dropbox.TeamLogEventTypeDataPlacementRestrictionChangePolicy)
        indirect case dataPlacementRestrictionSatisfyPolicy(Dropbox.TeamLogEventTypeDataPlacementRestrictionSatisfyPolicy)
        indirect case defaultTeamFolderSyncPolicyChanged(Dropbox.TeamLogEventTypeDefaultTeamFolderSyncPolicyChanged)
        indirect case deviceApprovalsAddException(Dropbox.TeamLogEventTypeDeviceApprovalsAddException)
        indirect case deviceApprovalsChangeDesktopPolicy(Dropbox.TeamLogEventTypeDeviceApprovalsChangeDesktopPolicy)
        indirect case deviceApprovalsChangeMobilePolicy(Dropbox.TeamLogEventTypeDeviceApprovalsChangeMobilePolicy)
        indirect case deviceApprovalsChangeOverageAction(Dropbox.TeamLogEventTypeDeviceApprovalsChangeOverageAction)
        indirect case deviceApprovalsChangeUnlinkAction(Dropbox.TeamLogEventTypeDeviceApprovalsChangeUnlinkAction)
        indirect case deviceApprovalsRemoveException(Dropbox.TeamLogEventTypeDeviceApprovalsRemoveException)
        indirect case directoryRestrictionsAddMembers(Dropbox.TeamLogEventTypeDirectoryRestrictionsAddMembers)
        indirect case directoryRestrictionsRemoveMembers(Dropbox.TeamLogEventTypeDirectoryRestrictionsRemoveMembers)
        indirect case dropboxPasswordsPolicyChanged(Dropbox.TeamLogEventTypeDropboxPasswordsPolicyChanged)
        indirect case emailIngestPolicyChanged(Dropbox.TeamLogEventTypeEmailIngestPolicyChanged)
        indirect case emmAddException(Dropbox.TeamLogEventTypeEmmAddException)
        indirect case emmChangePolicy(Dropbox.TeamLogEventTypeEmmChangePolicy)
        indirect case emmRemoveException(Dropbox.TeamLogEventTypeEmmRemoveException)
        indirect case enterpriseManagedAuthPolicyChanged(Dropbox.TeamLogEventTypeEnterpriseManagedAuthPolicyChanged)
        indirect case extendedVersionHistoryChangePolicy(Dropbox.TeamLogEventTypeExtendedVersionHistoryChangePolicy)
        indirect case externalDriveBackupPolicyChanged(Dropbox.TeamLogEventTypeExternalDriveBackupPolicyChanged)
        indirect case fileCommentsChangePolicy(Dropbox.TeamLogEventTypeFileCommentsChangePolicy)
        indirect case fileLockingPolicyChanged(Dropbox.TeamLogEventTypeFileLockingPolicyChanged)
        indirect case fileProviderMigrationPolicyChanged(Dropbox.TeamLogEventTypeFileProviderMigrationPolicyChanged)
        indirect case fileRequestsChangePolicy(Dropbox.TeamLogEventTypeFileRequestsChangePolicy)
        indirect case fileRequestsEmailsEnabled(Dropbox.TeamLogEventTypeFileRequestsEmailsEnabled)
        indirect case fileRequestsEmailsRestrictedToTeamOnly(Dropbox.TeamLogEventTypeFileRequestsEmailsRestrictedToTeamOnly)
        indirect case fileTransfersPolicyChanged(Dropbox.TeamLogEventTypeFileTransfersPolicyChanged)
        indirect case flexibleFileNamesPolicyChanged(Dropbox.TeamLogEventTypeFlexibleFileNamesPolicyChanged)
        indirect case folderLinkRestrictionPolicyChanged(Dropbox.TeamLogEventTypeFolderLinkRestrictionPolicyChanged)
        indirect case googleSsoChangePolicy(Dropbox.TeamLogEventTypeGoogleSsoChangePolicy)
        indirect case groupUserManagementChangePolicy(Dropbox.TeamLogEventTypeGroupUserManagementChangePolicy)
        indirect case integrationPolicyChanged(Dropbox.TeamLogEventTypeIntegrationPolicyChanged)
        indirect case inviteAcceptanceEmailPolicyChanged(Dropbox.TeamLogEventTypeInviteAcceptanceEmailPolicyChanged)
        indirect case mediaHubAddingPeoplePolicyChanged(Dropbox.TeamLogEventTypeMediaHubAddingPeoplePolicyChanged)
        indirect case mediaHubDownloadPolicyChanged(Dropbox.TeamLogEventTypeMediaHubDownloadPolicyChanged)
        indirect case mediaHubLinkSharingPolicyChanged(Dropbox.TeamLogEventTypeMediaHubLinkSharingPolicyChanged)
        indirect case memberRequestsChangePolicy(Dropbox.TeamLogEventTypeMemberRequestsChangePolicy)
        indirect case memberSendInvitePolicyChanged(Dropbox.TeamLogEventTypeMemberSendInvitePolicyChanged)
        indirect case memberSpaceLimitsAddException(Dropbox.TeamLogEventTypeMemberSpaceLimitsAddException)
        indirect case memberSpaceLimitsChangeCapsTypePolicy(Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeCapsTypePolicy)
        indirect case memberSpaceLimitsChangePolicy(Dropbox.TeamLogEventTypeMemberSpaceLimitsChangePolicy)
        indirect case memberSpaceLimitsRemoveException(Dropbox.TeamLogEventTypeMemberSpaceLimitsRemoveException)
        indirect case memberSuggestionsChangePolicy(Dropbox.TeamLogEventTypeMemberSuggestionsChangePolicy)
        indirect case microsoftLoginChangePolicy(Dropbox.TeamLogEventTypeMicrosoftLoginChangePolicy)
        indirect case microsoftOfficeAddinChangePolicy(Dropbox.TeamLogEventTypeMicrosoftOfficeAddinChangePolicy)
        indirect case multiTeamIdentityPolicyChanged(Dropbox.TeamLogEventTypeMultiTeamIdentityPolicyChanged)
        indirect case networkControlChangePolicy(Dropbox.TeamLogEventTypeNetworkControlChangePolicy)
        indirect case paperChangeDeploymentPolicy(Dropbox.TeamLogEventTypePaperChangeDeploymentPolicy)
        indirect case paperChangeMemberLinkPolicy(Dropbox.TeamLogEventTypePaperChangeMemberLinkPolicy)
        indirect case paperChangeMemberPolicy(Dropbox.TeamLogEventTypePaperChangeMemberPolicy)
        indirect case paperChangePolicy(Dropbox.TeamLogEventTypePaperChangePolicy)
        indirect case paperDefaultFolderPolicyChanged(Dropbox.TeamLogEventTypePaperDefaultFolderPolicyChanged)
        indirect case paperDesktopPolicyChanged(Dropbox.TeamLogEventTypePaperDesktopPolicyChanged)
        indirect case paperEnabledUsersGroupAddition(Dropbox.TeamLogEventTypePaperEnabledUsersGroupAddition)
        indirect case paperEnabledUsersGroupRemoval(Dropbox.TeamLogEventTypePaperEnabledUsersGroupRemoval)
        indirect case paperOfflineModePolicyChanged(Dropbox.TeamLogEventTypePaperOfflineModePolicyChanged)
        indirect case passkeyLoginPolicyChanged(Dropbox.TeamLogEventTypePasskeyLoginPolicyChanged)
        indirect case passwordStrengthRequirementsChangePolicy(Dropbox.TeamLogEventTypePasswordStrengthRequirementsChangePolicy)
        indirect case permanentDeleteChangePolicy(Dropbox.TeamLogEventTypePermanentDeleteChangePolicy)
        indirect case previewsAiPolicyChanged(Dropbox.TeamLogEventTypePreviewsAiPolicyChanged)
        indirect case replayAddingPeoplePolicyChanged(Dropbox.TeamLogEventTypeReplayAddingPeoplePolicyChanged)
        indirect case replaySharingPolicyChanged(Dropbox.TeamLogEventTypeReplaySharingPolicyChanged)
        indirect case resellerSupportChangePolicy(Dropbox.TeamLogEventTypeResellerSupportChangePolicy)
        indirect case rewindPolicyChanged(Dropbox.TeamLogEventTypeRewindPolicyChanged)
        indirect case sendAndTrackPolicyChanged(Dropbox.TeamLogEventTypeSendAndTrackPolicyChanged)
        indirect case sendExternalSharingPolicyChanged(Dropbox.TeamLogEventTypeSendExternalSharingPolicyChanged)
        indirect case sendForSignaturePolicyChanged(Dropbox.TeamLogEventTypeSendForSignaturePolicyChanged)
        indirect case sharedLinkDefaultPermissionsPolicyChanged(Dropbox.TeamLogEventTypeSharedLinkDefaultPermissionsPolicyChanged)
        indirect case sharingChangeFolderJoinPolicy(Dropbox.TeamLogEventTypeSharingChangeFolderJoinPolicy)
        indirect case sharingChangeLinkAllowChangeExpirationPolicy(Dropbox.TeamLogEventTypeSharingChangeLinkAllowChangeExpirationPolicy)
        indirect case sharingChangeLinkDefaultExpirationPolicy(Dropbox.TeamLogEventTypeSharingChangeLinkDefaultExpirationPolicy)
        indirect case sharingChangeLinkEnforcePasswordPolicy(Dropbox.TeamLogEventTypeSharingChangeLinkEnforcePasswordPolicy)
        indirect case sharingChangeLinkPolicy(Dropbox.TeamLogEventTypeSharingChangeLinkPolicy)
        indirect case sharingChangeMemberPolicy(Dropbox.TeamLogEventTypeSharingChangeMemberPolicy)
        indirect case showcaseChangeDownloadPolicy(Dropbox.TeamLogEventTypeShowcaseChangeDownloadPolicy)
        indirect case showcaseChangeEnabledPolicy(Dropbox.TeamLogEventTypeShowcaseChangeEnabledPolicy)
        indirect case showcaseChangeExternalSharingPolicy(Dropbox.TeamLogEventTypeShowcaseChangeExternalSharingPolicy)
        indirect case signExternalSharingPolicyChanged(Dropbox.TeamLogEventTypeSignExternalSharingPolicyChanged)
        indirect case signTemplateCreationPermissionChanged(Dropbox.TeamLogEventTypeSignTemplateCreationPermissionChanged)
        indirect case smarterSmartSyncPolicyChanged(Dropbox.TeamLogEventTypeSmarterSmartSyncPolicyChanged)
        indirect case smartSyncChangePolicy(Dropbox.TeamLogEventTypeSmartSyncChangePolicy)
        indirect case smartSyncNotOptOut(Dropbox.TeamLogEventTypeSmartSyncNotOptOut)
        indirect case smartSyncOptOut(Dropbox.TeamLogEventTypeSmartSyncOptOut)
        indirect case ssoChangePolicy(Dropbox.TeamLogEventTypeSsoChangePolicy)
        indirect case stackCrossTeamAccessPolicyChanged(Dropbox.TeamLogEventTypeStackCrossTeamAccessPolicyChanged)
        indirect case teamBrandingPolicyChanged(Dropbox.TeamLogEventTypeTeamBrandingPolicyChanged)
        indirect case teamExtensionsPolicyChanged(Dropbox.TeamLogEventTypeTeamExtensionsPolicyChanged)
        indirect case teamExternalSharingControlsActivationStateChanged(Dropbox.TeamLogEventTypeTeamExternalSharingControlsActivationStateChanged)
        indirect case teamExternalSharingControlsRecipientListsChanged(Dropbox.TeamLogEventTypeTeamExternalSharingControlsRecipientListsChanged)
        indirect case teamMemberStorageRequestPolicyChanged(Dropbox.TeamLogEventTypeTeamMemberStorageRequestPolicyChanged)
        indirect case teamSelectiveSyncPolicyChanged(Dropbox.TeamLogEventTypeTeamSelectiveSyncPolicyChanged)
        indirect case teamSharingWhitelistSubjectsChanged(Dropbox.TeamLogEventTypeTeamSharingWhitelistSubjectsChanged)
        indirect case tfaAddException(Dropbox.TeamLogEventTypeTfaAddException)
        indirect case tfaChangePolicy(Dropbox.TeamLogEventTypeTfaChangePolicy)
        indirect case tfaRemoveException(Dropbox.TeamLogEventTypeTfaRemoveException)
        indirect case topLevelContentPolicyChanged(Dropbox.TeamLogEventTypeTopLevelContentPolicyChanged)
        indirect case twoAccountChangePolicy(Dropbox.TeamLogEventTypeTwoAccountChangePolicy)
        indirect case viewerInfoPolicyChanged(Dropbox.TeamLogEventTypeViewerInfoPolicyChanged)
        indirect case watermarkingPolicyChanged(Dropbox.TeamLogEventTypeWatermarkingPolicyChanged)
        indirect case webSessionsChangeActiveSessionLimit(Dropbox.TeamLogEventTypeWebSessionsChangeActiveSessionLimit)
        indirect case webSessionsChangeFixedLengthPolicy(Dropbox.TeamLogEventTypeWebSessionsChangeFixedLengthPolicy)
        indirect case webSessionsChangeIdleLengthPolicy(Dropbox.TeamLogEventTypeWebSessionsChangeIdleLengthPolicy)
        indirect case dataResidencyMigrationRequestSuccessful(Dropbox.TeamLogEventTypeDataResidencyMigrationRequestSuccessful)
        indirect case dataResidencyMigrationRequestUnsuccessful(Dropbox.TeamLogEventTypeDataResidencyMigrationRequestUnsuccessful)
        indirect case teamMergeFrom(Dropbox.TeamLogEventTypeTeamMergeFrom)
        indirect case teamMergeTo(Dropbox.TeamLogEventTypeTeamMergeTo)
        indirect case teamProfileAddBackground(Dropbox.TeamLogEventTypeTeamProfileAddBackground)
        indirect case teamProfileAddLogo(Dropbox.TeamLogEventTypeTeamProfileAddLogo)
        indirect case teamProfileChangeBackground(Dropbox.TeamLogEventTypeTeamProfileChangeBackground)
        indirect case teamProfileChangeDefaultLanguage(Dropbox.TeamLogEventTypeTeamProfileChangeDefaultLanguage)
        indirect case teamProfileChangeLogo(Dropbox.TeamLogEventTypeTeamProfileChangeLogo)
        indirect case teamProfileChangeName(Dropbox.TeamLogEventTypeTeamProfileChangeName)
        indirect case teamProfileRemoveBackground(Dropbox.TeamLogEventTypeTeamProfileRemoveBackground)
        indirect case teamProfileRemoveLogo(Dropbox.TeamLogEventTypeTeamProfileRemoveLogo)
        indirect case passkeyAdd(Dropbox.TeamLogEventTypePasskeyAdd)
        indirect case passkeyRemove(Dropbox.TeamLogEventTypePasskeyRemove)
        indirect case tfaAddBackupPhone(Dropbox.TeamLogEventTypeTfaAddBackupPhone)
        indirect case tfaAddSecurityKey(Dropbox.TeamLogEventTypeTfaAddSecurityKey)
        indirect case tfaChangeBackupPhone(Dropbox.TeamLogEventTypeTfaChangeBackupPhone)
        indirect case tfaChangeStatus(Dropbox.TeamLogEventTypeTfaChangeStatus)
        indirect case tfaRemoveBackupPhone(Dropbox.TeamLogEventTypeTfaRemoveBackupPhone)
        indirect case tfaRemoveSecurityKey(Dropbox.TeamLogEventTypeTfaRemoveSecurityKey)
        indirect case tfaReset(Dropbox.TeamLogEventTypeTfaReset)
        indirect case changedEnterpriseAdminRole(Dropbox.TeamLogEventTypeChangedEnterpriseAdminRole)
        indirect case changedEnterpriseConnectedTeamStatus(Dropbox.TeamLogEventTypeChangedEnterpriseConnectedTeamStatus)
        indirect case endedEnterpriseAdminSession(Dropbox.TeamLogEventTypeEndedEnterpriseAdminSession)
        indirect case endedEnterpriseAdminSessionDeprecated(Dropbox.TeamLogEventTypeEndedEnterpriseAdminSessionDeprecated)
        indirect case enterpriseSettingsLocking(Dropbox.TeamLogEventTypeEnterpriseSettingsLocking)
        indirect case guestAdminChangeStatus(Dropbox.TeamLogEventTypeGuestAdminChangeStatus)
        indirect case startedEnterpriseAdminSession(Dropbox.TeamLogEventTypeStartedEnterpriseAdminSession)
        indirect case teamMergeRequestAccepted(Dropbox.TeamLogEventTypeTeamMergeRequestAccepted)
        indirect case teamMergeRequestAcceptedShownToPrimaryTeam(Dropbox.TeamLogEventTypeTeamMergeRequestAcceptedShownToPrimaryTeam)
        indirect case teamMergeRequestAcceptedShownToSecondaryTeam(Dropbox.TeamLogEventTypeTeamMergeRequestAcceptedShownToSecondaryTeam)
        indirect case teamMergeRequestAutoCanceled(Dropbox.TeamLogEventTypeTeamMergeRequestAutoCanceled)
        indirect case teamMergeRequestCanceled(Dropbox.TeamLogEventTypeTeamMergeRequestCanceled)
        indirect case teamMergeRequestCanceledShownToPrimaryTeam(Dropbox.TeamLogEventTypeTeamMergeRequestCanceledShownToPrimaryTeam)
        indirect case teamMergeRequestCanceledShownToSecondaryTeam(Dropbox.TeamLogEventTypeTeamMergeRequestCanceledShownToSecondaryTeam)
        indirect case teamMergeRequestExpired(Dropbox.TeamLogEventTypeTeamMergeRequestExpired)
        indirect case teamMergeRequestExpiredShownToPrimaryTeam(Dropbox.TeamLogEventTypeTeamMergeRequestExpiredShownToPrimaryTeam)
        indirect case teamMergeRequestExpiredShownToSecondaryTeam(Dropbox.TeamLogEventTypeTeamMergeRequestExpiredShownToSecondaryTeam)
        indirect case teamMergeRequestRejectedShownToPrimaryTeam(Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToPrimaryTeam)
        indirect case teamMergeRequestRejectedShownToSecondaryTeam(Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToSecondaryTeam)
        indirect case teamMergeRequestReminder(Dropbox.TeamLogEventTypeTeamMergeRequestReminder)
        indirect case teamMergeRequestReminderShownToPrimaryTeam(Dropbox.TeamLogEventTypeTeamMergeRequestReminderShownToPrimaryTeam)
        indirect case teamMergeRequestReminderShownToSecondaryTeam(Dropbox.TeamLogEventTypeTeamMergeRequestReminderShownToSecondaryTeam)
        indirect case teamMergeRequestRevoked(Dropbox.TeamLogEventTypeTeamMergeRequestRevoked)
        indirect case teamMergeRequestSentShownToPrimaryTeam(Dropbox.TeamLogEventTypeTeamMergeRequestSentShownToPrimaryTeam)
        indirect case teamMergeRequestSentShownToSecondaryTeam(Dropbox.TeamLogEventTypeTeamMergeRequestSentShownToSecondaryTeam)
        case other(JSON)
    }
}

extension Dropbox.TeamLogEventType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("admin_alerting_alert_state_changed") {
                    return .adminAlertingAlertStateChanged(try Dropbox.TeamLogEventTypeAdminAlertingAlertStateChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("admin_alerting_changed_alert_config") {
                    return .adminAlertingChangedAlertConfig(try Dropbox.TeamLogEventTypeAdminAlertingChangedAlertConfig.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("admin_alerting_triggered_alert") {
                    return .adminAlertingTriggeredAlert(try Dropbox.TeamLogEventTypeAdminAlertingTriggeredAlert.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ransomware_restore_process_completed") {
                    return .ransomwareRestoreProcessCompleted(try Dropbox.TeamLogEventTypeRansomwareRestoreProcessCompleted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ransomware_restore_process_started") {
                    return .ransomwareRestoreProcessStarted(try Dropbox.TeamLogEventTypeRansomwareRestoreProcessStarted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("app_blocked_by_permissions") {
                    return .appBlockedByPermissions(try Dropbox.TeamLogEventTypeAppBlockedByPermissions.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("app_link_team") { return .appLinkTeam(try Dropbox.TeamLogEventTypeAppLinkTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("app_link_user") { return .appLinkUser(try Dropbox.TeamLogEventTypeAppLinkUser.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("app_unlink_team") { return .appUnlinkTeam(try Dropbox.TeamLogEventTypeAppUnlinkTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("app_unlink_user") { return .appUnlinkUser(try Dropbox.TeamLogEventTypeAppUnlinkUser.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("integration_connected") { return .integrationConnected(try Dropbox.TeamLogEventTypeIntegrationConnected.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("integration_disconnected") {
                    return .integrationDisconnected(try Dropbox.TeamLogEventTypeIntegrationDisconnected.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_add_comment") { return .fileAddComment(try Dropbox.TeamLogEventTypeFileAddComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_change_comment_subscription") {
                    return .fileChangeCommentSubscription(try Dropbox.TeamLogEventTypeFileChangeCommentSubscription.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_delete_comment") { return .fileDeleteComment(try Dropbox.TeamLogEventTypeFileDeleteComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_edit_comment") { return .fileEditComment(try Dropbox.TeamLogEventTypeFileEditComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_like_comment") { return .fileLikeComment(try Dropbox.TeamLogEventTypeFileLikeComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_resolve_comment") { return .fileResolveComment(try Dropbox.TeamLogEventTypeFileResolveComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_unlike_comment") { return .fileUnlikeComment(try Dropbox.TeamLogEventTypeFileUnlikeComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_unresolve_comment") { return .fileUnresolveComment(try Dropbox.TeamLogEventTypeFileUnresolveComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_added_comment_to_stack") {
                    return .dashAddedCommentToStack(try Dropbox.TeamLogEventTypeDashAddedCommentToStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_added_connector") { return .dashAddedConnector(try Dropbox.TeamLogEventTypeDashAddedConnector.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_added_link_to_stack") { return .dashAddedLinkToStack(try Dropbox.TeamLogEventTypeDashAddedLinkToStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_added_team_email_domain_allowlist") {
                    return .dashAddedTeamEmailDomainAllowlist(try Dropbox.TeamLogEventTypeDashAddedTeamEmailDomainAllowlist.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_admin_added_org_wide_connector") {
                    return .dashAdminAddedOrgWideConnector(try Dropbox.TeamLogEventTypeDashAdminAddedOrgWideConnector.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_admin_disabled_connector") {
                    return .dashAdminDisabledConnector(try Dropbox.TeamLogEventTypeDashAdminDisabledConnector.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_admin_enabled_connector") {
                    return .dashAdminEnabledConnector(try Dropbox.TeamLogEventTypeDashAdminEnabledConnector.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_admin_removed_org_wide_connector") {
                    return .dashAdminRemovedOrgWideConnector(try Dropbox.TeamLogEventTypeDashAdminRemovedOrgWideConnector.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_archived_stack") { return .dashArchivedStack(try Dropbox.TeamLogEventTypeDashArchivedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_changed_audience_of_shared_link_to_stack") {
                    return .dashChangedAudienceOfSharedLinkToStack(try Dropbox.TeamLogEventTypeDashChangedAudienceOfSharedLinkToStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_cloned_stack") { return .dashClonedStack(try Dropbox.TeamLogEventTypeDashClonedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_connector_tools_call") { return .dashConnectorToolsCall(try Dropbox.TeamLogEventTypeDashConnectorToolsCall.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_created_stack") { return .dashCreatedStack(try Dropbox.TeamLogEventTypeDashCreatedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_deleted_comment_from_stack") {
                    return .dashDeletedCommentFromStack(try Dropbox.TeamLogEventTypeDashDeletedCommentFromStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_deleted_stack") { return .dashDeletedStack(try Dropbox.TeamLogEventTypeDashDeletedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_edited_comment_in_stack") {
                    return .dashEditedCommentInStack(try Dropbox.TeamLogEventTypeDashEditedCommentInStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_external_user_opened_stack") {
                    return .dashExternalUserOpenedStack(try Dropbox.TeamLogEventTypeDashExternalUserOpenedStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_first_launched_desktop") {
                    return .dashFirstLaunchedDesktop(try Dropbox.TeamLogEventTypeDashFirstLaunchedDesktop.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_first_launched_extension") {
                    return .dashFirstLaunchedExtension(try Dropbox.TeamLogEventTypeDashFirstLaunchedExtension.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_first_launched_web_start_page") {
                    return .dashFirstLaunchedWebStartPage(try Dropbox.TeamLogEventTypeDashFirstLaunchedWebStartPage.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_opened_shared_link_to_stack") {
                    return .dashOpenedSharedLinkToStack(try Dropbox.TeamLogEventTypeDashOpenedSharedLinkToStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_opened_stack") { return .dashOpenedStack(try Dropbox.TeamLogEventTypeDashOpenedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_preview_opt_out_status_changed") {
                    return .dashPreviewOptOutStatusChanged(try Dropbox.TeamLogEventTypeDashPreviewOptOutStatusChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_removed_connector") { return .dashRemovedConnector(try Dropbox.TeamLogEventTypeDashRemovedConnector.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_removed_link_from_stack") {
                    return .dashRemovedLinkFromStack(try Dropbox.TeamLogEventTypeDashRemovedLinkFromStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_removed_shared_link_to_stack") {
                    return .dashRemovedSharedLinkToStack(try Dropbox.TeamLogEventTypeDashRemovedSharedLinkToStack.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_removed_team_email_domain_allowlist") {
                    return .dashRemovedTeamEmailDomainAllowlist(try Dropbox.TeamLogEventTypeDashRemovedTeamEmailDomainAllowlist.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_renamed_stack") { return .dashRenamedStack(try Dropbox.TeamLogEventTypeDashRenamedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_shared_link_to_stack") { return .dashSharedLinkToStack(try Dropbox.TeamLogEventTypeDashSharedLinkToStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_unarchived_stack") { return .dashUnarchivedStack(try Dropbox.TeamLogEventTypeDashUnarchivedStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_viewed_company_stack") { return .dashViewedCompanyStack(try Dropbox.TeamLogEventTypeDashViewedCompanyStack.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash_viewed_external_ai_activity_report") {
                    return .dashViewedExternalAiActivityReport(try Dropbox.TeamLogEventTypeDashViewedExternalAiActivityReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_add_folders") {
                    return .governancePolicyAddFolders(try Dropbox.TeamLogEventTypeGovernancePolicyAddFolders.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_add_folder_failed") {
                    return .governancePolicyAddFolderFailed(try Dropbox.TeamLogEventTypeGovernancePolicyAddFolderFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_content_disposed") {
                    return .governancePolicyContentDisposed(try Dropbox.TeamLogEventTypeGovernancePolicyContentDisposed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_create") { return .governancePolicyCreate(try Dropbox.TeamLogEventTypeGovernancePolicyCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("governance_policy_delete") { return .governancePolicyDelete(try Dropbox.TeamLogEventTypeGovernancePolicyDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("governance_policy_edit_details") {
                    return .governancePolicyEditDetails(try Dropbox.TeamLogEventTypeGovernancePolicyEditDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_edit_duration") {
                    return .governancePolicyEditDuration(try Dropbox.TeamLogEventTypeGovernancePolicyEditDuration.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_export_created") {
                    return .governancePolicyExportCreated(try Dropbox.TeamLogEventTypeGovernancePolicyExportCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_export_removed") {
                    return .governancePolicyExportRemoved(try Dropbox.TeamLogEventTypeGovernancePolicyExportRemoved.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_remove_folders") {
                    return .governancePolicyRemoveFolders(try Dropbox.TeamLogEventTypeGovernancePolicyRemoveFolders.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_report_created") {
                    return .governancePolicyReportCreated(try Dropbox.TeamLogEventTypeGovernancePolicyReportCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_zip_part_downloaded") {
                    return .governancePolicyZipPartDownloaded(try Dropbox.TeamLogEventTypeGovernancePolicyZipPartDownloaded.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_activate_a_hold") {
                    return .legalHoldsActivateAHold(try Dropbox.TeamLogEventTypeLegalHoldsActivateAHold.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_add_members") { return .legalHoldsAddMembers(try Dropbox.TeamLogEventTypeLegalHoldsAddMembers.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("legal_holds_change_hold_details") {
                    return .legalHoldsChangeHoldDetails(try Dropbox.TeamLogEventTypeLegalHoldsChangeHoldDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_change_hold_name") {
                    return .legalHoldsChangeHoldName(try Dropbox.TeamLogEventTypeLegalHoldsChangeHoldName.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_export_a_hold") { return .legalHoldsExportAHold(try Dropbox.TeamLogEventTypeLegalHoldsExportAHold.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("legal_holds_export_cancelled") {
                    return .legalHoldsExportCancelled(try Dropbox.TeamLogEventTypeLegalHoldsExportCancelled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_export_downloaded") {
                    return .legalHoldsExportDownloaded(try Dropbox.TeamLogEventTypeLegalHoldsExportDownloaded.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_export_removed") {
                    return .legalHoldsExportRemoved(try Dropbox.TeamLogEventTypeLegalHoldsExportRemoved.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_release_a_hold") {
                    return .legalHoldsReleaseAHold(try Dropbox.TeamLogEventTypeLegalHoldsReleaseAHold.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_remove_members") {
                    return .legalHoldsRemoveMembers(try Dropbox.TeamLogEventTypeLegalHoldsRemoveMembers.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_report_a_hold") { return .legalHoldsReportAHold(try Dropbox.TeamLogEventTypeLegalHoldsReportAHold.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("device_change_ip_desktop") { return .deviceChangeIpDesktop(try Dropbox.TeamLogEventTypeDeviceChangeIpDesktop.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("device_change_ip_mobile") { return .deviceChangeIpMobile(try Dropbox.TeamLogEventTypeDeviceChangeIpMobile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("device_change_ip_web") { return .deviceChangeIpWeb(try Dropbox.TeamLogEventTypeDeviceChangeIpWeb.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("device_delete_on_unlink_fail") {
                    return .deviceDeleteOnUnlinkFail(try Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkFail.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_delete_on_unlink_success") {
                    return .deviceDeleteOnUnlinkSuccess(try Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkSuccess.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_link_fail") { return .deviceLinkFail(try Dropbox.TeamLogEventTypeDeviceLinkFail.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("device_link_success") { return .deviceLinkSuccess(try Dropbox.TeamLogEventTypeDeviceLinkSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("device_management_disabled") {
                    return .deviceManagementDisabled(try Dropbox.TeamLogEventTypeDeviceManagementDisabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_management_enabled") {
                    return .deviceManagementEnabled(try Dropbox.TeamLogEventTypeDeviceManagementEnabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_sync_backup_status_changed") {
                    return .deviceSyncBackupStatusChanged(try Dropbox.TeamLogEventTypeDeviceSyncBackupStatusChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_unlink") { return .deviceUnlink(try Dropbox.TeamLogEventTypeDeviceUnlink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dropbox_passwords_exported") {
                    return .dropboxPasswordsExported(try Dropbox.TeamLogEventTypeDropboxPasswordsExported.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dropbox_passwords_new_device_enrolled") {
                    return .dropboxPasswordsNewDeviceEnrolled(try Dropbox.TeamLogEventTypeDropboxPasswordsNewDeviceEnrolled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_refresh_auth_token") { return .emmRefreshAuthToken(try Dropbox.TeamLogEventTypeEmmRefreshAuthToken.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("external_drive_backup_eligibility_status_checked") {
                    return .externalDriveBackupEligibilityStatusChecked(try Dropbox.TeamLogEventTypeExternalDriveBackupEligibilityStatusChecked.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_drive_backup_status_changed") {
                    return .externalDriveBackupStatusChanged(try Dropbox.TeamLogEventTypeExternalDriveBackupStatusChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_change_availability") {
                    return .accountCaptureChangeAvailability(try Dropbox.TeamLogEventTypeAccountCaptureChangeAvailability.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_migrate_account") {
                    return .accountCaptureMigrateAccount(try Dropbox.TeamLogEventTypeAccountCaptureMigrateAccount.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_notification_emails_sent") {
                    return .accountCaptureNotificationEmailsSent(try Dropbox.TeamLogEventTypeAccountCaptureNotificationEmailsSent.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_relinquish_account") {
                    return .accountCaptureRelinquishAccount(try Dropbox.TeamLogEventTypeAccountCaptureRelinquishAccount.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("disabled_domain_invites") { return .disabledDomainInvites(try Dropbox.TeamLogEventTypeDisabledDomainInvites.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("domain_invites_approve_request_to_join_team") {
                    return .domainInvitesApproveRequestToJoinTeam(try Dropbox.TeamLogEventTypeDomainInvitesApproveRequestToJoinTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_decline_request_to_join_team") {
                    return .domainInvitesDeclineRequestToJoinTeam(try Dropbox.TeamLogEventTypeDomainInvitesDeclineRequestToJoinTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_email_existing_users") {
                    return .domainInvitesEmailExistingUsers(try Dropbox.TeamLogEventTypeDomainInvitesEmailExistingUsers.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_request_to_join_team") {
                    return .domainInvitesRequestToJoinTeam(try Dropbox.TeamLogEventTypeDomainInvitesRequestToJoinTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_set_invite_new_user_pref_to_no") {
                    return .domainInvitesSetInviteNewUserPrefToNo(try Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToNo.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_set_invite_new_user_pref_to_yes") {
                    return .domainInvitesSetInviteNewUserPrefToYes(try Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToYes.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_verification_add_domain_fail") {
                    return .domainVerificationAddDomainFail(try Dropbox.TeamLogEventTypeDomainVerificationAddDomainFail.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_verification_add_domain_success") {
                    return .domainVerificationAddDomainSuccess(try Dropbox.TeamLogEventTypeDomainVerificationAddDomainSuccess.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_verification_remove_domain") {
                    return .domainVerificationRemoveDomain(try Dropbox.TeamLogEventTypeDomainVerificationRemoveDomain.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("enabled_domain_invites") { return .enabledDomainInvites(try Dropbox.TeamLogEventTypeEnabledDomainInvites.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("encrypted_folder_cancel_team_key_rotation") {
                    return .encryptedFolderCancelTeamKeyRotation(try Dropbox.TeamLogEventTypeEncryptedFolderCancelTeamKeyRotation.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_enroll_backup_key") {
                    return .encryptedFolderEnrollBackupKey(try Dropbox.TeamLogEventTypeEncryptedFolderEnrollBackupKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_enroll_client") {
                    return .encryptedFolderEnrollClient(try Dropbox.TeamLogEventTypeEncryptedFolderEnrollClient.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_enroll_team") {
                    return .encryptedFolderEnrollTeam(try Dropbox.TeamLogEventTypeEncryptedFolderEnrollTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_finish_team_unenrollment") {
                    return .encryptedFolderFinishTeamUnenrollment(try Dropbox.TeamLogEventTypeEncryptedFolderFinishTeamUnenrollment.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_init_team_key_rotation") {
                    return .encryptedFolderInitTeamKeyRotation(try Dropbox.TeamLogEventTypeEncryptedFolderInitTeamKeyRotation.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_init_team_unenrollment") {
                    return .encryptedFolderInitTeamUnenrollment(try Dropbox.TeamLogEventTypeEncryptedFolderInitTeamUnenrollment.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_remove_backup_key") {
                    return .encryptedFolderRemoveBackupKey(try Dropbox.TeamLogEventTypeEncryptedFolderRemoveBackupKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_rotate_team_key") {
                    return .encryptedFolderRotateTeamKey(try Dropbox.TeamLogEventTypeEncryptedFolderRotateTeamKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_unenroll_client") {
                    return .encryptedFolderUnenrollClient(try Dropbox.TeamLogEventTypeEncryptedFolderUnenrollClient.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_activate_key") {
                    return .teamEncryptionKeyActivateKey(try Dropbox.TeamLogEventTypeTeamEncryptionKeyActivateKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_cancel_key_deletion") {
                    return .teamEncryptionKeyCancelKeyDeletion(try Dropbox.TeamLogEventTypeTeamEncryptionKeyCancelKeyDeletion.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_create_key") {
                    return .teamEncryptionKeyCreateKey(try Dropbox.TeamLogEventTypeTeamEncryptionKeyCreateKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_deactivate_key") {
                    return .teamEncryptionKeyDeactivateKey(try Dropbox.TeamLogEventTypeTeamEncryptionKeyDeactivateKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_delete_key") {
                    return .teamEncryptionKeyDeleteKey(try Dropbox.TeamLogEventTypeTeamEncryptionKeyDeleteKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_disable_key") {
                    return .teamEncryptionKeyDisableKey(try Dropbox.TeamLogEventTypeTeamEncryptionKeyDisableKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_enable_key") {
                    return .teamEncryptionKeyEnableKey(try Dropbox.TeamLogEventTypeTeamEncryptionKeyEnableKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_rotate_key") {
                    return .teamEncryptionKeyRotateKey(try Dropbox.TeamLogEventTypeTeamEncryptionKeyRotateKey.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_schedule_key_deletion") {
                    return .teamEncryptionKeyScheduleKeyDeletion(try Dropbox.TeamLogEventTypeTeamEncryptionKeyScheduleKeyDeletion.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("apply_naming_convention") { return .applyNamingConvention(try Dropbox.TeamLogEventTypeApplyNamingConvention.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("create_folder") { return .createFolder(try Dropbox.TeamLogEventTypeCreateFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_add") { return .fileAdd(try Dropbox.TeamLogEventTypeFileAdd.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_add_from_automation") { return .fileAddFromAutomation(try Dropbox.TeamLogEventTypeFileAddFromAutomation.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_copy") { return .fileCopy(try Dropbox.TeamLogEventTypeFileCopy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_delete") { return .fileDelete(try Dropbox.TeamLogEventTypeFileDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_download") { return .fileDownload(try Dropbox.TeamLogEventTypeFileDownload.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_edit") { return .fileEdit(try Dropbox.TeamLogEventTypeFileEdit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_get_copy_reference") { return .fileGetCopyReference(try Dropbox.TeamLogEventTypeFileGetCopyReference.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_locking_lock_status_changed") {
                    return .fileLockingLockStatusChanged(try Dropbox.TeamLogEventTypeFileLockingLockStatusChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_move") { return .fileMove(try Dropbox.TeamLogEventTypeFileMove.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_permanently_delete") { return .filePermanentlyDelete(try Dropbox.TeamLogEventTypeFilePermanentlyDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_preview") { return .filePreview(try Dropbox.TeamLogEventTypeFilePreview.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_rename") { return .fileRename(try Dropbox.TeamLogEventTypeFileRename.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_restore") { return .fileRestore(try Dropbox.TeamLogEventTypeFileRestore.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_revert") { return .fileRevert(try Dropbox.TeamLogEventTypeFileRevert.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_rollback_changes") { return .fileRollbackChanges(try Dropbox.TeamLogEventTypeFileRollbackChanges.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_save_copy_reference") { return .fileSaveCopyReference(try Dropbox.TeamLogEventTypeFileSaveCopyReference.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder_overview_description_changed") {
                    return .folderOverviewDescriptionChanged(try Dropbox.TeamLogEventTypeFolderOverviewDescriptionChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folder_overview_item_pinned") {
                    return .folderOverviewItemPinned(try Dropbox.TeamLogEventTypeFolderOverviewItemPinned.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folder_overview_item_unpinned") {
                    return .folderOverviewItemUnpinned(try Dropbox.TeamLogEventTypeFolderOverviewItemUnpinned.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_file_downloaded") { return .mediaHubFileDownloaded(try Dropbox.TeamLogEventTypeMediaHubFileDownloaded.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("object_label_added") { return .objectLabelAdded(try Dropbox.TeamLogEventTypeObjectLabelAdded.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("object_label_removed") { return .objectLabelRemoved(try Dropbox.TeamLogEventTypeObjectLabelRemoved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("object_label_updated_value") {
                    return .objectLabelUpdatedValue(try Dropbox.TeamLogEventTypeObjectLabelUpdatedValue.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("organize_folder_with_tidy") { return .organizeFolderWithTidy(try Dropbox.TeamLogEventTypeOrganizeFolderWithTidy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("replay_file_delete") { return .replayFileDelete(try Dropbox.TeamLogEventTypeReplayFileDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("replay_file_downloaded") { return .replayFileDownloaded(try Dropbox.TeamLogEventTypeReplayFileDownloaded.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("replay_team_project_created") {
                    return .replayTeamProjectCreated(try Dropbox.TeamLogEventTypeReplayTeamProjectCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("rewind_folder") { return .rewindFolder(try Dropbox.TeamLogEventTypeRewindFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("undo_naming_convention") { return .undoNamingConvention(try Dropbox.TeamLogEventTypeUndoNamingConvention.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("undo_organize_folder_with_tidy") {
                    return .undoOrganizeFolderWithTidy(try Dropbox.TeamLogEventTypeUndoOrganizeFolderWithTidy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("user_tags_added") { return .userTagsAdded(try Dropbox.TeamLogEventTypeUserTagsAdded.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_tags_removed") { return .userTagsRemoved(try Dropbox.TeamLogEventTypeUserTagsRemoved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("email_ingest_receive_file") { return .emailIngestReceiveFile(try Dropbox.TeamLogEventTypeEmailIngestReceiveFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_request_auto_close") { return .fileRequestAutoClose(try Dropbox.TeamLogEventTypeFileRequestAutoClose.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_request_change") { return .fileRequestChange(try Dropbox.TeamLogEventTypeFileRequestChange.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_request_close") { return .fileRequestClose(try Dropbox.TeamLogEventTypeFileRequestClose.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_request_create") { return .fileRequestCreate(try Dropbox.TeamLogEventTypeFileRequestCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_request_delete") { return .fileRequestDelete(try Dropbox.TeamLogEventTypeFileRequestDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_request_receive_file") { return .fileRequestReceiveFile(try Dropbox.TeamLogEventTypeFileRequestReceiveFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_add_external_id") { return .groupAddExternalId(try Dropbox.TeamLogEventTypeGroupAddExternalId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_add_member") { return .groupAddMember(try Dropbox.TeamLogEventTypeGroupAddMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_change_external_id") { return .groupChangeExternalId(try Dropbox.TeamLogEventTypeGroupChangeExternalId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_change_management_type") {
                    return .groupChangeManagementType(try Dropbox.TeamLogEventTypeGroupChangeManagementType.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_change_member_role") { return .groupChangeMemberRole(try Dropbox.TeamLogEventTypeGroupChangeMemberRole.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_create") { return .groupCreate(try Dropbox.TeamLogEventTypeGroupCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_delete") { return .groupDelete(try Dropbox.TeamLogEventTypeGroupDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_description_updated") {
                    return .groupDescriptionUpdated(try Dropbox.TeamLogEventTypeGroupDescriptionUpdated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_external_sharing_setting_override_changed") {
                    return .groupExternalSharingSettingOverrideChanged(try Dropbox.TeamLogEventTypeGroupExternalSharingSettingOverrideChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_join_policy_updated") { return .groupJoinPolicyUpdated(try Dropbox.TeamLogEventTypeGroupJoinPolicyUpdated.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_moved") { return .groupMoved(try Dropbox.TeamLogEventTypeGroupMoved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_remove_external_id") { return .groupRemoveExternalId(try Dropbox.TeamLogEventTypeGroupRemoveExternalId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_remove_member") { return .groupRemoveMember(try Dropbox.TeamLogEventTypeGroupRemoveMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_rename") { return .groupRename(try Dropbox.TeamLogEventTypeGroupRename.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("account_lock_or_unlocked") { return .accountLockOrUnlocked(try Dropbox.TeamLogEventTypeAccountLockOrUnlocked.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("emm_error") { return .emmError(try Dropbox.TeamLogEventTypeEmmError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("guest_admin_signed_in_via_trusted_teams") {
                    return .guestAdminSignedInViaTrustedTeams(try Dropbox.TeamLogEventTypeGuestAdminSignedInViaTrustedTeams.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("guest_admin_signed_out_via_trusted_teams") {
                    return .guestAdminSignedOutViaTrustedTeams(try Dropbox.TeamLogEventTypeGuestAdminSignedOutViaTrustedTeams.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("login_fail") { return .loginFail(try Dropbox.TeamLogEventTypeLoginFail.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("login_success") { return .loginSuccess(try Dropbox.TeamLogEventTypeLoginSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("logout") { return .logout(try Dropbox.TeamLogEventTypeLogout.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("reseller_support_session_end") {
                    return .resellerSupportSessionEnd(try Dropbox.TeamLogEventTypeResellerSupportSessionEnd.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("reseller_support_session_start") {
                    return .resellerSupportSessionStart(try Dropbox.TeamLogEventTypeResellerSupportSessionStart.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_in_as_session_end") { return .signInAsSessionEnd(try Dropbox.TeamLogEventTypeSignInAsSessionEnd.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sign_in_as_session_start") { return .signInAsSessionStart(try Dropbox.TeamLogEventTypeSignInAsSessionStart.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_error") { return .ssoError(try Dropbox.TeamLogEventTypeSsoError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("addon_assigned") { return .addonAssigned(try Dropbox.TeamLogEventTypeAddonAssigned.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("addon_removed") { return .addonRemoved(try Dropbox.TeamLogEventTypeAddonRemoved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("backup_admin_invitation_sent") {
                    return .backupAdminInvitationSent(try Dropbox.TeamLogEventTypeBackupAdminInvitationSent.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("backup_invitation_opened") { return .backupInvitationOpened(try Dropbox.TeamLogEventTypeBackupInvitationOpened.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("create_team_invite_link") { return .createTeamInviteLink(try Dropbox.TeamLogEventTypeCreateTeamInviteLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("delete_team_invite_link") { return .deleteTeamInviteLink(try Dropbox.TeamLogEventTypeDeleteTeamInviteLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_add_external_id") { return .memberAddExternalId(try Dropbox.TeamLogEventTypeMemberAddExternalId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_add_name") { return .memberAddName(try Dropbox.TeamLogEventTypeMemberAddName.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_change_admin_role") { return .memberChangeAdminRole(try Dropbox.TeamLogEventTypeMemberChangeAdminRole.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_change_email") { return .memberChangeEmail(try Dropbox.TeamLogEventTypeMemberChangeEmail.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_change_external_id") { return .memberChangeExternalId(try Dropbox.TeamLogEventTypeMemberChangeExternalId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_change_membership_type") {
                    return .memberChangeMembershipType(try Dropbox.TeamLogEventTypeMemberChangeMembershipType.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_change_name") { return .memberChangeName(try Dropbox.TeamLogEventTypeMemberChangeName.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_change_reseller_role") {
                    return .memberChangeResellerRole(try Dropbox.TeamLogEventTypeMemberChangeResellerRole.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_change_status") { return .memberChangeStatus(try Dropbox.TeamLogEventTypeMemberChangeStatus.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_delete_manual_contacts") {
                    return .memberDeleteManualContacts(try Dropbox.TeamLogEventTypeMemberDeleteManualContacts.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_delete_profile_photo") {
                    return .memberDeleteProfilePhoto(try Dropbox.TeamLogEventTypeMemberDeleteProfilePhoto.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_folder_contents_accessed") {
                    return .memberFolderContentsAccessed(try Dropbox.TeamLogEventTypeMemberFolderContentsAccessed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_permanently_delete_account_contents") {
                    return .memberPermanentlyDeleteAccountContents(try Dropbox.TeamLogEventTypeMemberPermanentlyDeleteAccountContents.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_remove_external_id") { return .memberRemoveExternalId(try Dropbox.TeamLogEventTypeMemberRemoveExternalId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_set_profile_photo") { return .memberSetProfilePhoto(try Dropbox.TeamLogEventTypeMemberSetProfilePhoto.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_space_limits_add_custom_quota") {
                    return .memberSpaceLimitsAddCustomQuota(try Dropbox.TeamLogEventTypeMemberSpaceLimitsAddCustomQuota.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_change_custom_quota") {
                    return .memberSpaceLimitsChangeCustomQuota(try Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeCustomQuota.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_change_status") {
                    return .memberSpaceLimitsChangeStatus(try Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeStatus.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_remove_custom_quota") {
                    return .memberSpaceLimitsRemoveCustomQuota(try Dropbox.TeamLogEventTypeMemberSpaceLimitsRemoveCustomQuota.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_suggest") { return .memberSuggest(try Dropbox.TeamLogEventTypeMemberSuggest.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_transfer_account_contents") {
                    return .memberTransferAccountContents(try Dropbox.TeamLogEventTypeMemberTransferAccountContents.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("pending_secondary_email_added") {
                    return .pendingSecondaryEmailAdded(try Dropbox.TeamLogEventTypePendingSecondaryEmailAdded.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("product_assigned_to_member") {
                    return .productAssignedToMember(try Dropbox.TeamLogEventTypeProductAssignedToMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("product_removed_from_member") {
                    return .productRemovedFromMember(try Dropbox.TeamLogEventTypeProductRemovedFromMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("secondary_email_deleted") { return .secondaryEmailDeleted(try Dropbox.TeamLogEventTypeSecondaryEmailDeleted.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("secondary_email_verified") { return .secondaryEmailVerified(try Dropbox.TeamLogEventTypeSecondaryEmailVerified.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("secondary_mails_policy_changed") {
                    return .secondaryMailsPolicyChanged(try Dropbox.TeamLogEventTypeSecondaryMailsPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("binder_add_page") { return .binderAddPage(try Dropbox.TeamLogEventTypeBinderAddPage.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_add_section") { return .binderAddSection(try Dropbox.TeamLogEventTypeBinderAddSection.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_remove_page") { return .binderRemovePage(try Dropbox.TeamLogEventTypeBinderRemovePage.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_remove_section") { return .binderRemoveSection(try Dropbox.TeamLogEventTypeBinderRemoveSection.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_rename_page") { return .binderRenamePage(try Dropbox.TeamLogEventTypeBinderRenamePage.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_rename_section") { return .binderRenameSection(try Dropbox.TeamLogEventTypeBinderRenameSection.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_reorder_page") { return .binderReorderPage(try Dropbox.TeamLogEventTypeBinderReorderPage.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_reorder_section") { return .binderReorderSection(try Dropbox.TeamLogEventTypeBinderReorderSection.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_content_add_member") { return .paperContentAddMember(try Dropbox.TeamLogEventTypePaperContentAddMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_content_add_to_folder") {
                    return .paperContentAddToFolder(try Dropbox.TeamLogEventTypePaperContentAddToFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_archive") { return .paperContentArchive(try Dropbox.TeamLogEventTypePaperContentArchive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_content_create") { return .paperContentCreate(try Dropbox.TeamLogEventTypePaperContentCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_content_permanently_delete") {
                    return .paperContentPermanentlyDelete(try Dropbox.TeamLogEventTypePaperContentPermanentlyDelete.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_remove_from_folder") {
                    return .paperContentRemoveFromFolder(try Dropbox.TeamLogEventTypePaperContentRemoveFromFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_remove_member") {
                    return .paperContentRemoveMember(try Dropbox.TeamLogEventTypePaperContentRemoveMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_rename") { return .paperContentRename(try Dropbox.TeamLogEventTypePaperContentRename.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_content_restore") { return .paperContentRestore(try Dropbox.TeamLogEventTypePaperContentRestore.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_add_comment") { return .paperDocAddComment(try Dropbox.TeamLogEventTypePaperDocAddComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_change_member_role") {
                    return .paperDocChangeMemberRole(try Dropbox.TeamLogEventTypePaperDocChangeMemberRole.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_change_sharing_policy") {
                    return .paperDocChangeSharingPolicy(try Dropbox.TeamLogEventTypePaperDocChangeSharingPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_change_subscription") {
                    return .paperDocChangeSubscription(try Dropbox.TeamLogEventTypePaperDocChangeSubscription.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_deleted") { return .paperDocDeleted(try Dropbox.TeamLogEventTypePaperDocDeleted.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_delete_comment") { return .paperDocDeleteComment(try Dropbox.TeamLogEventTypePaperDocDeleteComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_download") { return .paperDocDownload(try Dropbox.TeamLogEventTypePaperDocDownload.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_edit") { return .paperDocEdit(try Dropbox.TeamLogEventTypePaperDocEdit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_edit_comment") { return .paperDocEditComment(try Dropbox.TeamLogEventTypePaperDocEditComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_followed") { return .paperDocFollowed(try Dropbox.TeamLogEventTypePaperDocFollowed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_mention") { return .paperDocMention(try Dropbox.TeamLogEventTypePaperDocMention.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_ownership_changed") {
                    return .paperDocOwnershipChanged(try Dropbox.TeamLogEventTypePaperDocOwnershipChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_request_access") { return .paperDocRequestAccess(try Dropbox.TeamLogEventTypePaperDocRequestAccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_resolve_comment") { return .paperDocResolveComment(try Dropbox.TeamLogEventTypePaperDocResolveComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_revert") { return .paperDocRevert(try Dropbox.TeamLogEventTypePaperDocRevert.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_slack_share") { return .paperDocSlackShare(try Dropbox.TeamLogEventTypePaperDocSlackShare.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_team_invite") { return .paperDocTeamInvite(try Dropbox.TeamLogEventTypePaperDocTeamInvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_trashed") { return .paperDocTrashed(try Dropbox.TeamLogEventTypePaperDocTrashed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_unresolve_comment") {
                    return .paperDocUnresolveComment(try Dropbox.TeamLogEventTypePaperDocUnresolveComment.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_untrashed") { return .paperDocUntrashed(try Dropbox.TeamLogEventTypePaperDocUntrashed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_view") { return .paperDocView(try Dropbox.TeamLogEventTypePaperDocView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_external_view_allow") { return .paperExternalViewAllow(try Dropbox.TeamLogEventTypePaperExternalViewAllow.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_external_view_default_team") {
                    return .paperExternalViewDefaultTeam(try Dropbox.TeamLogEventTypePaperExternalViewDefaultTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_external_view_forbid") {
                    return .paperExternalViewForbid(try Dropbox.TeamLogEventTypePaperExternalViewForbid.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_folder_change_subscription") {
                    return .paperFolderChangeSubscription(try Dropbox.TeamLogEventTypePaperFolderChangeSubscription.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_folder_deleted") { return .paperFolderDeleted(try Dropbox.TeamLogEventTypePaperFolderDeleted.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_folder_followed") { return .paperFolderFollowed(try Dropbox.TeamLogEventTypePaperFolderFollowed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_folder_team_invite") { return .paperFolderTeamInvite(try Dropbox.TeamLogEventTypePaperFolderTeamInvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_published_link_change_permission") {
                    return .paperPublishedLinkChangePermission(try Dropbox.TeamLogEventTypePaperPublishedLinkChangePermission.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_published_link_create") {
                    return .paperPublishedLinkCreate(try Dropbox.TeamLogEventTypePaperPublishedLinkCreate.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_published_link_disabled") {
                    return .paperPublishedLinkDisabled(try Dropbox.TeamLogEventTypePaperPublishedLinkDisabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_published_link_view") { return .paperPublishedLinkView(try Dropbox.TeamLogEventTypePaperPublishedLinkView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password_change") { return .passwordChange(try Dropbox.TeamLogEventTypePasswordChange.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password_reset") { return .passwordReset(try Dropbox.TeamLogEventTypePasswordReset.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password_reset_all") { return .passwordResetAll(try Dropbox.TeamLogEventTypePasswordResetAll.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_action_add_collaborator") {
                    return .protectActionAddCollaborator(try Dropbox.TeamLogEventTypeProtectActionAddCollaborator.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_add_link") { return .protectActionAddLink(try Dropbox.TeamLogEventTypeProtectActionAddLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_action_delete") { return .protectActionDelete(try Dropbox.TeamLogEventTypeProtectActionDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_action_export") { return .protectActionExport(try Dropbox.TeamLogEventTypeProtectActionExport.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_action_remove_collaborator") {
                    return .protectActionRemoveCollaborator(try Dropbox.TeamLogEventTypeProtectActionRemoveCollaborator.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_remove_domains") {
                    return .protectActionRemoveDomains(try Dropbox.TeamLogEventTypeProtectActionRemoveDomains.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_remove_link") {
                    return .protectActionRemoveLink(try Dropbox.TeamLogEventTypeProtectActionRemoveLink.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_stop_sharing") {
                    return .protectActionStopSharing(try Dropbox.TeamLogEventTypeProtectActionStopSharing.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_created") {
                    return .protectCustomDataTypeCreated(try Dropbox.TeamLogEventTypeProtectCustomDataTypeCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_deleted") {
                    return .protectCustomDataTypeDeleted(try Dropbox.TeamLogEventTypeProtectCustomDataTypeDeleted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_disabled") {
                    return .protectCustomDataTypeDisabled(try Dropbox.TeamLogEventTypeProtectCustomDataTypeDisabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_enabled") {
                    return .protectCustomDataTypeEnabled(try Dropbox.TeamLogEventTypeProtectCustomDataTypeEnabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_modified") {
                    return .protectCustomDataTypeModified(try Dropbox.TeamLogEventTypeProtectCustomDataTypeModified.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_internal_domains_changed") {
                    return .protectInternalDomainsChanged(try Dropbox.TeamLogEventTypeProtectInternalDomainsChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_policy_activated") { return .protectPolicyActivated(try Dropbox.TeamLogEventTypeProtectPolicyActivated.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_policy_deactivated") {
                    return .protectPolicyDeactivated(try Dropbox.TeamLogEventTypeProtectPolicyDeactivated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_policy_scheduled") { return .protectPolicyScheduled(try Dropbox.TeamLogEventTypeProtectPolicyScheduled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_policy_updated") { return .protectPolicyUpdated(try Dropbox.TeamLogEventTypeProtectPolicyUpdated.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_report_view") { return .protectReportView(try Dropbox.TeamLogEventTypeProtectReportView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect_trusted_collaborators_list_created") {
                    return .protectTrustedCollaboratorsListCreated(try Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_trusted_collaborators_list_deleted") {
                    return .protectTrustedCollaboratorsListDeleted(try Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListDeleted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_trusted_collaborators_list_modified") {
                    return .protectTrustedCollaboratorsListModified(try Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListModified.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("classification_create_report") {
                    return .classificationCreateReport(try Dropbox.TeamLogEventTypeClassificationCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("classification_create_report_fail") {
                    return .classificationCreateReportFail(try Dropbox.TeamLogEventTypeClassificationCreateReportFail.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_create_exceptions_report") {
                    return .emmCreateExceptionsReport(try Dropbox.TeamLogEventTypeEmmCreateExceptionsReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_create_usage_report") { return .emmCreateUsageReport(try Dropbox.TeamLogEventTypeEmmCreateUsageReport.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("export_members_report") { return .exportMembersReport(try Dropbox.TeamLogEventTypeExportMembersReport.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("export_members_report_fail") {
                    return .exportMembersReportFail(try Dropbox.TeamLogEventTypeExportMembersReportFail.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_sharing_create_report") {
                    return .externalSharingCreateReport(try Dropbox.TeamLogEventTypeExternalSharingCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_sharing_report_failed") {
                    return .externalSharingReportFailed(try Dropbox.TeamLogEventTypeExternalSharingReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_access_details_create_report") {
                    return .memberAccessDetailsCreateReport(try Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_access_details_create_report_failed") {
                    return .memberAccessDetailsCreateReportFailed(try Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_expiration_link_gen_create_report") {
                    return .noExpirationLinkGenCreateReport(try Dropbox.TeamLogEventTypeNoExpirationLinkGenCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_expiration_link_gen_report_failed") {
                    return .noExpirationLinkGenReportFailed(try Dropbox.TeamLogEventTypeNoExpirationLinkGenReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_password_link_gen_create_report") {
                    return .noPasswordLinkGenCreateReport(try Dropbox.TeamLogEventTypeNoPasswordLinkGenCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_password_link_gen_report_failed") {
                    return .noPasswordLinkGenReportFailed(try Dropbox.TeamLogEventTypeNoPasswordLinkGenReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_password_link_view_create_report") {
                    return .noPasswordLinkViewCreateReport(try Dropbox.TeamLogEventTypeNoPasswordLinkViewCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_password_link_view_report_failed") {
                    return .noPasswordLinkViewReportFailed(try Dropbox.TeamLogEventTypeNoPasswordLinkViewReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("outdated_link_view_create_report") {
                    return .outdatedLinkViewCreateReport(try Dropbox.TeamLogEventTypeOutdatedLinkViewCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("outdated_link_view_report_failed") {
                    return .outdatedLinkViewReportFailed(try Dropbox.TeamLogEventTypeOutdatedLinkViewReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_admin_export_start") { return .paperAdminExportStart(try Dropbox.TeamLogEventTypePaperAdminExportStart.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("ransomware_alert_create_report") {
                    return .ransomwareAlertCreateReport(try Dropbox.TeamLogEventTypeRansomwareAlertCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ransomware_alert_create_report_failed") {
                    return .ransomwareAlertCreateReportFailed(try Dropbox.TeamLogEventTypeRansomwareAlertCreateReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folders_create_report") {
                    return .sharedFoldersCreateReport(try Dropbox.TeamLogEventTypeSharedFoldersCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folders_create_report_failed") {
                    return .sharedFoldersCreateReportFailed(try Dropbox.TeamLogEventTypeSharedFoldersCreateReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("smart_sync_create_admin_privilege_report") {
                    return .smartSyncCreateAdminPrivilegeReport(try Dropbox.TeamLogEventTypeSmartSyncCreateAdminPrivilegeReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_activity_create_report") {
                    return .teamActivityCreateReport(try Dropbox.TeamLogEventTypeTeamActivityCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_activity_create_report_fail") {
                    return .teamActivityCreateReportFail(try Dropbox.TeamLogEventTypeTeamActivityCreateReportFail.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folders_create_report") {
                    return .teamFoldersCreateReport(try Dropbox.TeamLogEventTypeTeamFoldersCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folders_create_report_failed") {
                    return .teamFoldersCreateReportFailed(try Dropbox.TeamLogEventTypeTeamFoldersCreateReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_storage_create_report") {
                    return .teamStorageCreateReport(try Dropbox.TeamLogEventTypeTeamStorageCreateReport.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_storage_create_report_failed") {
                    return .teamStorageCreateReportFailed(try Dropbox.TeamLogEventTypeTeamStorageCreateReportFailed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("collection_share") { return .collectionShare(try Dropbox.TeamLogEventTypeCollectionShare.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_transfers_file_add") { return .fileTransfersFileAdd(try Dropbox.TeamLogEventTypeFileTransfersFileAdd.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_transfers_transfer_delete") {
                    return .fileTransfersTransferDelete(try Dropbox.TeamLogEventTypeFileTransfersTransferDelete.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_transfer_download") {
                    return .fileTransfersTransferDownload(try Dropbox.TeamLogEventTypeFileTransfersTransferDownload.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_transfer_send") {
                    return .fileTransfersTransferSend(try Dropbox.TeamLogEventTypeFileTransfersTransferSend.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_transfer_view") {
                    return .fileTransfersTransferView(try Dropbox.TeamLogEventTypeFileTransfersTransferView.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_project_team_add") {
                    return .mediaHubProjectTeamAdd(try Dropbox.TeamLogEventTypeMediaHubProjectTeamAdd.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_project_team_delete") {
                    return .mediaHubProjectTeamDelete(try Dropbox.TeamLogEventTypeMediaHubProjectTeamDelete.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_project_team_role_changed") {
                    return .mediaHubProjectTeamRoleChanged(try Dropbox.TeamLogEventTypeMediaHubProjectTeamRoleChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_shared_link_audience_changed") {
                    return .mediaHubSharedLinkAudienceChanged(try Dropbox.TeamLogEventTypeMediaHubSharedLinkAudienceChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_shared_link_created") {
                    return .mediaHubSharedLinkCreated(try Dropbox.TeamLogEventTypeMediaHubSharedLinkCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_shared_link_download_setting_changed") {
                    return .mediaHubSharedLinkDownloadSettingChanged(try Dropbox.TeamLogEventTypeMediaHubSharedLinkDownloadSettingChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_shared_link_revoked") {
                    return .mediaHubSharedLinkRevoked(try Dropbox.TeamLogEventTypeMediaHubSharedLinkRevoked.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("note_acl_invite_only") { return .noteAclInviteOnly(try Dropbox.TeamLogEventTypeNoteAclInviteOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("note_acl_link") { return .noteAclLink(try Dropbox.TeamLogEventTypeNoteAclLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("note_acl_team_link") { return .noteAclTeamLink(try Dropbox.TeamLogEventTypeNoteAclTeamLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("note_shared") { return .noteShared(try Dropbox.TeamLogEventTypeNoteShared.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("note_share_receive") { return .noteShareReceive(try Dropbox.TeamLogEventTypeNoteShareReceive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("open_note_shared") { return .openNoteShared(try Dropbox.TeamLogEventTypeOpenNoteShared.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("replay_file_shared_link_created") {
                    return .replayFileSharedLinkCreated(try Dropbox.TeamLogEventTypeReplayFileSharedLinkCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_file_shared_link_modified") {
                    return .replayFileSharedLinkModified(try Dropbox.TeamLogEventTypeReplayFileSharedLinkModified.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_project_team_add") { return .replayProjectTeamAdd(try Dropbox.TeamLogEventTypeReplayProjectTeamAdd.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("replay_project_team_delete") {
                    return .replayProjectTeamDelete(try Dropbox.TeamLogEventTypeReplayProjectTeamDelete.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_file_added") { return .sendAndTrackFileAdded(try Dropbox.TeamLogEventTypeSendAndTrackFileAdded.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("send_and_track_file_renamed") {
                    return .sendAndTrackFileRenamed(try Dropbox.TeamLogEventTypeSendAndTrackFileRenamed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_file_updated") {
                    return .sendAndTrackFileUpdated(try Dropbox.TeamLogEventTypeSendAndTrackFileUpdated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_link_created") {
                    return .sendAndTrackLinkCreated(try Dropbox.TeamLogEventTypeSendAndTrackLinkCreated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_link_deleted") {
                    return .sendAndTrackLinkDeleted(try Dropbox.TeamLogEventTypeSendAndTrackLinkDeleted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_link_updated") {
                    return .sendAndTrackLinkUpdated(try Dropbox.TeamLogEventTypeSendAndTrackLinkUpdated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_link_viewed") {
                    return .sendAndTrackLinkViewed(try Dropbox.TeamLogEventTypeSendAndTrackLinkViewed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_removed_file_and_associated_links") {
                    return .sendAndTrackRemovedFileAndAssociatedLinks(try Dropbox.TeamLogEventTypeSendAndTrackRemovedFileAndAssociatedLinks.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_add_group") { return .sfAddGroup(try Dropbox.TeamLogEventTypeSfAddGroup.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_allow_non_members_to_view_shared_links") {
                    return .sfAllowNonMembersToViewSharedLinks(try Dropbox.TeamLogEventTypeSfAllowNonMembersToViewSharedLinks.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_external_invite_warn") { return .sfExternalInviteWarn(try Dropbox.TeamLogEventTypeSfExternalInviteWarn.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_fb_invite") { return .sfFbInvite(try Dropbox.TeamLogEventTypeSfFbInvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_fb_invite_change_role") { return .sfFbInviteChangeRole(try Dropbox.TeamLogEventTypeSfFbInviteChangeRole.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_fb_uninvite") { return .sfFbUninvite(try Dropbox.TeamLogEventTypeSfFbUninvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_invite_group") { return .sfInviteGroup(try Dropbox.TeamLogEventTypeSfInviteGroup.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_team_grant_access") { return .sfTeamGrantAccess(try Dropbox.TeamLogEventTypeSfTeamGrantAccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_team_invite") { return .sfTeamInvite(try Dropbox.TeamLogEventTypeSfTeamInvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_team_invite_change_role") {
                    return .sfTeamInviteChangeRole(try Dropbox.TeamLogEventTypeSfTeamInviteChangeRole.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_team_join") { return .sfTeamJoin(try Dropbox.TeamLogEventTypeSfTeamJoin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_team_join_from_oob_link") { return .sfTeamJoinFromOobLink(try Dropbox.TeamLogEventTypeSfTeamJoinFromOobLink.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_team_uninvite") { return .sfTeamUninvite(try Dropbox.TeamLogEventTypeSfTeamUninvite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_content_add_invitees") {
                    return .sharedContentAddInvitees(try Dropbox.TeamLogEventTypeSharedContentAddInvitees.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_add_link_expiry") {
                    return .sharedContentAddLinkExpiry(try Dropbox.TeamLogEventTypeSharedContentAddLinkExpiry.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_add_link_password") {
                    return .sharedContentAddLinkPassword(try Dropbox.TeamLogEventTypeSharedContentAddLinkPassword.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_add_member") { return .sharedContentAddMember(try Dropbox.TeamLogEventTypeSharedContentAddMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_content_change_downloads_policy") {
                    return .sharedContentChangeDownloadsPolicy(try Dropbox.TeamLogEventTypeSharedContentChangeDownloadsPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_invitee_role") {
                    return .sharedContentChangeInviteeRole(try Dropbox.TeamLogEventTypeSharedContentChangeInviteeRole.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_link_audience") {
                    return .sharedContentChangeLinkAudience(try Dropbox.TeamLogEventTypeSharedContentChangeLinkAudience.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_link_expiry") {
                    return .sharedContentChangeLinkExpiry(try Dropbox.TeamLogEventTypeSharedContentChangeLinkExpiry.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_link_password") {
                    return .sharedContentChangeLinkPassword(try Dropbox.TeamLogEventTypeSharedContentChangeLinkPassword.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_member_role") {
                    return .sharedContentChangeMemberRole(try Dropbox.TeamLogEventTypeSharedContentChangeMemberRole.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_viewer_info_policy") {
                    return .sharedContentChangeViewerInfoPolicy(try Dropbox.TeamLogEventTypeSharedContentChangeViewerInfoPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_claim_invitation") {
                    return .sharedContentClaimInvitation(try Dropbox.TeamLogEventTypeSharedContentClaimInvitation.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_copy") { return .sharedContentCopy(try Dropbox.TeamLogEventTypeSharedContentCopy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_content_download") { return .sharedContentDownload(try Dropbox.TeamLogEventTypeSharedContentDownload.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_content_relinquish_membership") {
                    return .sharedContentRelinquishMembership(try Dropbox.TeamLogEventTypeSharedContentRelinquishMembership.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_remove_invitees") {
                    return .sharedContentRemoveInvitees(try Dropbox.TeamLogEventTypeSharedContentRemoveInvitees.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_remove_link_expiry") {
                    return .sharedContentRemoveLinkExpiry(try Dropbox.TeamLogEventTypeSharedContentRemoveLinkExpiry.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_remove_link_password") {
                    return .sharedContentRemoveLinkPassword(try Dropbox.TeamLogEventTypeSharedContentRemoveLinkPassword.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_remove_member") {
                    return .sharedContentRemoveMember(try Dropbox.TeamLogEventTypeSharedContentRemoveMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_request_access") {
                    return .sharedContentRequestAccess(try Dropbox.TeamLogEventTypeSharedContentRequestAccess.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_restore_invitees") {
                    return .sharedContentRestoreInvitees(try Dropbox.TeamLogEventTypeSharedContentRestoreInvitees.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_restore_member") {
                    return .sharedContentRestoreMember(try Dropbox.TeamLogEventTypeSharedContentRestoreMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_unshare") { return .sharedContentUnshare(try Dropbox.TeamLogEventTypeSharedContentUnshare.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_content_view") { return .sharedContentView(try Dropbox.TeamLogEventTypeSharedContentView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_folder_change_link_policy") {
                    return .sharedFolderChangeLinkPolicy(try Dropbox.TeamLogEventTypeSharedFolderChangeLinkPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_change_members_inheritance_policy") {
                    return .sharedFolderChangeMembersInheritancePolicy(try Dropbox.TeamLogEventTypeSharedFolderChangeMembersInheritancePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_change_members_management_policy") {
                    return .sharedFolderChangeMembersManagementPolicy(try Dropbox.TeamLogEventTypeSharedFolderChangeMembersManagementPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_change_members_policy") {
                    return .sharedFolderChangeMembersPolicy(try Dropbox.TeamLogEventTypeSharedFolderChangeMembersPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_create") { return .sharedFolderCreate(try Dropbox.TeamLogEventTypeSharedFolderCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_folder_decline_invitation") {
                    return .sharedFolderDeclineInvitation(try Dropbox.TeamLogEventTypeSharedFolderDeclineInvitation.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_mount") { return .sharedFolderMount(try Dropbox.TeamLogEventTypeSharedFolderMount.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_folder_nest") { return .sharedFolderNest(try Dropbox.TeamLogEventTypeSharedFolderNest.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_folder_transfer_membership") {
                    return .sharedFolderTransferMembership(try Dropbox.TeamLogEventTypeSharedFolderTransferMembership.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_transfer_ownership") {
                    return .sharedFolderTransferOwnership(try Dropbox.TeamLogEventTypeSharedFolderTransferOwnership.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_unmount") { return .sharedFolderUnmount(try Dropbox.TeamLogEventTypeSharedFolderUnmount.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_add_expiry") { return .sharedLinkAddExpiry(try Dropbox.TeamLogEventTypeSharedLinkAddExpiry.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_change_expiry") { return .sharedLinkChangeExpiry(try Dropbox.TeamLogEventTypeSharedLinkChangeExpiry.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_change_visibility") {
                    return .sharedLinkChangeVisibility(try Dropbox.TeamLogEventTypeSharedLinkChangeVisibility.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_copy") { return .sharedLinkCopy(try Dropbox.TeamLogEventTypeSharedLinkCopy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_create") { return .sharedLinkCreate(try Dropbox.TeamLogEventTypeSharedLinkCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_disable") { return .sharedLinkDisable(try Dropbox.TeamLogEventTypeSharedLinkDisable.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_download") { return .sharedLinkDownload(try Dropbox.TeamLogEventTypeSharedLinkDownload.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_remove_expiry") { return .sharedLinkRemoveExpiry(try Dropbox.TeamLogEventTypeSharedLinkRemoveExpiry.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_remove_visitor") {
                    return .sharedLinkRemoveVisitor(try Dropbox.TeamLogEventTypeSharedLinkRemoveVisitor.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_add_expiration") {
                    return .sharedLinkSettingsAddExpiration(try Dropbox.TeamLogEventTypeSharedLinkSettingsAddExpiration.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_add_password") {
                    return .sharedLinkSettingsAddPassword(try Dropbox.TeamLogEventTypeSharedLinkSettingsAddPassword.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_allow_download_disabled") {
                    return .sharedLinkSettingsAllowDownloadDisabled(try Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadDisabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_allow_download_enabled") {
                    return .sharedLinkSettingsAllowDownloadEnabled(try Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadEnabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_change_audience") {
                    return .sharedLinkSettingsChangeAudience(try Dropbox.TeamLogEventTypeSharedLinkSettingsChangeAudience.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_change_expiration") {
                    return .sharedLinkSettingsChangeExpiration(try Dropbox.TeamLogEventTypeSharedLinkSettingsChangeExpiration.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_change_password") {
                    return .sharedLinkSettingsChangePassword(try Dropbox.TeamLogEventTypeSharedLinkSettingsChangePassword.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_remove_expiration") {
                    return .sharedLinkSettingsRemoveExpiration(try Dropbox.TeamLogEventTypeSharedLinkSettingsRemoveExpiration.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_remove_password") {
                    return .sharedLinkSettingsRemovePassword(try Dropbox.TeamLogEventTypeSharedLinkSettingsRemovePassword.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_share") { return .sharedLinkShare(try Dropbox.TeamLogEventTypeSharedLinkShare.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_view") { return .sharedLinkView(try Dropbox.TeamLogEventTypeSharedLinkView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_note_opened") { return .sharedNoteOpened(try Dropbox.TeamLogEventTypeSharedNoteOpened.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shmodel_disable_downloads") {
                    return .shmodelDisableDownloads(try Dropbox.TeamLogEventTypeShmodelDisableDownloads.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shmodel_enable_downloads") { return .shmodelEnableDownloads(try Dropbox.TeamLogEventTypeShmodelEnableDownloads.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shmodel_group_share") { return .shmodelGroupShare(try Dropbox.TeamLogEventTypeShmodelGroupShare.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_access_granted") { return .showcaseAccessGranted(try Dropbox.TeamLogEventTypeShowcaseAccessGranted.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_add_member") { return .showcaseAddMember(try Dropbox.TeamLogEventTypeShowcaseAddMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_archived") { return .showcaseArchived(try Dropbox.TeamLogEventTypeShowcaseArchived.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_created") { return .showcaseCreated(try Dropbox.TeamLogEventTypeShowcaseCreated.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_delete_comment") { return .showcaseDeleteComment(try Dropbox.TeamLogEventTypeShowcaseDeleteComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_edited") { return .showcaseEdited(try Dropbox.TeamLogEventTypeShowcaseEdited.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_edit_comment") { return .showcaseEditComment(try Dropbox.TeamLogEventTypeShowcaseEditComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_file_added") { return .showcaseFileAdded(try Dropbox.TeamLogEventTypeShowcaseFileAdded.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_file_download") { return .showcaseFileDownload(try Dropbox.TeamLogEventTypeShowcaseFileDownload.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_file_removed") { return .showcaseFileRemoved(try Dropbox.TeamLogEventTypeShowcaseFileRemoved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_file_view") { return .showcaseFileView(try Dropbox.TeamLogEventTypeShowcaseFileView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_permanently_deleted") {
                    return .showcasePermanentlyDeleted(try Dropbox.TeamLogEventTypeShowcasePermanentlyDeleted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_post_comment") { return .showcasePostComment(try Dropbox.TeamLogEventTypeShowcasePostComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_remove_member") { return .showcaseRemoveMember(try Dropbox.TeamLogEventTypeShowcaseRemoveMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_renamed") { return .showcaseRenamed(try Dropbox.TeamLogEventTypeShowcaseRenamed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_request_access") { return .showcaseRequestAccess(try Dropbox.TeamLogEventTypeShowcaseRequestAccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_resolve_comment") { return .showcaseResolveComment(try Dropbox.TeamLogEventTypeShowcaseResolveComment.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_restored") { return .showcaseRestored(try Dropbox.TeamLogEventTypeShowcaseRestored.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_trashed") { return .showcaseTrashed(try Dropbox.TeamLogEventTypeShowcaseTrashed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_trashed_deprecated") {
                    return .showcaseTrashedDeprecated(try Dropbox.TeamLogEventTypeShowcaseTrashedDeprecated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_unresolve_comment") {
                    return .showcaseUnresolveComment(try Dropbox.TeamLogEventTypeShowcaseUnresolveComment.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_untrashed") { return .showcaseUntrashed(try Dropbox.TeamLogEventTypeShowcaseUntrashed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_untrashed_deprecated") {
                    return .showcaseUntrashedDeprecated(try Dropbox.TeamLogEventTypeShowcaseUntrashedDeprecated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_view") { return .showcaseView(try Dropbox.TeamLogEventTypeShowcaseView.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sign_signature_request_canceled") {
                    return .signSignatureRequestCanceled(try Dropbox.TeamLogEventTypeSignSignatureRequestCanceled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_completed") {
                    return .signSignatureRequestCompleted(try Dropbox.TeamLogEventTypeSignSignatureRequestCompleted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_declined") {
                    return .signSignatureRequestDeclined(try Dropbox.TeamLogEventTypeSignSignatureRequestDeclined.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_opened") {
                    return .signSignatureRequestOpened(try Dropbox.TeamLogEventTypeSignSignatureRequestOpened.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_reminder_sent") {
                    return .signSignatureRequestReminderSent(try Dropbox.TeamLogEventTypeSignSignatureRequestReminderSent.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_sent") {
                    return .signSignatureRequestSent(try Dropbox.TeamLogEventTypeSignSignatureRequestSent.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_template_created") { return .signTemplateCreated(try Dropbox.TeamLogEventTypeSignTemplateCreated.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sign_template_shared") { return .signTemplateShared(try Dropbox.TeamLogEventTypeSignTemplateShared.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("risc_security_event") { return .riscSecurityEvent(try Dropbox.TeamLogEventTypeRiscSecurityEvent.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_add_cert") { return .ssoAddCert(try Dropbox.TeamLogEventTypeSsoAddCert.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_add_login_url") { return .ssoAddLoginUrl(try Dropbox.TeamLogEventTypeSsoAddLoginUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_add_logout_url") { return .ssoAddLogoutUrl(try Dropbox.TeamLogEventTypeSsoAddLogoutUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_change_cert") { return .ssoChangeCert(try Dropbox.TeamLogEventTypeSsoChangeCert.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_change_login_url") { return .ssoChangeLoginUrl(try Dropbox.TeamLogEventTypeSsoChangeLoginUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_change_logout_url") { return .ssoChangeLogoutUrl(try Dropbox.TeamLogEventTypeSsoChangeLogoutUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_change_saml_identity_mode") {
                    return .ssoChangeSamlIdentityMode(try Dropbox.TeamLogEventTypeSsoChangeSamlIdentityMode.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sso_remove_cert") { return .ssoRemoveCert(try Dropbox.TeamLogEventTypeSsoRemoveCert.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_remove_login_url") { return .ssoRemoveLoginUrl(try Dropbox.TeamLogEventTypeSsoRemoveLoginUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_remove_logout_url") { return .ssoRemoveLogoutUrl(try Dropbox.TeamLogEventTypeSsoRemoveLogoutUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("freeze_team_folder") { return .freezeTeamFolder(try Dropbox.TeamLogEventTypeFreezeTeamFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("retrieve_frozen_file") { return .retrieveFrozenFile(try Dropbox.TeamLogEventTypeRetrieveFrozenFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder_change_status") { return .teamFolderChangeStatus(try Dropbox.TeamLogEventTypeTeamFolderChangeStatus.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder_create") { return .teamFolderCreate(try Dropbox.TeamLogEventTypeTeamFolderCreate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder_downgrade") { return .teamFolderDowngrade(try Dropbox.TeamLogEventTypeTeamFolderDowngrade.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder_permanently_delete") {
                    return .teamFolderPermanentlyDelete(try Dropbox.TeamLogEventTypeTeamFolderPermanentlyDelete.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_rename") { return .teamFolderRename(try Dropbox.TeamLogEventTypeTeamFolderRename.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder_space_limits_change_caps_type") {
                    return .teamFolderSpaceLimitsChangeCapsType(try Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeCapsType.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_space_limits_change_limit") {
                    return .teamFolderSpaceLimitsChangeLimit(try Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeLimit.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_space_limits_change_notification_target") {
                    return .teamFolderSpaceLimitsChangeNotificationTarget(try Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeNotificationTarget.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_selective_sync_settings_changed") {
                    return .teamSelectiveSyncSettingsChanged(try Dropbox.TeamLogEventTypeTeamSelectiveSyncSettingsChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("thaw_team_folder") { return .thawTeamFolder(try Dropbox.TeamLogEventTypeThawTeamFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("account_capture_change_policy") {
                    return .accountCaptureChangePolicy(try Dropbox.TeamLogEventTypeAccountCaptureChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("admin_email_reminders_changed") {
                    return .adminEmailRemindersChanged(try Dropbox.TeamLogEventTypeAdminEmailRemindersChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ai_third_party_sharing_dropbox_base_policy_changed") {
                    return .aiThirdPartySharingDropboxBasePolicyChanged(try Dropbox.TeamLogEventTypeAiThirdPartySharingDropboxBasePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("allow_download_disabled") { return .allowDownloadDisabled(try Dropbox.TeamLogEventTypeAllowDownloadDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("allow_download_enabled") { return .allowDownloadEnabled(try Dropbox.TeamLogEventTypeAllowDownloadEnabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("apple_login_change_policy") { return .appleLoginChangePolicy(try Dropbox.TeamLogEventTypeAppleLoginChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("app_permissions_changed") { return .appPermissionsChanged(try Dropbox.TeamLogEventTypeAppPermissionsChanged.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("camera_uploads_policy_changed") {
                    return .cameraUploadsPolicyChanged(try Dropbox.TeamLogEventTypeCameraUploadsPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("capture_team_space_policy_changed") {
                    return .captureTeamSpacePolicyChanged(try Dropbox.TeamLogEventTypeCaptureTeamSpacePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("capture_transcript_policy_changed") {
                    return .captureTranscriptPolicyChanged(try Dropbox.TeamLogEventTypeCaptureTranscriptPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("classification_change_policy") {
                    return .classificationChangePolicy(try Dropbox.TeamLogEventTypeClassificationChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("computer_backup_policy_changed") {
                    return .computerBackupPolicyChanged(try Dropbox.TeamLogEventTypeComputerBackupPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("content_administration_policy_changed") {
                    return .contentAdministrationPolicyChanged(try Dropbox.TeamLogEventTypeContentAdministrationPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("content_deletion_protection_change_policy") {
                    return .contentDeletionProtectionChangePolicy(try Dropbox.TeamLogEventTypeContentDeletionProtectionChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_external_sharing_policy_changed") {
                    return .dashExternalSharingPolicyChanged(try Dropbox.TeamLogEventTypeDashExternalSharingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("data_placement_restriction_change_policy") {
                    return .dataPlacementRestrictionChangePolicy(try Dropbox.TeamLogEventTypeDataPlacementRestrictionChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("data_placement_restriction_satisfy_policy") {
                    return .dataPlacementRestrictionSatisfyPolicy(try Dropbox.TeamLogEventTypeDataPlacementRestrictionSatisfyPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("default_team_folder_sync_policy_changed") {
                    return .defaultTeamFolderSyncPolicyChanged(try Dropbox.TeamLogEventTypeDefaultTeamFolderSyncPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_add_exception") {
                    return .deviceApprovalsAddException(try Dropbox.TeamLogEventTypeDeviceApprovalsAddException.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_change_desktop_policy") {
                    return .deviceApprovalsChangeDesktopPolicy(try Dropbox.TeamLogEventTypeDeviceApprovalsChangeDesktopPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_change_mobile_policy") {
                    return .deviceApprovalsChangeMobilePolicy(try Dropbox.TeamLogEventTypeDeviceApprovalsChangeMobilePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_change_overage_action") {
                    return .deviceApprovalsChangeOverageAction(try Dropbox.TeamLogEventTypeDeviceApprovalsChangeOverageAction.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_change_unlink_action") {
                    return .deviceApprovalsChangeUnlinkAction(try Dropbox.TeamLogEventTypeDeviceApprovalsChangeUnlinkAction.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_remove_exception") {
                    return .deviceApprovalsRemoveException(try Dropbox.TeamLogEventTypeDeviceApprovalsRemoveException.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("directory_restrictions_add_members") {
                    return .directoryRestrictionsAddMembers(try Dropbox.TeamLogEventTypeDirectoryRestrictionsAddMembers.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("directory_restrictions_remove_members") {
                    return .directoryRestrictionsRemoveMembers(try Dropbox.TeamLogEventTypeDirectoryRestrictionsRemoveMembers.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dropbox_passwords_policy_changed") {
                    return .dropboxPasswordsPolicyChanged(try Dropbox.TeamLogEventTypeDropboxPasswordsPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("email_ingest_policy_changed") {
                    return .emailIngestPolicyChanged(try Dropbox.TeamLogEventTypeEmailIngestPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_add_exception") { return .emmAddException(try Dropbox.TeamLogEventTypeEmmAddException.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("emm_change_policy") { return .emmChangePolicy(try Dropbox.TeamLogEventTypeEmmChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("emm_remove_exception") { return .emmRemoveException(try Dropbox.TeamLogEventTypeEmmRemoveException.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enterprise_managed_auth_policy_changed") {
                    return .enterpriseManagedAuthPolicyChanged(try Dropbox.TeamLogEventTypeEnterpriseManagedAuthPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("extended_version_history_change_policy") {
                    return .extendedVersionHistoryChangePolicy(try Dropbox.TeamLogEventTypeExtendedVersionHistoryChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_drive_backup_policy_changed") {
                    return .externalDriveBackupPolicyChanged(try Dropbox.TeamLogEventTypeExternalDriveBackupPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_comments_change_policy") {
                    return .fileCommentsChangePolicy(try Dropbox.TeamLogEventTypeFileCommentsChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_locking_policy_changed") {
                    return .fileLockingPolicyChanged(try Dropbox.TeamLogEventTypeFileLockingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_provider_migration_policy_changed") {
                    return .fileProviderMigrationPolicyChanged(try Dropbox.TeamLogEventTypeFileProviderMigrationPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_requests_change_policy") {
                    return .fileRequestsChangePolicy(try Dropbox.TeamLogEventTypeFileRequestsChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_requests_emails_enabled") {
                    return .fileRequestsEmailsEnabled(try Dropbox.TeamLogEventTypeFileRequestsEmailsEnabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_requests_emails_restricted_to_team_only") {
                    return .fileRequestsEmailsRestrictedToTeamOnly(try Dropbox.TeamLogEventTypeFileRequestsEmailsRestrictedToTeamOnly.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_policy_changed") {
                    return .fileTransfersPolicyChanged(try Dropbox.TeamLogEventTypeFileTransfersPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("flexible_file_names_policy_changed") {
                    return .flexibleFileNamesPolicyChanged(try Dropbox.TeamLogEventTypeFlexibleFileNamesPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folder_link_restriction_policy_changed") {
                    return .folderLinkRestrictionPolicyChanged(try Dropbox.TeamLogEventTypeFolderLinkRestrictionPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("google_sso_change_policy") { return .googleSsoChangePolicy(try Dropbox.TeamLogEventTypeGoogleSsoChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_user_management_change_policy") {
                    return .groupUserManagementChangePolicy(try Dropbox.TeamLogEventTypeGroupUserManagementChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("integration_policy_changed") {
                    return .integrationPolicyChanged(try Dropbox.TeamLogEventTypeIntegrationPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("invite_acceptance_email_policy_changed") {
                    return .inviteAcceptanceEmailPolicyChanged(try Dropbox.TeamLogEventTypeInviteAcceptanceEmailPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_adding_people_policy_changed") {
                    return .mediaHubAddingPeoplePolicyChanged(try Dropbox.TeamLogEventTypeMediaHubAddingPeoplePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_download_policy_changed") {
                    return .mediaHubDownloadPolicyChanged(try Dropbox.TeamLogEventTypeMediaHubDownloadPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_link_sharing_policy_changed") {
                    return .mediaHubLinkSharingPolicyChanged(try Dropbox.TeamLogEventTypeMediaHubLinkSharingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_requests_change_policy") {
                    return .memberRequestsChangePolicy(try Dropbox.TeamLogEventTypeMemberRequestsChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_send_invite_policy_changed") {
                    return .memberSendInvitePolicyChanged(try Dropbox.TeamLogEventTypeMemberSendInvitePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_add_exception") {
                    return .memberSpaceLimitsAddException(try Dropbox.TeamLogEventTypeMemberSpaceLimitsAddException.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_change_caps_type_policy") {
                    return .memberSpaceLimitsChangeCapsTypePolicy(try Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeCapsTypePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_change_policy") {
                    return .memberSpaceLimitsChangePolicy(try Dropbox.TeamLogEventTypeMemberSpaceLimitsChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_remove_exception") {
                    return .memberSpaceLimitsRemoveException(try Dropbox.TeamLogEventTypeMemberSpaceLimitsRemoveException.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_suggestions_change_policy") {
                    return .memberSuggestionsChangePolicy(try Dropbox.TeamLogEventTypeMemberSuggestionsChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("microsoft_login_change_policy") {
                    return .microsoftLoginChangePolicy(try Dropbox.TeamLogEventTypeMicrosoftLoginChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("microsoft_office_addin_change_policy") {
                    return .microsoftOfficeAddinChangePolicy(try Dropbox.TeamLogEventTypeMicrosoftOfficeAddinChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("multi_team_identity_policy_changed") {
                    return .multiTeamIdentityPolicyChanged(try Dropbox.TeamLogEventTypeMultiTeamIdentityPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("network_control_change_policy") {
                    return .networkControlChangePolicy(try Dropbox.TeamLogEventTypeNetworkControlChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_change_deployment_policy") {
                    return .paperChangeDeploymentPolicy(try Dropbox.TeamLogEventTypePaperChangeDeploymentPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_change_member_link_policy") {
                    return .paperChangeMemberLinkPolicy(try Dropbox.TeamLogEventTypePaperChangeMemberLinkPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_change_member_policy") {
                    return .paperChangeMemberPolicy(try Dropbox.TeamLogEventTypePaperChangeMemberPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_change_policy") { return .paperChangePolicy(try Dropbox.TeamLogEventTypePaperChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_default_folder_policy_changed") {
                    return .paperDefaultFolderPolicyChanged(try Dropbox.TeamLogEventTypePaperDefaultFolderPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_desktop_policy_changed") {
                    return .paperDesktopPolicyChanged(try Dropbox.TeamLogEventTypePaperDesktopPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_enabled_users_group_addition") {
                    return .paperEnabledUsersGroupAddition(try Dropbox.TeamLogEventTypePaperEnabledUsersGroupAddition.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_enabled_users_group_removal") {
                    return .paperEnabledUsersGroupRemoval(try Dropbox.TeamLogEventTypePaperEnabledUsersGroupRemoval.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_offline_mode_policy_changed") {
                    return .paperOfflineModePolicyChanged(try Dropbox.TeamLogEventTypePaperOfflineModePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("passkey_login_policy_changed") {
                    return .passkeyLoginPolicyChanged(try Dropbox.TeamLogEventTypePasskeyLoginPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("password_strength_requirements_change_policy") {
                    return .passwordStrengthRequirementsChangePolicy(try Dropbox.TeamLogEventTypePasswordStrengthRequirementsChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("permanent_delete_change_policy") {
                    return .permanentDeleteChangePolicy(try Dropbox.TeamLogEventTypePermanentDeleteChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("previews_ai_policy_changed") {
                    return .previewsAiPolicyChanged(try Dropbox.TeamLogEventTypePreviewsAiPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_adding_people_policy_changed") {
                    return .replayAddingPeoplePolicyChanged(try Dropbox.TeamLogEventTypeReplayAddingPeoplePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_sharing_policy_changed") {
                    return .replaySharingPolicyChanged(try Dropbox.TeamLogEventTypeReplaySharingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("reseller_support_change_policy") {
                    return .resellerSupportChangePolicy(try Dropbox.TeamLogEventTypeResellerSupportChangePolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("rewind_policy_changed") { return .rewindPolicyChanged(try Dropbox.TeamLogEventTypeRewindPolicyChanged.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("send_and_track_policy_changed") {
                    return .sendAndTrackPolicyChanged(try Dropbox.TeamLogEventTypeSendAndTrackPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_external_sharing_policy_changed") {
                    return .sendExternalSharingPolicyChanged(try Dropbox.TeamLogEventTypeSendExternalSharingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_for_signature_policy_changed") {
                    return .sendForSignaturePolicyChanged(try Dropbox.TeamLogEventTypeSendForSignaturePolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_default_permissions_policy_changed") {
                    return .sharedLinkDefaultPermissionsPolicyChanged(try Dropbox.TeamLogEventTypeSharedLinkDefaultPermissionsPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_folder_join_policy") {
                    return .sharingChangeFolderJoinPolicy(try Dropbox.TeamLogEventTypeSharingChangeFolderJoinPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_link_allow_change_expiration_policy") {
                    return .sharingChangeLinkAllowChangeExpirationPolicy(try Dropbox.TeamLogEventTypeSharingChangeLinkAllowChangeExpirationPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_link_default_expiration_policy") {
                    return .sharingChangeLinkDefaultExpirationPolicy(try Dropbox.TeamLogEventTypeSharingChangeLinkDefaultExpirationPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_link_enforce_password_policy") {
                    return .sharingChangeLinkEnforcePasswordPolicy(try Dropbox.TeamLogEventTypeSharingChangeLinkEnforcePasswordPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_link_policy") {
                    return .sharingChangeLinkPolicy(try Dropbox.TeamLogEventTypeSharingChangeLinkPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_member_policy") {
                    return .sharingChangeMemberPolicy(try Dropbox.TeamLogEventTypeSharingChangeMemberPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_change_download_policy") {
                    return .showcaseChangeDownloadPolicy(try Dropbox.TeamLogEventTypeShowcaseChangeDownloadPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_change_enabled_policy") {
                    return .showcaseChangeEnabledPolicy(try Dropbox.TeamLogEventTypeShowcaseChangeEnabledPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_change_external_sharing_policy") {
                    return .showcaseChangeExternalSharingPolicy(try Dropbox.TeamLogEventTypeShowcaseChangeExternalSharingPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_external_sharing_policy_changed") {
                    return .signExternalSharingPolicyChanged(try Dropbox.TeamLogEventTypeSignExternalSharingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_template_creation_permission_changed") {
                    return .signTemplateCreationPermissionChanged(try Dropbox.TeamLogEventTypeSignTemplateCreationPermissionChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("smarter_smart_sync_policy_changed") {
                    return .smarterSmartSyncPolicyChanged(try Dropbox.TeamLogEventTypeSmarterSmartSyncPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("smart_sync_change_policy") { return .smartSyncChangePolicy(try Dropbox.TeamLogEventTypeSmartSyncChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("smart_sync_not_opt_out") { return .smartSyncNotOptOut(try Dropbox.TeamLogEventTypeSmartSyncNotOptOut.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("smart_sync_opt_out") { return .smartSyncOptOut(try Dropbox.TeamLogEventTypeSmartSyncOptOut.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_change_policy") { return .ssoChangePolicy(try Dropbox.TeamLogEventTypeSsoChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("stack_cross_team_access_policy_changed") {
                    return .stackCrossTeamAccessPolicyChanged(try Dropbox.TeamLogEventTypeStackCrossTeamAccessPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_branding_policy_changed") {
                    return .teamBrandingPolicyChanged(try Dropbox.TeamLogEventTypeTeamBrandingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_extensions_policy_changed") {
                    return .teamExtensionsPolicyChanged(try Dropbox.TeamLogEventTypeTeamExtensionsPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_external_sharing_controls_activation_state_changed") {
                    return .teamExternalSharingControlsActivationStateChanged(try Dropbox.TeamLogEventTypeTeamExternalSharingControlsActivationStateChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_external_sharing_controls_recipient_lists_changed") {
                    return .teamExternalSharingControlsRecipientListsChanged(try Dropbox.TeamLogEventTypeTeamExternalSharingControlsRecipientListsChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_member_storage_request_policy_changed") {
                    return .teamMemberStorageRequestPolicyChanged(try Dropbox.TeamLogEventTypeTeamMemberStorageRequestPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_selective_sync_policy_changed") {
                    return .teamSelectiveSyncPolicyChanged(try Dropbox.TeamLogEventTypeTeamSelectiveSyncPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_sharing_whitelist_subjects_changed") {
                    return .teamSharingWhitelistSubjectsChanged(try Dropbox.TeamLogEventTypeTeamSharingWhitelistSubjectsChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("tfa_add_exception") { return .tfaAddException(try Dropbox.TeamLogEventTypeTfaAddException.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_change_policy") { return .tfaChangePolicy(try Dropbox.TeamLogEventTypeTfaChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_remove_exception") { return .tfaRemoveException(try Dropbox.TeamLogEventTypeTfaRemoveException.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("top_level_content_policy_changed") {
                    return .topLevelContentPolicyChanged(try Dropbox.TeamLogEventTypeTopLevelContentPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("two_account_change_policy") { return .twoAccountChangePolicy(try Dropbox.TeamLogEventTypeTwoAccountChangePolicy.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("viewer_info_policy_changed") {
                    return .viewerInfoPolicyChanged(try Dropbox.TeamLogEventTypeViewerInfoPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("watermarking_policy_changed") {
                    return .watermarkingPolicyChanged(try Dropbox.TeamLogEventTypeWatermarkingPolicyChanged.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("web_sessions_change_active_session_limit") {
                    return .webSessionsChangeActiveSessionLimit(try Dropbox.TeamLogEventTypeWebSessionsChangeActiveSessionLimit.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("web_sessions_change_fixed_length_policy") {
                    return .webSessionsChangeFixedLengthPolicy(try Dropbox.TeamLogEventTypeWebSessionsChangeFixedLengthPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("web_sessions_change_idle_length_policy") {
                    return .webSessionsChangeIdleLengthPolicy(try Dropbox.TeamLogEventTypeWebSessionsChangeIdleLengthPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("data_residency_migration_request_successful") {
                    return .dataResidencyMigrationRequestSuccessful(try Dropbox.TeamLogEventTypeDataResidencyMigrationRequestSuccessful.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("data_residency_migration_request_unsuccessful") {
                    return .dataResidencyMigrationRequestUnsuccessful(try Dropbox.TeamLogEventTypeDataResidencyMigrationRequestUnsuccessful.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_from") { return .teamMergeFrom(try Dropbox.TeamLogEventTypeTeamMergeFrom.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_merge_to") { return .teamMergeTo(try Dropbox.TeamLogEventTypeTeamMergeTo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_profile_add_background") {
                    return .teamProfileAddBackground(try Dropbox.TeamLogEventTypeTeamProfileAddBackground.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_add_logo") { return .teamProfileAddLogo(try Dropbox.TeamLogEventTypeTeamProfileAddLogo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_profile_change_background") {
                    return .teamProfileChangeBackground(try Dropbox.TeamLogEventTypeTeamProfileChangeBackground.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_change_default_language") {
                    return .teamProfileChangeDefaultLanguage(try Dropbox.TeamLogEventTypeTeamProfileChangeDefaultLanguage.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_change_logo") { return .teamProfileChangeLogo(try Dropbox.TeamLogEventTypeTeamProfileChangeLogo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_profile_change_name") { return .teamProfileChangeName(try Dropbox.TeamLogEventTypeTeamProfileChangeName.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_profile_remove_background") {
                    return .teamProfileRemoveBackground(try Dropbox.TeamLogEventTypeTeamProfileRemoveBackground.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_remove_logo") { return .teamProfileRemoveLogo(try Dropbox.TeamLogEventTypeTeamProfileRemoveLogo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("passkey_add") { return .passkeyAdd(try Dropbox.TeamLogEventTypePasskeyAdd.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("passkey_remove") { return .passkeyRemove(try Dropbox.TeamLogEventTypePasskeyRemove.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_add_backup_phone") { return .tfaAddBackupPhone(try Dropbox.TeamLogEventTypeTfaAddBackupPhone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_add_security_key") { return .tfaAddSecurityKey(try Dropbox.TeamLogEventTypeTfaAddSecurityKey.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_change_backup_phone") { return .tfaChangeBackupPhone(try Dropbox.TeamLogEventTypeTfaChangeBackupPhone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_change_status") { return .tfaChangeStatus(try Dropbox.TeamLogEventTypeTfaChangeStatus.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_remove_backup_phone") { return .tfaRemoveBackupPhone(try Dropbox.TeamLogEventTypeTfaRemoveBackupPhone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_remove_security_key") { return .tfaRemoveSecurityKey(try Dropbox.TeamLogEventTypeTfaRemoveSecurityKey.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_reset") { return .tfaReset(try Dropbox.TeamLogEventTypeTfaReset.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("changed_enterprise_admin_role") {
                    return .changedEnterpriseAdminRole(try Dropbox.TeamLogEventTypeChangedEnterpriseAdminRole.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("changed_enterprise_connected_team_status") {
                    return .changedEnterpriseConnectedTeamStatus(try Dropbox.TeamLogEventTypeChangedEnterpriseConnectedTeamStatus.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ended_enterprise_admin_session") {
                    return .endedEnterpriseAdminSession(try Dropbox.TeamLogEventTypeEndedEnterpriseAdminSession.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ended_enterprise_admin_session_deprecated") {
                    return .endedEnterpriseAdminSessionDeprecated(try Dropbox.TeamLogEventTypeEndedEnterpriseAdminSessionDeprecated.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("enterprise_settings_locking") {
                    return .enterpriseSettingsLocking(try Dropbox.TeamLogEventTypeEnterpriseSettingsLocking.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("guest_admin_change_status") { return .guestAdminChangeStatus(try Dropbox.TeamLogEventTypeGuestAdminChangeStatus.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("started_enterprise_admin_session") {
                    return .startedEnterpriseAdminSession(try Dropbox.TeamLogEventTypeStartedEnterpriseAdminSession.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_accepted") {
                    return .teamMergeRequestAccepted(try Dropbox.TeamLogEventTypeTeamMergeRequestAccepted.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_accepted_shown_to_primary_team") {
                    return .teamMergeRequestAcceptedShownToPrimaryTeam(try Dropbox.TeamLogEventTypeTeamMergeRequestAcceptedShownToPrimaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_accepted_shown_to_secondary_team") {
                    return .teamMergeRequestAcceptedShownToSecondaryTeam(try Dropbox.TeamLogEventTypeTeamMergeRequestAcceptedShownToSecondaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_auto_canceled") {
                    return .teamMergeRequestAutoCanceled(try Dropbox.TeamLogEventTypeTeamMergeRequestAutoCanceled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_canceled") {
                    return .teamMergeRequestCanceled(try Dropbox.TeamLogEventTypeTeamMergeRequestCanceled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_canceled_shown_to_primary_team") {
                    return .teamMergeRequestCanceledShownToPrimaryTeam(try Dropbox.TeamLogEventTypeTeamMergeRequestCanceledShownToPrimaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_canceled_shown_to_secondary_team") {
                    return .teamMergeRequestCanceledShownToSecondaryTeam(try Dropbox.TeamLogEventTypeTeamMergeRequestCanceledShownToSecondaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_expired") {
                    return .teamMergeRequestExpired(try Dropbox.TeamLogEventTypeTeamMergeRequestExpired.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_expired_shown_to_primary_team") {
                    return .teamMergeRequestExpiredShownToPrimaryTeam(try Dropbox.TeamLogEventTypeTeamMergeRequestExpiredShownToPrimaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_expired_shown_to_secondary_team") {
                    return .teamMergeRequestExpiredShownToSecondaryTeam(try Dropbox.TeamLogEventTypeTeamMergeRequestExpiredShownToSecondaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_rejected_shown_to_primary_team") {
                    return .teamMergeRequestRejectedShownToPrimaryTeam(try Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToPrimaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_rejected_shown_to_secondary_team") {
                    return .teamMergeRequestRejectedShownToSecondaryTeam(try Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToSecondaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_reminder") {
                    return .teamMergeRequestReminder(try Dropbox.TeamLogEventTypeTeamMergeRequestReminder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_reminder_shown_to_primary_team") {
                    return .teamMergeRequestReminderShownToPrimaryTeam(try Dropbox.TeamLogEventTypeTeamMergeRequestReminderShownToPrimaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_reminder_shown_to_secondary_team") {
                    return .teamMergeRequestReminderShownToSecondaryTeam(try Dropbox.TeamLogEventTypeTeamMergeRequestReminderShownToSecondaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_revoked") {
                    return .teamMergeRequestRevoked(try Dropbox.TeamLogEventTypeTeamMergeRequestRevoked.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_sent_shown_to_primary_team") {
                    return .teamMergeRequestSentShownToPrimaryTeam(try Dropbox.TeamLogEventTypeTeamMergeRequestSentShownToPrimaryTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_sent_shown_to_secondary_team") {
                    return .teamMergeRequestSentShownToSecondaryTeam(try Dropbox.TeamLogEventTypeTeamMergeRequestSentShownToSecondaryTeam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                if case .other(let value) = value { return value }
                switch value {
                case .adminAlertingAlertStateChanged(let value): return try Dropbox.TeamLogEventTypeAdminAlertingAlertStateChanged.coder.json(value)
                case .adminAlertingChangedAlertConfig(let value): return try Dropbox.TeamLogEventTypeAdminAlertingChangedAlertConfig.coder.json(value)
                case .adminAlertingTriggeredAlert(let value): return try Dropbox.TeamLogEventTypeAdminAlertingTriggeredAlert.coder.json(value)
                case .ransomwareRestoreProcessCompleted(let value): return try Dropbox.TeamLogEventTypeRansomwareRestoreProcessCompleted.coder.json(value)
                case .ransomwareRestoreProcessStarted(let value): return try Dropbox.TeamLogEventTypeRansomwareRestoreProcessStarted.coder.json(value)
                case .appBlockedByPermissions(let value): return try Dropbox.TeamLogEventTypeAppBlockedByPermissions.coder.json(value)
                case .appLinkTeam(let value): return try Dropbox.TeamLogEventTypeAppLinkTeam.coder.json(value)
                case .appLinkUser(let value): return try Dropbox.TeamLogEventTypeAppLinkUser.coder.json(value)
                case .appUnlinkTeam(let value): return try Dropbox.TeamLogEventTypeAppUnlinkTeam.coder.json(value)
                case .appUnlinkUser(let value): return try Dropbox.TeamLogEventTypeAppUnlinkUser.coder.json(value)
                case .integrationConnected(let value): return try Dropbox.TeamLogEventTypeIntegrationConnected.coder.json(value)
                case .integrationDisconnected(let value): return try Dropbox.TeamLogEventTypeIntegrationDisconnected.coder.json(value)
                case .fileAddComment(let value): return try Dropbox.TeamLogEventTypeFileAddComment.coder.json(value)
                case .fileChangeCommentSubscription(let value): return try Dropbox.TeamLogEventTypeFileChangeCommentSubscription.coder.json(value)
                case .fileDeleteComment(let value): return try Dropbox.TeamLogEventTypeFileDeleteComment.coder.json(value)
                case .fileEditComment(let value): return try Dropbox.TeamLogEventTypeFileEditComment.coder.json(value)
                case .fileLikeComment(let value): return try Dropbox.TeamLogEventTypeFileLikeComment.coder.json(value)
                case .fileResolveComment(let value): return try Dropbox.TeamLogEventTypeFileResolveComment.coder.json(value)
                case .fileUnlikeComment(let value): return try Dropbox.TeamLogEventTypeFileUnlikeComment.coder.json(value)
                case .fileUnresolveComment(let value): return try Dropbox.TeamLogEventTypeFileUnresolveComment.coder.json(value)
                case .dashAddedCommentToStack(let value): return try Dropbox.TeamLogEventTypeDashAddedCommentToStack.coder.json(value)
                case .dashAddedConnector(let value): return try Dropbox.TeamLogEventTypeDashAddedConnector.coder.json(value)
                case .dashAddedLinkToStack(let value): return try Dropbox.TeamLogEventTypeDashAddedLinkToStack.coder.json(value)
                case .dashAddedTeamEmailDomainAllowlist(let value): return try Dropbox.TeamLogEventTypeDashAddedTeamEmailDomainAllowlist.coder.json(value)
                case .dashAdminAddedOrgWideConnector(let value): return try Dropbox.TeamLogEventTypeDashAdminAddedOrgWideConnector.coder.json(value)
                case .dashAdminDisabledConnector(let value): return try Dropbox.TeamLogEventTypeDashAdminDisabledConnector.coder.json(value)
                case .dashAdminEnabledConnector(let value): return try Dropbox.TeamLogEventTypeDashAdminEnabledConnector.coder.json(value)
                case .dashAdminRemovedOrgWideConnector(let value): return try Dropbox.TeamLogEventTypeDashAdminRemovedOrgWideConnector.coder.json(value)
                case .dashArchivedStack(let value): return try Dropbox.TeamLogEventTypeDashArchivedStack.coder.json(value)
                case .dashChangedAudienceOfSharedLinkToStack(let value): return try Dropbox.TeamLogEventTypeDashChangedAudienceOfSharedLinkToStack.coder.json(value)
                case .dashClonedStack(let value): return try Dropbox.TeamLogEventTypeDashClonedStack.coder.json(value)
                case .dashConnectorToolsCall(let value): return try Dropbox.TeamLogEventTypeDashConnectorToolsCall.coder.json(value)
                case .dashCreatedStack(let value): return try Dropbox.TeamLogEventTypeDashCreatedStack.coder.json(value)
                case .dashDeletedCommentFromStack(let value): return try Dropbox.TeamLogEventTypeDashDeletedCommentFromStack.coder.json(value)
                case .dashDeletedStack(let value): return try Dropbox.TeamLogEventTypeDashDeletedStack.coder.json(value)
                case .dashEditedCommentInStack(let value): return try Dropbox.TeamLogEventTypeDashEditedCommentInStack.coder.json(value)
                case .dashExternalUserOpenedStack(let value): return try Dropbox.TeamLogEventTypeDashExternalUserOpenedStack.coder.json(value)
                case .dashFirstLaunchedDesktop(let value): return try Dropbox.TeamLogEventTypeDashFirstLaunchedDesktop.coder.json(value)
                case .dashFirstLaunchedExtension(let value): return try Dropbox.TeamLogEventTypeDashFirstLaunchedExtension.coder.json(value)
                case .dashFirstLaunchedWebStartPage(let value): return try Dropbox.TeamLogEventTypeDashFirstLaunchedWebStartPage.coder.json(value)
                case .dashOpenedSharedLinkToStack(let value): return try Dropbox.TeamLogEventTypeDashOpenedSharedLinkToStack.coder.json(value)
                case .dashOpenedStack(let value): return try Dropbox.TeamLogEventTypeDashOpenedStack.coder.json(value)
                case .dashPreviewOptOutStatusChanged(let value): return try Dropbox.TeamLogEventTypeDashPreviewOptOutStatusChanged.coder.json(value)
                case .dashRemovedConnector(let value): return try Dropbox.TeamLogEventTypeDashRemovedConnector.coder.json(value)
                case .dashRemovedLinkFromStack(let value): return try Dropbox.TeamLogEventTypeDashRemovedLinkFromStack.coder.json(value)
                case .dashRemovedSharedLinkToStack(let value): return try Dropbox.TeamLogEventTypeDashRemovedSharedLinkToStack.coder.json(value)
                case .dashRemovedTeamEmailDomainAllowlist(let value): return try Dropbox.TeamLogEventTypeDashRemovedTeamEmailDomainAllowlist.coder.json(value)
                case .dashRenamedStack(let value): return try Dropbox.TeamLogEventTypeDashRenamedStack.coder.json(value)
                case .dashSharedLinkToStack(let value): return try Dropbox.TeamLogEventTypeDashSharedLinkToStack.coder.json(value)
                case .dashUnarchivedStack(let value): return try Dropbox.TeamLogEventTypeDashUnarchivedStack.coder.json(value)
                case .dashViewedCompanyStack(let value): return try Dropbox.TeamLogEventTypeDashViewedCompanyStack.coder.json(value)
                case .dashViewedExternalAiActivityReport(let value): return try Dropbox.TeamLogEventTypeDashViewedExternalAiActivityReport.coder.json(value)
                case .governancePolicyAddFolders(let value): return try Dropbox.TeamLogEventTypeGovernancePolicyAddFolders.coder.json(value)
                case .governancePolicyAddFolderFailed(let value): return try Dropbox.TeamLogEventTypeGovernancePolicyAddFolderFailed.coder.json(value)
                case .governancePolicyContentDisposed(let value): return try Dropbox.TeamLogEventTypeGovernancePolicyContentDisposed.coder.json(value)
                case .governancePolicyCreate(let value): return try Dropbox.TeamLogEventTypeGovernancePolicyCreate.coder.json(value)
                case .governancePolicyDelete(let value): return try Dropbox.TeamLogEventTypeGovernancePolicyDelete.coder.json(value)
                case .governancePolicyEditDetails(let value): return try Dropbox.TeamLogEventTypeGovernancePolicyEditDetails.coder.json(value)
                case .governancePolicyEditDuration(let value): return try Dropbox.TeamLogEventTypeGovernancePolicyEditDuration.coder.json(value)
                case .governancePolicyExportCreated(let value): return try Dropbox.TeamLogEventTypeGovernancePolicyExportCreated.coder.json(value)
                case .governancePolicyExportRemoved(let value): return try Dropbox.TeamLogEventTypeGovernancePolicyExportRemoved.coder.json(value)
                case .governancePolicyRemoveFolders(let value): return try Dropbox.TeamLogEventTypeGovernancePolicyRemoveFolders.coder.json(value)
                case .governancePolicyReportCreated(let value): return try Dropbox.TeamLogEventTypeGovernancePolicyReportCreated.coder.json(value)
                case .governancePolicyZipPartDownloaded(let value): return try Dropbox.TeamLogEventTypeGovernancePolicyZipPartDownloaded.coder.json(value)
                case .legalHoldsActivateAHold(let value): return try Dropbox.TeamLogEventTypeLegalHoldsActivateAHold.coder.json(value)
                case .legalHoldsAddMembers(let value): return try Dropbox.TeamLogEventTypeLegalHoldsAddMembers.coder.json(value)
                case .legalHoldsChangeHoldDetails(let value): return try Dropbox.TeamLogEventTypeLegalHoldsChangeHoldDetails.coder.json(value)
                case .legalHoldsChangeHoldName(let value): return try Dropbox.TeamLogEventTypeLegalHoldsChangeHoldName.coder.json(value)
                case .legalHoldsExportAHold(let value): return try Dropbox.TeamLogEventTypeLegalHoldsExportAHold.coder.json(value)
                case .legalHoldsExportCancelled(let value): return try Dropbox.TeamLogEventTypeLegalHoldsExportCancelled.coder.json(value)
                case .legalHoldsExportDownloaded(let value): return try Dropbox.TeamLogEventTypeLegalHoldsExportDownloaded.coder.json(value)
                case .legalHoldsExportRemoved(let value): return try Dropbox.TeamLogEventTypeLegalHoldsExportRemoved.coder.json(value)
                case .legalHoldsReleaseAHold(let value): return try Dropbox.TeamLogEventTypeLegalHoldsReleaseAHold.coder.json(value)
                case .legalHoldsRemoveMembers(let value): return try Dropbox.TeamLogEventTypeLegalHoldsRemoveMembers.coder.json(value)
                case .legalHoldsReportAHold(let value): return try Dropbox.TeamLogEventTypeLegalHoldsReportAHold.coder.json(value)
                case .deviceChangeIpDesktop(let value): return try Dropbox.TeamLogEventTypeDeviceChangeIpDesktop.coder.json(value)
                case .deviceChangeIpMobile(let value): return try Dropbox.TeamLogEventTypeDeviceChangeIpMobile.coder.json(value)
                case .deviceChangeIpWeb(let value): return try Dropbox.TeamLogEventTypeDeviceChangeIpWeb.coder.json(value)
                case .deviceDeleteOnUnlinkFail(let value): return try Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkFail.coder.json(value)
                case .deviceDeleteOnUnlinkSuccess(let value): return try Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkSuccess.coder.json(value)
                case .deviceLinkFail(let value): return try Dropbox.TeamLogEventTypeDeviceLinkFail.coder.json(value)
                case .deviceLinkSuccess(let value): return try Dropbox.TeamLogEventTypeDeviceLinkSuccess.coder.json(value)
                case .deviceManagementDisabled(let value): return try Dropbox.TeamLogEventTypeDeviceManagementDisabled.coder.json(value)
                case .deviceManagementEnabled(let value): return try Dropbox.TeamLogEventTypeDeviceManagementEnabled.coder.json(value)
                case .deviceSyncBackupStatusChanged(let value): return try Dropbox.TeamLogEventTypeDeviceSyncBackupStatusChanged.coder.json(value)
                case .deviceUnlink(let value): return try Dropbox.TeamLogEventTypeDeviceUnlink.coder.json(value)
                case .dropboxPasswordsExported(let value): return try Dropbox.TeamLogEventTypeDropboxPasswordsExported.coder.json(value)
                case .dropboxPasswordsNewDeviceEnrolled(let value): return try Dropbox.TeamLogEventTypeDropboxPasswordsNewDeviceEnrolled.coder.json(value)
                case .emmRefreshAuthToken(let value): return try Dropbox.TeamLogEventTypeEmmRefreshAuthToken.coder.json(value)
                case .externalDriveBackupEligibilityStatusChecked(let value): return try Dropbox.TeamLogEventTypeExternalDriveBackupEligibilityStatusChecked.coder.json(value)
                case .externalDriveBackupStatusChanged(let value): return try Dropbox.TeamLogEventTypeExternalDriveBackupStatusChanged.coder.json(value)
                case .accountCaptureChangeAvailability(let value): return try Dropbox.TeamLogEventTypeAccountCaptureChangeAvailability.coder.json(value)
                case .accountCaptureMigrateAccount(let value): return try Dropbox.TeamLogEventTypeAccountCaptureMigrateAccount.coder.json(value)
                case .accountCaptureNotificationEmailsSent(let value): return try Dropbox.TeamLogEventTypeAccountCaptureNotificationEmailsSent.coder.json(value)
                case .accountCaptureRelinquishAccount(let value): return try Dropbox.TeamLogEventTypeAccountCaptureRelinquishAccount.coder.json(value)
                case .disabledDomainInvites(let value): return try Dropbox.TeamLogEventTypeDisabledDomainInvites.coder.json(value)
                case .domainInvitesApproveRequestToJoinTeam(let value): return try Dropbox.TeamLogEventTypeDomainInvitesApproveRequestToJoinTeam.coder.json(value)
                case .domainInvitesDeclineRequestToJoinTeam(let value): return try Dropbox.TeamLogEventTypeDomainInvitesDeclineRequestToJoinTeam.coder.json(value)
                case .domainInvitesEmailExistingUsers(let value): return try Dropbox.TeamLogEventTypeDomainInvitesEmailExistingUsers.coder.json(value)
                case .domainInvitesRequestToJoinTeam(let value): return try Dropbox.TeamLogEventTypeDomainInvitesRequestToJoinTeam.coder.json(value)
                default: break
                }
                switch value {
                case .domainInvitesSetInviteNewUserPrefToNo(let value): return try Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToNo.coder.json(value)
                case .domainInvitesSetInviteNewUserPrefToYes(let value): return try Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToYes.coder.json(value)
                case .domainVerificationAddDomainFail(let value): return try Dropbox.TeamLogEventTypeDomainVerificationAddDomainFail.coder.json(value)
                case .domainVerificationAddDomainSuccess(let value): return try Dropbox.TeamLogEventTypeDomainVerificationAddDomainSuccess.coder.json(value)
                case .domainVerificationRemoveDomain(let value): return try Dropbox.TeamLogEventTypeDomainVerificationRemoveDomain.coder.json(value)
                case .enabledDomainInvites(let value): return try Dropbox.TeamLogEventTypeEnabledDomainInvites.coder.json(value)
                case .encryptedFolderCancelTeamKeyRotation(let value): return try Dropbox.TeamLogEventTypeEncryptedFolderCancelTeamKeyRotation.coder.json(value)
                case .encryptedFolderEnrollBackupKey(let value): return try Dropbox.TeamLogEventTypeEncryptedFolderEnrollBackupKey.coder.json(value)
                case .encryptedFolderEnrollClient(let value): return try Dropbox.TeamLogEventTypeEncryptedFolderEnrollClient.coder.json(value)
                case .encryptedFolderEnrollTeam(let value): return try Dropbox.TeamLogEventTypeEncryptedFolderEnrollTeam.coder.json(value)
                case .encryptedFolderFinishTeamUnenrollment(let value): return try Dropbox.TeamLogEventTypeEncryptedFolderFinishTeamUnenrollment.coder.json(value)
                case .encryptedFolderInitTeamKeyRotation(let value): return try Dropbox.TeamLogEventTypeEncryptedFolderInitTeamKeyRotation.coder.json(value)
                case .encryptedFolderInitTeamUnenrollment(let value): return try Dropbox.TeamLogEventTypeEncryptedFolderInitTeamUnenrollment.coder.json(value)
                case .encryptedFolderRemoveBackupKey(let value): return try Dropbox.TeamLogEventTypeEncryptedFolderRemoveBackupKey.coder.json(value)
                case .encryptedFolderRotateTeamKey(let value): return try Dropbox.TeamLogEventTypeEncryptedFolderRotateTeamKey.coder.json(value)
                case .encryptedFolderUnenrollClient(let value): return try Dropbox.TeamLogEventTypeEncryptedFolderUnenrollClient.coder.json(value)
                case .teamEncryptionKeyActivateKey(let value): return try Dropbox.TeamLogEventTypeTeamEncryptionKeyActivateKey.coder.json(value)
                case .teamEncryptionKeyCancelKeyDeletion(let value): return try Dropbox.TeamLogEventTypeTeamEncryptionKeyCancelKeyDeletion.coder.json(value)
                case .teamEncryptionKeyCreateKey(let value): return try Dropbox.TeamLogEventTypeTeamEncryptionKeyCreateKey.coder.json(value)
                case .teamEncryptionKeyDeactivateKey(let value): return try Dropbox.TeamLogEventTypeTeamEncryptionKeyDeactivateKey.coder.json(value)
                case .teamEncryptionKeyDeleteKey(let value): return try Dropbox.TeamLogEventTypeTeamEncryptionKeyDeleteKey.coder.json(value)
                case .teamEncryptionKeyDisableKey(let value): return try Dropbox.TeamLogEventTypeTeamEncryptionKeyDisableKey.coder.json(value)
                case .teamEncryptionKeyEnableKey(let value): return try Dropbox.TeamLogEventTypeTeamEncryptionKeyEnableKey.coder.json(value)
                case .teamEncryptionKeyRotateKey(let value): return try Dropbox.TeamLogEventTypeTeamEncryptionKeyRotateKey.coder.json(value)
                case .teamEncryptionKeyScheduleKeyDeletion(let value): return try Dropbox.TeamLogEventTypeTeamEncryptionKeyScheduleKeyDeletion.coder.json(value)
                case .applyNamingConvention(let value): return try Dropbox.TeamLogEventTypeApplyNamingConvention.coder.json(value)
                case .createFolder(let value): return try Dropbox.TeamLogEventTypeCreateFolder.coder.json(value)
                case .fileAdd(let value): return try Dropbox.TeamLogEventTypeFileAdd.coder.json(value)
                case .fileAddFromAutomation(let value): return try Dropbox.TeamLogEventTypeFileAddFromAutomation.coder.json(value)
                case .fileCopy(let value): return try Dropbox.TeamLogEventTypeFileCopy.coder.json(value)
                case .fileDelete(let value): return try Dropbox.TeamLogEventTypeFileDelete.coder.json(value)
                case .fileDownload(let value): return try Dropbox.TeamLogEventTypeFileDownload.coder.json(value)
                case .fileEdit(let value): return try Dropbox.TeamLogEventTypeFileEdit.coder.json(value)
                case .fileGetCopyReference(let value): return try Dropbox.TeamLogEventTypeFileGetCopyReference.coder.json(value)
                case .fileLockingLockStatusChanged(let value): return try Dropbox.TeamLogEventTypeFileLockingLockStatusChanged.coder.json(value)
                case .fileMove(let value): return try Dropbox.TeamLogEventTypeFileMove.coder.json(value)
                case .filePermanentlyDelete(let value): return try Dropbox.TeamLogEventTypeFilePermanentlyDelete.coder.json(value)
                case .filePreview(let value): return try Dropbox.TeamLogEventTypeFilePreview.coder.json(value)
                case .fileRename(let value): return try Dropbox.TeamLogEventTypeFileRename.coder.json(value)
                case .fileRestore(let value): return try Dropbox.TeamLogEventTypeFileRestore.coder.json(value)
                case .fileRevert(let value): return try Dropbox.TeamLogEventTypeFileRevert.coder.json(value)
                case .fileRollbackChanges(let value): return try Dropbox.TeamLogEventTypeFileRollbackChanges.coder.json(value)
                case .fileSaveCopyReference(let value): return try Dropbox.TeamLogEventTypeFileSaveCopyReference.coder.json(value)
                case .folderOverviewDescriptionChanged(let value): return try Dropbox.TeamLogEventTypeFolderOverviewDescriptionChanged.coder.json(value)
                case .folderOverviewItemPinned(let value): return try Dropbox.TeamLogEventTypeFolderOverviewItemPinned.coder.json(value)
                case .folderOverviewItemUnpinned(let value): return try Dropbox.TeamLogEventTypeFolderOverviewItemUnpinned.coder.json(value)
                case .mediaHubFileDownloaded(let value): return try Dropbox.TeamLogEventTypeMediaHubFileDownloaded.coder.json(value)
                case .objectLabelAdded(let value): return try Dropbox.TeamLogEventTypeObjectLabelAdded.coder.json(value)
                case .objectLabelRemoved(let value): return try Dropbox.TeamLogEventTypeObjectLabelRemoved.coder.json(value)
                case .objectLabelUpdatedValue(let value): return try Dropbox.TeamLogEventTypeObjectLabelUpdatedValue.coder.json(value)
                case .organizeFolderWithTidy(let value): return try Dropbox.TeamLogEventTypeOrganizeFolderWithTidy.coder.json(value)
                case .replayFileDelete(let value): return try Dropbox.TeamLogEventTypeReplayFileDelete.coder.json(value)
                case .replayFileDownloaded(let value): return try Dropbox.TeamLogEventTypeReplayFileDownloaded.coder.json(value)
                case .replayTeamProjectCreated(let value): return try Dropbox.TeamLogEventTypeReplayTeamProjectCreated.coder.json(value)
                case .rewindFolder(let value): return try Dropbox.TeamLogEventTypeRewindFolder.coder.json(value)
                case .undoNamingConvention(let value): return try Dropbox.TeamLogEventTypeUndoNamingConvention.coder.json(value)
                case .undoOrganizeFolderWithTidy(let value): return try Dropbox.TeamLogEventTypeUndoOrganizeFolderWithTidy.coder.json(value)
                case .userTagsAdded(let value): return try Dropbox.TeamLogEventTypeUserTagsAdded.coder.json(value)
                case .userTagsRemoved(let value): return try Dropbox.TeamLogEventTypeUserTagsRemoved.coder.json(value)
                case .emailIngestReceiveFile(let value): return try Dropbox.TeamLogEventTypeEmailIngestReceiveFile.coder.json(value)
                case .fileRequestAutoClose(let value): return try Dropbox.TeamLogEventTypeFileRequestAutoClose.coder.json(value)
                case .fileRequestChange(let value): return try Dropbox.TeamLogEventTypeFileRequestChange.coder.json(value)
                case .fileRequestClose(let value): return try Dropbox.TeamLogEventTypeFileRequestClose.coder.json(value)
                case .fileRequestCreate(let value): return try Dropbox.TeamLogEventTypeFileRequestCreate.coder.json(value)
                case .fileRequestDelete(let value): return try Dropbox.TeamLogEventTypeFileRequestDelete.coder.json(value)
                case .fileRequestReceiveFile(let value): return try Dropbox.TeamLogEventTypeFileRequestReceiveFile.coder.json(value)
                case .groupAddExternalId(let value): return try Dropbox.TeamLogEventTypeGroupAddExternalId.coder.json(value)
                case .groupAddMember(let value): return try Dropbox.TeamLogEventTypeGroupAddMember.coder.json(value)
                case .groupChangeExternalId(let value): return try Dropbox.TeamLogEventTypeGroupChangeExternalId.coder.json(value)
                case .groupChangeManagementType(let value): return try Dropbox.TeamLogEventTypeGroupChangeManagementType.coder.json(value)
                case .groupChangeMemberRole(let value): return try Dropbox.TeamLogEventTypeGroupChangeMemberRole.coder.json(value)
                case .groupCreate(let value): return try Dropbox.TeamLogEventTypeGroupCreate.coder.json(value)
                case .groupDelete(let value): return try Dropbox.TeamLogEventTypeGroupDelete.coder.json(value)
                case .groupDescriptionUpdated(let value): return try Dropbox.TeamLogEventTypeGroupDescriptionUpdated.coder.json(value)
                case .groupExternalSharingSettingOverrideChanged(let value): return try Dropbox.TeamLogEventTypeGroupExternalSharingSettingOverrideChanged.coder.json(value)
                case .groupJoinPolicyUpdated(let value): return try Dropbox.TeamLogEventTypeGroupJoinPolicyUpdated.coder.json(value)
                case .groupMoved(let value): return try Dropbox.TeamLogEventTypeGroupMoved.coder.json(value)
                case .groupRemoveExternalId(let value): return try Dropbox.TeamLogEventTypeGroupRemoveExternalId.coder.json(value)
                case .groupRemoveMember(let value): return try Dropbox.TeamLogEventTypeGroupRemoveMember.coder.json(value)
                case .groupRename(let value): return try Dropbox.TeamLogEventTypeGroupRename.coder.json(value)
                case .accountLockOrUnlocked(let value): return try Dropbox.TeamLogEventTypeAccountLockOrUnlocked.coder.json(value)
                case .emmError(let value): return try Dropbox.TeamLogEventTypeEmmError.coder.json(value)
                case .guestAdminSignedInViaTrustedTeams(let value): return try Dropbox.TeamLogEventTypeGuestAdminSignedInViaTrustedTeams.coder.json(value)
                case .guestAdminSignedOutViaTrustedTeams(let value): return try Dropbox.TeamLogEventTypeGuestAdminSignedOutViaTrustedTeams.coder.json(value)
                case .loginFail(let value): return try Dropbox.TeamLogEventTypeLoginFail.coder.json(value)
                case .loginSuccess(let value): return try Dropbox.TeamLogEventTypeLoginSuccess.coder.json(value)
                case .logout(let value): return try Dropbox.TeamLogEventTypeLogout.coder.json(value)
                case .resellerSupportSessionEnd(let value): return try Dropbox.TeamLogEventTypeResellerSupportSessionEnd.coder.json(value)
                case .resellerSupportSessionStart(let value): return try Dropbox.TeamLogEventTypeResellerSupportSessionStart.coder.json(value)
                case .signInAsSessionEnd(let value): return try Dropbox.TeamLogEventTypeSignInAsSessionEnd.coder.json(value)
                case .signInAsSessionStart(let value): return try Dropbox.TeamLogEventTypeSignInAsSessionStart.coder.json(value)
                case .ssoError(let value): return try Dropbox.TeamLogEventTypeSsoError.coder.json(value)
                case .addonAssigned(let value): return try Dropbox.TeamLogEventTypeAddonAssigned.coder.json(value)
                case .addonRemoved(let value): return try Dropbox.TeamLogEventTypeAddonRemoved.coder.json(value)
                case .backupAdminInvitationSent(let value): return try Dropbox.TeamLogEventTypeBackupAdminInvitationSent.coder.json(value)
                case .backupInvitationOpened(let value): return try Dropbox.TeamLogEventTypeBackupInvitationOpened.coder.json(value)
                case .createTeamInviteLink(let value): return try Dropbox.TeamLogEventTypeCreateTeamInviteLink.coder.json(value)
                case .deleteTeamInviteLink(let value): return try Dropbox.TeamLogEventTypeDeleteTeamInviteLink.coder.json(value)
                case .memberAddExternalId(let value): return try Dropbox.TeamLogEventTypeMemberAddExternalId.coder.json(value)
                case .memberAddName(let value): return try Dropbox.TeamLogEventTypeMemberAddName.coder.json(value)
                default: break
                }
                switch value {
                case .memberChangeAdminRole(let value): return try Dropbox.TeamLogEventTypeMemberChangeAdminRole.coder.json(value)
                case .memberChangeEmail(let value): return try Dropbox.TeamLogEventTypeMemberChangeEmail.coder.json(value)
                case .memberChangeExternalId(let value): return try Dropbox.TeamLogEventTypeMemberChangeExternalId.coder.json(value)
                case .memberChangeMembershipType(let value): return try Dropbox.TeamLogEventTypeMemberChangeMembershipType.coder.json(value)
                case .memberChangeName(let value): return try Dropbox.TeamLogEventTypeMemberChangeName.coder.json(value)
                case .memberChangeResellerRole(let value): return try Dropbox.TeamLogEventTypeMemberChangeResellerRole.coder.json(value)
                case .memberChangeStatus(let value): return try Dropbox.TeamLogEventTypeMemberChangeStatus.coder.json(value)
                case .memberDeleteManualContacts(let value): return try Dropbox.TeamLogEventTypeMemberDeleteManualContacts.coder.json(value)
                case .memberDeleteProfilePhoto(let value): return try Dropbox.TeamLogEventTypeMemberDeleteProfilePhoto.coder.json(value)
                case .memberFolderContentsAccessed(let value): return try Dropbox.TeamLogEventTypeMemberFolderContentsAccessed.coder.json(value)
                case .memberPermanentlyDeleteAccountContents(let value): return try Dropbox.TeamLogEventTypeMemberPermanentlyDeleteAccountContents.coder.json(value)
                case .memberRemoveExternalId(let value): return try Dropbox.TeamLogEventTypeMemberRemoveExternalId.coder.json(value)
                case .memberSetProfilePhoto(let value): return try Dropbox.TeamLogEventTypeMemberSetProfilePhoto.coder.json(value)
                case .memberSpaceLimitsAddCustomQuota(let value): return try Dropbox.TeamLogEventTypeMemberSpaceLimitsAddCustomQuota.coder.json(value)
                case .memberSpaceLimitsChangeCustomQuota(let value): return try Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeCustomQuota.coder.json(value)
                case .memberSpaceLimitsChangeStatus(let value): return try Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeStatus.coder.json(value)
                case .memberSpaceLimitsRemoveCustomQuota(let value): return try Dropbox.TeamLogEventTypeMemberSpaceLimitsRemoveCustomQuota.coder.json(value)
                case .memberSuggest(let value): return try Dropbox.TeamLogEventTypeMemberSuggest.coder.json(value)
                case .memberTransferAccountContents(let value): return try Dropbox.TeamLogEventTypeMemberTransferAccountContents.coder.json(value)
                case .pendingSecondaryEmailAdded(let value): return try Dropbox.TeamLogEventTypePendingSecondaryEmailAdded.coder.json(value)
                case .productAssignedToMember(let value): return try Dropbox.TeamLogEventTypeProductAssignedToMember.coder.json(value)
                case .productRemovedFromMember(let value): return try Dropbox.TeamLogEventTypeProductRemovedFromMember.coder.json(value)
                case .secondaryEmailDeleted(let value): return try Dropbox.TeamLogEventTypeSecondaryEmailDeleted.coder.json(value)
                case .secondaryEmailVerified(let value): return try Dropbox.TeamLogEventTypeSecondaryEmailVerified.coder.json(value)
                case .secondaryMailsPolicyChanged(let value): return try Dropbox.TeamLogEventTypeSecondaryMailsPolicyChanged.coder.json(value)
                case .binderAddPage(let value): return try Dropbox.TeamLogEventTypeBinderAddPage.coder.json(value)
                case .binderAddSection(let value): return try Dropbox.TeamLogEventTypeBinderAddSection.coder.json(value)
                case .binderRemovePage(let value): return try Dropbox.TeamLogEventTypeBinderRemovePage.coder.json(value)
                case .binderRemoveSection(let value): return try Dropbox.TeamLogEventTypeBinderRemoveSection.coder.json(value)
                case .binderRenamePage(let value): return try Dropbox.TeamLogEventTypeBinderRenamePage.coder.json(value)
                case .binderRenameSection(let value): return try Dropbox.TeamLogEventTypeBinderRenameSection.coder.json(value)
                case .binderReorderPage(let value): return try Dropbox.TeamLogEventTypeBinderReorderPage.coder.json(value)
                case .binderReorderSection(let value): return try Dropbox.TeamLogEventTypeBinderReorderSection.coder.json(value)
                case .paperContentAddMember(let value): return try Dropbox.TeamLogEventTypePaperContentAddMember.coder.json(value)
                case .paperContentAddToFolder(let value): return try Dropbox.TeamLogEventTypePaperContentAddToFolder.coder.json(value)
                case .paperContentArchive(let value): return try Dropbox.TeamLogEventTypePaperContentArchive.coder.json(value)
                case .paperContentCreate(let value): return try Dropbox.TeamLogEventTypePaperContentCreate.coder.json(value)
                case .paperContentPermanentlyDelete(let value): return try Dropbox.TeamLogEventTypePaperContentPermanentlyDelete.coder.json(value)
                case .paperContentRemoveFromFolder(let value): return try Dropbox.TeamLogEventTypePaperContentRemoveFromFolder.coder.json(value)
                case .paperContentRemoveMember(let value): return try Dropbox.TeamLogEventTypePaperContentRemoveMember.coder.json(value)
                case .paperContentRename(let value): return try Dropbox.TeamLogEventTypePaperContentRename.coder.json(value)
                case .paperContentRestore(let value): return try Dropbox.TeamLogEventTypePaperContentRestore.coder.json(value)
                case .paperDocAddComment(let value): return try Dropbox.TeamLogEventTypePaperDocAddComment.coder.json(value)
                case .paperDocChangeMemberRole(let value): return try Dropbox.TeamLogEventTypePaperDocChangeMemberRole.coder.json(value)
                case .paperDocChangeSharingPolicy(let value): return try Dropbox.TeamLogEventTypePaperDocChangeSharingPolicy.coder.json(value)
                case .paperDocChangeSubscription(let value): return try Dropbox.TeamLogEventTypePaperDocChangeSubscription.coder.json(value)
                case .paperDocDeleted(let value): return try Dropbox.TeamLogEventTypePaperDocDeleted.coder.json(value)
                case .paperDocDeleteComment(let value): return try Dropbox.TeamLogEventTypePaperDocDeleteComment.coder.json(value)
                case .paperDocDownload(let value): return try Dropbox.TeamLogEventTypePaperDocDownload.coder.json(value)
                case .paperDocEdit(let value): return try Dropbox.TeamLogEventTypePaperDocEdit.coder.json(value)
                case .paperDocEditComment(let value): return try Dropbox.TeamLogEventTypePaperDocEditComment.coder.json(value)
                case .paperDocFollowed(let value): return try Dropbox.TeamLogEventTypePaperDocFollowed.coder.json(value)
                case .paperDocMention(let value): return try Dropbox.TeamLogEventTypePaperDocMention.coder.json(value)
                case .paperDocOwnershipChanged(let value): return try Dropbox.TeamLogEventTypePaperDocOwnershipChanged.coder.json(value)
                case .paperDocRequestAccess(let value): return try Dropbox.TeamLogEventTypePaperDocRequestAccess.coder.json(value)
                case .paperDocResolveComment(let value): return try Dropbox.TeamLogEventTypePaperDocResolveComment.coder.json(value)
                case .paperDocRevert(let value): return try Dropbox.TeamLogEventTypePaperDocRevert.coder.json(value)
                case .paperDocSlackShare(let value): return try Dropbox.TeamLogEventTypePaperDocSlackShare.coder.json(value)
                case .paperDocTeamInvite(let value): return try Dropbox.TeamLogEventTypePaperDocTeamInvite.coder.json(value)
                case .paperDocTrashed(let value): return try Dropbox.TeamLogEventTypePaperDocTrashed.coder.json(value)
                case .paperDocUnresolveComment(let value): return try Dropbox.TeamLogEventTypePaperDocUnresolveComment.coder.json(value)
                case .paperDocUntrashed(let value): return try Dropbox.TeamLogEventTypePaperDocUntrashed.coder.json(value)
                case .paperDocView(let value): return try Dropbox.TeamLogEventTypePaperDocView.coder.json(value)
                case .paperExternalViewAllow(let value): return try Dropbox.TeamLogEventTypePaperExternalViewAllow.coder.json(value)
                case .paperExternalViewDefaultTeam(let value): return try Dropbox.TeamLogEventTypePaperExternalViewDefaultTeam.coder.json(value)
                case .paperExternalViewForbid(let value): return try Dropbox.TeamLogEventTypePaperExternalViewForbid.coder.json(value)
                case .paperFolderChangeSubscription(let value): return try Dropbox.TeamLogEventTypePaperFolderChangeSubscription.coder.json(value)
                case .paperFolderDeleted(let value): return try Dropbox.TeamLogEventTypePaperFolderDeleted.coder.json(value)
                case .paperFolderFollowed(let value): return try Dropbox.TeamLogEventTypePaperFolderFollowed.coder.json(value)
                case .paperFolderTeamInvite(let value): return try Dropbox.TeamLogEventTypePaperFolderTeamInvite.coder.json(value)
                case .paperPublishedLinkChangePermission(let value): return try Dropbox.TeamLogEventTypePaperPublishedLinkChangePermission.coder.json(value)
                case .paperPublishedLinkCreate(let value): return try Dropbox.TeamLogEventTypePaperPublishedLinkCreate.coder.json(value)
                case .paperPublishedLinkDisabled(let value): return try Dropbox.TeamLogEventTypePaperPublishedLinkDisabled.coder.json(value)
                case .paperPublishedLinkView(let value): return try Dropbox.TeamLogEventTypePaperPublishedLinkView.coder.json(value)
                case .passwordChange(let value): return try Dropbox.TeamLogEventTypePasswordChange.coder.json(value)
                case .passwordReset(let value): return try Dropbox.TeamLogEventTypePasswordReset.coder.json(value)
                case .passwordResetAll(let value): return try Dropbox.TeamLogEventTypePasswordResetAll.coder.json(value)
                case .protectActionAddCollaborator(let value): return try Dropbox.TeamLogEventTypeProtectActionAddCollaborator.coder.json(value)
                case .protectActionAddLink(let value): return try Dropbox.TeamLogEventTypeProtectActionAddLink.coder.json(value)
                case .protectActionDelete(let value): return try Dropbox.TeamLogEventTypeProtectActionDelete.coder.json(value)
                case .protectActionExport(let value): return try Dropbox.TeamLogEventTypeProtectActionExport.coder.json(value)
                case .protectActionRemoveCollaborator(let value): return try Dropbox.TeamLogEventTypeProtectActionRemoveCollaborator.coder.json(value)
                case .protectActionRemoveDomains(let value): return try Dropbox.TeamLogEventTypeProtectActionRemoveDomains.coder.json(value)
                case .protectActionRemoveLink(let value): return try Dropbox.TeamLogEventTypeProtectActionRemoveLink.coder.json(value)
                case .protectActionStopSharing(let value): return try Dropbox.TeamLogEventTypeProtectActionStopSharing.coder.json(value)
                case .protectCustomDataTypeCreated(let value): return try Dropbox.TeamLogEventTypeProtectCustomDataTypeCreated.coder.json(value)
                case .protectCustomDataTypeDeleted(let value): return try Dropbox.TeamLogEventTypeProtectCustomDataTypeDeleted.coder.json(value)
                case .protectCustomDataTypeDisabled(let value): return try Dropbox.TeamLogEventTypeProtectCustomDataTypeDisabled.coder.json(value)
                case .protectCustomDataTypeEnabled(let value): return try Dropbox.TeamLogEventTypeProtectCustomDataTypeEnabled.coder.json(value)
                case .protectCustomDataTypeModified(let value): return try Dropbox.TeamLogEventTypeProtectCustomDataTypeModified.coder.json(value)
                case .protectInternalDomainsChanged(let value): return try Dropbox.TeamLogEventTypeProtectInternalDomainsChanged.coder.json(value)
                case .protectPolicyActivated(let value): return try Dropbox.TeamLogEventTypeProtectPolicyActivated.coder.json(value)
                case .protectPolicyDeactivated(let value): return try Dropbox.TeamLogEventTypeProtectPolicyDeactivated.coder.json(value)
                case .protectPolicyScheduled(let value): return try Dropbox.TeamLogEventTypeProtectPolicyScheduled.coder.json(value)
                case .protectPolicyUpdated(let value): return try Dropbox.TeamLogEventTypeProtectPolicyUpdated.coder.json(value)
                case .protectReportView(let value): return try Dropbox.TeamLogEventTypeProtectReportView.coder.json(value)
                case .protectTrustedCollaboratorsListCreated(let value): return try Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListCreated.coder.json(value)
                case .protectTrustedCollaboratorsListDeleted(let value): return try Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListDeleted.coder.json(value)
                case .protectTrustedCollaboratorsListModified(let value): return try Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListModified.coder.json(value)
                case .classificationCreateReport(let value): return try Dropbox.TeamLogEventTypeClassificationCreateReport.coder.json(value)
                default: break
                }
                switch value {
                case .classificationCreateReportFail(let value): return try Dropbox.TeamLogEventTypeClassificationCreateReportFail.coder.json(value)
                case .emmCreateExceptionsReport(let value): return try Dropbox.TeamLogEventTypeEmmCreateExceptionsReport.coder.json(value)
                case .emmCreateUsageReport(let value): return try Dropbox.TeamLogEventTypeEmmCreateUsageReport.coder.json(value)
                case .exportMembersReport(let value): return try Dropbox.TeamLogEventTypeExportMembersReport.coder.json(value)
                case .exportMembersReportFail(let value): return try Dropbox.TeamLogEventTypeExportMembersReportFail.coder.json(value)
                case .externalSharingCreateReport(let value): return try Dropbox.TeamLogEventTypeExternalSharingCreateReport.coder.json(value)
                case .externalSharingReportFailed(let value): return try Dropbox.TeamLogEventTypeExternalSharingReportFailed.coder.json(value)
                case .memberAccessDetailsCreateReport(let value): return try Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReport.coder.json(value)
                case .memberAccessDetailsCreateReportFailed(let value): return try Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReportFailed.coder.json(value)
                case .noExpirationLinkGenCreateReport(let value): return try Dropbox.TeamLogEventTypeNoExpirationLinkGenCreateReport.coder.json(value)
                case .noExpirationLinkGenReportFailed(let value): return try Dropbox.TeamLogEventTypeNoExpirationLinkGenReportFailed.coder.json(value)
                case .noPasswordLinkGenCreateReport(let value): return try Dropbox.TeamLogEventTypeNoPasswordLinkGenCreateReport.coder.json(value)
                case .noPasswordLinkGenReportFailed(let value): return try Dropbox.TeamLogEventTypeNoPasswordLinkGenReportFailed.coder.json(value)
                case .noPasswordLinkViewCreateReport(let value): return try Dropbox.TeamLogEventTypeNoPasswordLinkViewCreateReport.coder.json(value)
                case .noPasswordLinkViewReportFailed(let value): return try Dropbox.TeamLogEventTypeNoPasswordLinkViewReportFailed.coder.json(value)
                case .outdatedLinkViewCreateReport(let value): return try Dropbox.TeamLogEventTypeOutdatedLinkViewCreateReport.coder.json(value)
                case .outdatedLinkViewReportFailed(let value): return try Dropbox.TeamLogEventTypeOutdatedLinkViewReportFailed.coder.json(value)
                case .paperAdminExportStart(let value): return try Dropbox.TeamLogEventTypePaperAdminExportStart.coder.json(value)
                case .ransomwareAlertCreateReport(let value): return try Dropbox.TeamLogEventTypeRansomwareAlertCreateReport.coder.json(value)
                case .ransomwareAlertCreateReportFailed(let value): return try Dropbox.TeamLogEventTypeRansomwareAlertCreateReportFailed.coder.json(value)
                case .sharedFoldersCreateReport(let value): return try Dropbox.TeamLogEventTypeSharedFoldersCreateReport.coder.json(value)
                case .sharedFoldersCreateReportFailed(let value): return try Dropbox.TeamLogEventTypeSharedFoldersCreateReportFailed.coder.json(value)
                case .smartSyncCreateAdminPrivilegeReport(let value): return try Dropbox.TeamLogEventTypeSmartSyncCreateAdminPrivilegeReport.coder.json(value)
                case .teamActivityCreateReport(let value): return try Dropbox.TeamLogEventTypeTeamActivityCreateReport.coder.json(value)
                case .teamActivityCreateReportFail(let value): return try Dropbox.TeamLogEventTypeTeamActivityCreateReportFail.coder.json(value)
                case .teamFoldersCreateReport(let value): return try Dropbox.TeamLogEventTypeTeamFoldersCreateReport.coder.json(value)
                case .teamFoldersCreateReportFailed(let value): return try Dropbox.TeamLogEventTypeTeamFoldersCreateReportFailed.coder.json(value)
                case .teamStorageCreateReport(let value): return try Dropbox.TeamLogEventTypeTeamStorageCreateReport.coder.json(value)
                case .teamStorageCreateReportFailed(let value): return try Dropbox.TeamLogEventTypeTeamStorageCreateReportFailed.coder.json(value)
                case .collectionShare(let value): return try Dropbox.TeamLogEventTypeCollectionShare.coder.json(value)
                case .fileTransfersFileAdd(let value): return try Dropbox.TeamLogEventTypeFileTransfersFileAdd.coder.json(value)
                case .fileTransfersTransferDelete(let value): return try Dropbox.TeamLogEventTypeFileTransfersTransferDelete.coder.json(value)
                case .fileTransfersTransferDownload(let value): return try Dropbox.TeamLogEventTypeFileTransfersTransferDownload.coder.json(value)
                case .fileTransfersTransferSend(let value): return try Dropbox.TeamLogEventTypeFileTransfersTransferSend.coder.json(value)
                case .fileTransfersTransferView(let value): return try Dropbox.TeamLogEventTypeFileTransfersTransferView.coder.json(value)
                case .mediaHubProjectTeamAdd(let value): return try Dropbox.TeamLogEventTypeMediaHubProjectTeamAdd.coder.json(value)
                case .mediaHubProjectTeamDelete(let value): return try Dropbox.TeamLogEventTypeMediaHubProjectTeamDelete.coder.json(value)
                case .mediaHubProjectTeamRoleChanged(let value): return try Dropbox.TeamLogEventTypeMediaHubProjectTeamRoleChanged.coder.json(value)
                case .mediaHubSharedLinkAudienceChanged(let value): return try Dropbox.TeamLogEventTypeMediaHubSharedLinkAudienceChanged.coder.json(value)
                case .mediaHubSharedLinkCreated(let value): return try Dropbox.TeamLogEventTypeMediaHubSharedLinkCreated.coder.json(value)
                case .mediaHubSharedLinkDownloadSettingChanged(let value): return try Dropbox.TeamLogEventTypeMediaHubSharedLinkDownloadSettingChanged.coder.json(value)
                case .mediaHubSharedLinkRevoked(let value): return try Dropbox.TeamLogEventTypeMediaHubSharedLinkRevoked.coder.json(value)
                case .noteAclInviteOnly(let value): return try Dropbox.TeamLogEventTypeNoteAclInviteOnly.coder.json(value)
                case .noteAclLink(let value): return try Dropbox.TeamLogEventTypeNoteAclLink.coder.json(value)
                case .noteAclTeamLink(let value): return try Dropbox.TeamLogEventTypeNoteAclTeamLink.coder.json(value)
                case .noteShared(let value): return try Dropbox.TeamLogEventTypeNoteShared.coder.json(value)
                case .noteShareReceive(let value): return try Dropbox.TeamLogEventTypeNoteShareReceive.coder.json(value)
                case .openNoteShared(let value): return try Dropbox.TeamLogEventTypeOpenNoteShared.coder.json(value)
                case .replayFileSharedLinkCreated(let value): return try Dropbox.TeamLogEventTypeReplayFileSharedLinkCreated.coder.json(value)
                case .replayFileSharedLinkModified(let value): return try Dropbox.TeamLogEventTypeReplayFileSharedLinkModified.coder.json(value)
                case .replayProjectTeamAdd(let value): return try Dropbox.TeamLogEventTypeReplayProjectTeamAdd.coder.json(value)
                case .replayProjectTeamDelete(let value): return try Dropbox.TeamLogEventTypeReplayProjectTeamDelete.coder.json(value)
                case .sendAndTrackFileAdded(let value): return try Dropbox.TeamLogEventTypeSendAndTrackFileAdded.coder.json(value)
                case .sendAndTrackFileRenamed(let value): return try Dropbox.TeamLogEventTypeSendAndTrackFileRenamed.coder.json(value)
                case .sendAndTrackFileUpdated(let value): return try Dropbox.TeamLogEventTypeSendAndTrackFileUpdated.coder.json(value)
                case .sendAndTrackLinkCreated(let value): return try Dropbox.TeamLogEventTypeSendAndTrackLinkCreated.coder.json(value)
                case .sendAndTrackLinkDeleted(let value): return try Dropbox.TeamLogEventTypeSendAndTrackLinkDeleted.coder.json(value)
                case .sendAndTrackLinkUpdated(let value): return try Dropbox.TeamLogEventTypeSendAndTrackLinkUpdated.coder.json(value)
                case .sendAndTrackLinkViewed(let value): return try Dropbox.TeamLogEventTypeSendAndTrackLinkViewed.coder.json(value)
                case .sendAndTrackRemovedFileAndAssociatedLinks(let value): return try Dropbox.TeamLogEventTypeSendAndTrackRemovedFileAndAssociatedLinks.coder.json(value)
                case .sfAddGroup(let value): return try Dropbox.TeamLogEventTypeSfAddGroup.coder.json(value)
                case .sfAllowNonMembersToViewSharedLinks(let value): return try Dropbox.TeamLogEventTypeSfAllowNonMembersToViewSharedLinks.coder.json(value)
                case .sfExternalInviteWarn(let value): return try Dropbox.TeamLogEventTypeSfExternalInviteWarn.coder.json(value)
                case .sfFbInvite(let value): return try Dropbox.TeamLogEventTypeSfFbInvite.coder.json(value)
                case .sfFbInviteChangeRole(let value): return try Dropbox.TeamLogEventTypeSfFbInviteChangeRole.coder.json(value)
                case .sfFbUninvite(let value): return try Dropbox.TeamLogEventTypeSfFbUninvite.coder.json(value)
                case .sfInviteGroup(let value): return try Dropbox.TeamLogEventTypeSfInviteGroup.coder.json(value)
                case .sfTeamGrantAccess(let value): return try Dropbox.TeamLogEventTypeSfTeamGrantAccess.coder.json(value)
                case .sfTeamInvite(let value): return try Dropbox.TeamLogEventTypeSfTeamInvite.coder.json(value)
                case .sfTeamInviteChangeRole(let value): return try Dropbox.TeamLogEventTypeSfTeamInviteChangeRole.coder.json(value)
                case .sfTeamJoin(let value): return try Dropbox.TeamLogEventTypeSfTeamJoin.coder.json(value)
                case .sfTeamJoinFromOobLink(let value): return try Dropbox.TeamLogEventTypeSfTeamJoinFromOobLink.coder.json(value)
                case .sfTeamUninvite(let value): return try Dropbox.TeamLogEventTypeSfTeamUninvite.coder.json(value)
                case .sharedContentAddInvitees(let value): return try Dropbox.TeamLogEventTypeSharedContentAddInvitees.coder.json(value)
                case .sharedContentAddLinkExpiry(let value): return try Dropbox.TeamLogEventTypeSharedContentAddLinkExpiry.coder.json(value)
                case .sharedContentAddLinkPassword(let value): return try Dropbox.TeamLogEventTypeSharedContentAddLinkPassword.coder.json(value)
                case .sharedContentAddMember(let value): return try Dropbox.TeamLogEventTypeSharedContentAddMember.coder.json(value)
                case .sharedContentChangeDownloadsPolicy(let value): return try Dropbox.TeamLogEventTypeSharedContentChangeDownloadsPolicy.coder.json(value)
                case .sharedContentChangeInviteeRole(let value): return try Dropbox.TeamLogEventTypeSharedContentChangeInviteeRole.coder.json(value)
                case .sharedContentChangeLinkAudience(let value): return try Dropbox.TeamLogEventTypeSharedContentChangeLinkAudience.coder.json(value)
                case .sharedContentChangeLinkExpiry(let value): return try Dropbox.TeamLogEventTypeSharedContentChangeLinkExpiry.coder.json(value)
                case .sharedContentChangeLinkPassword(let value): return try Dropbox.TeamLogEventTypeSharedContentChangeLinkPassword.coder.json(value)
                case .sharedContentChangeMemberRole(let value): return try Dropbox.TeamLogEventTypeSharedContentChangeMemberRole.coder.json(value)
                case .sharedContentChangeViewerInfoPolicy(let value): return try Dropbox.TeamLogEventTypeSharedContentChangeViewerInfoPolicy.coder.json(value)
                case .sharedContentClaimInvitation(let value): return try Dropbox.TeamLogEventTypeSharedContentClaimInvitation.coder.json(value)
                case .sharedContentCopy(let value): return try Dropbox.TeamLogEventTypeSharedContentCopy.coder.json(value)
                case .sharedContentDownload(let value): return try Dropbox.TeamLogEventTypeSharedContentDownload.coder.json(value)
                case .sharedContentRelinquishMembership(let value): return try Dropbox.TeamLogEventTypeSharedContentRelinquishMembership.coder.json(value)
                case .sharedContentRemoveInvitees(let value): return try Dropbox.TeamLogEventTypeSharedContentRemoveInvitees.coder.json(value)
                case .sharedContentRemoveLinkExpiry(let value): return try Dropbox.TeamLogEventTypeSharedContentRemoveLinkExpiry.coder.json(value)
                case .sharedContentRemoveLinkPassword(let value): return try Dropbox.TeamLogEventTypeSharedContentRemoveLinkPassword.coder.json(value)
                case .sharedContentRemoveMember(let value): return try Dropbox.TeamLogEventTypeSharedContentRemoveMember.coder.json(value)
                case .sharedContentRequestAccess(let value): return try Dropbox.TeamLogEventTypeSharedContentRequestAccess.coder.json(value)
                case .sharedContentRestoreInvitees(let value): return try Dropbox.TeamLogEventTypeSharedContentRestoreInvitees.coder.json(value)
                case .sharedContentRestoreMember(let value): return try Dropbox.TeamLogEventTypeSharedContentRestoreMember.coder.json(value)
                case .sharedContentUnshare(let value): return try Dropbox.TeamLogEventTypeSharedContentUnshare.coder.json(value)
                case .sharedContentView(let value): return try Dropbox.TeamLogEventTypeSharedContentView.coder.json(value)
                case .sharedFolderChangeLinkPolicy(let value): return try Dropbox.TeamLogEventTypeSharedFolderChangeLinkPolicy.coder.json(value)
                case .sharedFolderChangeMembersInheritancePolicy(let value): return try Dropbox.TeamLogEventTypeSharedFolderChangeMembersInheritancePolicy.coder.json(value)
                case .sharedFolderChangeMembersManagementPolicy(let value): return try Dropbox.TeamLogEventTypeSharedFolderChangeMembersManagementPolicy.coder.json(value)
                default: break
                }
                switch value {
                case .sharedFolderChangeMembersPolicy(let value): return try Dropbox.TeamLogEventTypeSharedFolderChangeMembersPolicy.coder.json(value)
                case .sharedFolderCreate(let value): return try Dropbox.TeamLogEventTypeSharedFolderCreate.coder.json(value)
                case .sharedFolderDeclineInvitation(let value): return try Dropbox.TeamLogEventTypeSharedFolderDeclineInvitation.coder.json(value)
                case .sharedFolderMount(let value): return try Dropbox.TeamLogEventTypeSharedFolderMount.coder.json(value)
                case .sharedFolderNest(let value): return try Dropbox.TeamLogEventTypeSharedFolderNest.coder.json(value)
                case .sharedFolderTransferMembership(let value): return try Dropbox.TeamLogEventTypeSharedFolderTransferMembership.coder.json(value)
                case .sharedFolderTransferOwnership(let value): return try Dropbox.TeamLogEventTypeSharedFolderTransferOwnership.coder.json(value)
                case .sharedFolderUnmount(let value): return try Dropbox.TeamLogEventTypeSharedFolderUnmount.coder.json(value)
                case .sharedLinkAddExpiry(let value): return try Dropbox.TeamLogEventTypeSharedLinkAddExpiry.coder.json(value)
                case .sharedLinkChangeExpiry(let value): return try Dropbox.TeamLogEventTypeSharedLinkChangeExpiry.coder.json(value)
                case .sharedLinkChangeVisibility(let value): return try Dropbox.TeamLogEventTypeSharedLinkChangeVisibility.coder.json(value)
                case .sharedLinkCopy(let value): return try Dropbox.TeamLogEventTypeSharedLinkCopy.coder.json(value)
                case .sharedLinkCreate(let value): return try Dropbox.TeamLogEventTypeSharedLinkCreate.coder.json(value)
                case .sharedLinkDisable(let value): return try Dropbox.TeamLogEventTypeSharedLinkDisable.coder.json(value)
                case .sharedLinkDownload(let value): return try Dropbox.TeamLogEventTypeSharedLinkDownload.coder.json(value)
                case .sharedLinkRemoveExpiry(let value): return try Dropbox.TeamLogEventTypeSharedLinkRemoveExpiry.coder.json(value)
                case .sharedLinkRemoveVisitor(let value): return try Dropbox.TeamLogEventTypeSharedLinkRemoveVisitor.coder.json(value)
                case .sharedLinkSettingsAddExpiration(let value): return try Dropbox.TeamLogEventTypeSharedLinkSettingsAddExpiration.coder.json(value)
                case .sharedLinkSettingsAddPassword(let value): return try Dropbox.TeamLogEventTypeSharedLinkSettingsAddPassword.coder.json(value)
                case .sharedLinkSettingsAllowDownloadDisabled(let value): return try Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadDisabled.coder.json(value)
                case .sharedLinkSettingsAllowDownloadEnabled(let value): return try Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadEnabled.coder.json(value)
                case .sharedLinkSettingsChangeAudience(let value): return try Dropbox.TeamLogEventTypeSharedLinkSettingsChangeAudience.coder.json(value)
                case .sharedLinkSettingsChangeExpiration(let value): return try Dropbox.TeamLogEventTypeSharedLinkSettingsChangeExpiration.coder.json(value)
                case .sharedLinkSettingsChangePassword(let value): return try Dropbox.TeamLogEventTypeSharedLinkSettingsChangePassword.coder.json(value)
                case .sharedLinkSettingsRemoveExpiration(let value): return try Dropbox.TeamLogEventTypeSharedLinkSettingsRemoveExpiration.coder.json(value)
                case .sharedLinkSettingsRemovePassword(let value): return try Dropbox.TeamLogEventTypeSharedLinkSettingsRemovePassword.coder.json(value)
                case .sharedLinkShare(let value): return try Dropbox.TeamLogEventTypeSharedLinkShare.coder.json(value)
                case .sharedLinkView(let value): return try Dropbox.TeamLogEventTypeSharedLinkView.coder.json(value)
                case .sharedNoteOpened(let value): return try Dropbox.TeamLogEventTypeSharedNoteOpened.coder.json(value)
                case .shmodelDisableDownloads(let value): return try Dropbox.TeamLogEventTypeShmodelDisableDownloads.coder.json(value)
                case .shmodelEnableDownloads(let value): return try Dropbox.TeamLogEventTypeShmodelEnableDownloads.coder.json(value)
                case .shmodelGroupShare(let value): return try Dropbox.TeamLogEventTypeShmodelGroupShare.coder.json(value)
                case .showcaseAccessGranted(let value): return try Dropbox.TeamLogEventTypeShowcaseAccessGranted.coder.json(value)
                case .showcaseAddMember(let value): return try Dropbox.TeamLogEventTypeShowcaseAddMember.coder.json(value)
                case .showcaseArchived(let value): return try Dropbox.TeamLogEventTypeShowcaseArchived.coder.json(value)
                case .showcaseCreated(let value): return try Dropbox.TeamLogEventTypeShowcaseCreated.coder.json(value)
                case .showcaseDeleteComment(let value): return try Dropbox.TeamLogEventTypeShowcaseDeleteComment.coder.json(value)
                case .showcaseEdited(let value): return try Dropbox.TeamLogEventTypeShowcaseEdited.coder.json(value)
                case .showcaseEditComment(let value): return try Dropbox.TeamLogEventTypeShowcaseEditComment.coder.json(value)
                case .showcaseFileAdded(let value): return try Dropbox.TeamLogEventTypeShowcaseFileAdded.coder.json(value)
                case .showcaseFileDownload(let value): return try Dropbox.TeamLogEventTypeShowcaseFileDownload.coder.json(value)
                case .showcaseFileRemoved(let value): return try Dropbox.TeamLogEventTypeShowcaseFileRemoved.coder.json(value)
                case .showcaseFileView(let value): return try Dropbox.TeamLogEventTypeShowcaseFileView.coder.json(value)
                case .showcasePermanentlyDeleted(let value): return try Dropbox.TeamLogEventTypeShowcasePermanentlyDeleted.coder.json(value)
                case .showcasePostComment(let value): return try Dropbox.TeamLogEventTypeShowcasePostComment.coder.json(value)
                case .showcaseRemoveMember(let value): return try Dropbox.TeamLogEventTypeShowcaseRemoveMember.coder.json(value)
                case .showcaseRenamed(let value): return try Dropbox.TeamLogEventTypeShowcaseRenamed.coder.json(value)
                case .showcaseRequestAccess(let value): return try Dropbox.TeamLogEventTypeShowcaseRequestAccess.coder.json(value)
                case .showcaseResolveComment(let value): return try Dropbox.TeamLogEventTypeShowcaseResolveComment.coder.json(value)
                case .showcaseRestored(let value): return try Dropbox.TeamLogEventTypeShowcaseRestored.coder.json(value)
                case .showcaseTrashed(let value): return try Dropbox.TeamLogEventTypeShowcaseTrashed.coder.json(value)
                case .showcaseTrashedDeprecated(let value): return try Dropbox.TeamLogEventTypeShowcaseTrashedDeprecated.coder.json(value)
                case .showcaseUnresolveComment(let value): return try Dropbox.TeamLogEventTypeShowcaseUnresolveComment.coder.json(value)
                case .showcaseUntrashed(let value): return try Dropbox.TeamLogEventTypeShowcaseUntrashed.coder.json(value)
                case .showcaseUntrashedDeprecated(let value): return try Dropbox.TeamLogEventTypeShowcaseUntrashedDeprecated.coder.json(value)
                case .showcaseView(let value): return try Dropbox.TeamLogEventTypeShowcaseView.coder.json(value)
                case .signSignatureRequestCanceled(let value): return try Dropbox.TeamLogEventTypeSignSignatureRequestCanceled.coder.json(value)
                case .signSignatureRequestCompleted(let value): return try Dropbox.TeamLogEventTypeSignSignatureRequestCompleted.coder.json(value)
                case .signSignatureRequestDeclined(let value): return try Dropbox.TeamLogEventTypeSignSignatureRequestDeclined.coder.json(value)
                case .signSignatureRequestOpened(let value): return try Dropbox.TeamLogEventTypeSignSignatureRequestOpened.coder.json(value)
                case .signSignatureRequestReminderSent(let value): return try Dropbox.TeamLogEventTypeSignSignatureRequestReminderSent.coder.json(value)
                case .signSignatureRequestSent(let value): return try Dropbox.TeamLogEventTypeSignSignatureRequestSent.coder.json(value)
                case .signTemplateCreated(let value): return try Dropbox.TeamLogEventTypeSignTemplateCreated.coder.json(value)
                case .signTemplateShared(let value): return try Dropbox.TeamLogEventTypeSignTemplateShared.coder.json(value)
                case .riscSecurityEvent(let value): return try Dropbox.TeamLogEventTypeRiscSecurityEvent.coder.json(value)
                case .ssoAddCert(let value): return try Dropbox.TeamLogEventTypeSsoAddCert.coder.json(value)
                case .ssoAddLoginUrl(let value): return try Dropbox.TeamLogEventTypeSsoAddLoginUrl.coder.json(value)
                case .ssoAddLogoutUrl(let value): return try Dropbox.TeamLogEventTypeSsoAddLogoutUrl.coder.json(value)
                case .ssoChangeCert(let value): return try Dropbox.TeamLogEventTypeSsoChangeCert.coder.json(value)
                case .ssoChangeLoginUrl(let value): return try Dropbox.TeamLogEventTypeSsoChangeLoginUrl.coder.json(value)
                case .ssoChangeLogoutUrl(let value): return try Dropbox.TeamLogEventTypeSsoChangeLogoutUrl.coder.json(value)
                case .ssoChangeSamlIdentityMode(let value): return try Dropbox.TeamLogEventTypeSsoChangeSamlIdentityMode.coder.json(value)
                case .ssoRemoveCert(let value): return try Dropbox.TeamLogEventTypeSsoRemoveCert.coder.json(value)
                case .ssoRemoveLoginUrl(let value): return try Dropbox.TeamLogEventTypeSsoRemoveLoginUrl.coder.json(value)
                case .ssoRemoveLogoutUrl(let value): return try Dropbox.TeamLogEventTypeSsoRemoveLogoutUrl.coder.json(value)
                case .freezeTeamFolder(let value): return try Dropbox.TeamLogEventTypeFreezeTeamFolder.coder.json(value)
                case .retrieveFrozenFile(let value): return try Dropbox.TeamLogEventTypeRetrieveFrozenFile.coder.json(value)
                case .teamFolderChangeStatus(let value): return try Dropbox.TeamLogEventTypeTeamFolderChangeStatus.coder.json(value)
                case .teamFolderCreate(let value): return try Dropbox.TeamLogEventTypeTeamFolderCreate.coder.json(value)
                case .teamFolderDowngrade(let value): return try Dropbox.TeamLogEventTypeTeamFolderDowngrade.coder.json(value)
                case .teamFolderPermanentlyDelete(let value): return try Dropbox.TeamLogEventTypeTeamFolderPermanentlyDelete.coder.json(value)
                case .teamFolderRename(let value): return try Dropbox.TeamLogEventTypeTeamFolderRename.coder.json(value)
                case .teamFolderSpaceLimitsChangeCapsType(let value): return try Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeCapsType.coder.json(value)
                case .teamFolderSpaceLimitsChangeLimit(let value): return try Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeLimit.coder.json(value)
                case .teamFolderSpaceLimitsChangeNotificationTarget(let value): return try Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeNotificationTarget.coder.json(value)
                case .teamSelectiveSyncSettingsChanged(let value): return try Dropbox.TeamLogEventTypeTeamSelectiveSyncSettingsChanged.coder.json(value)
                case .thawTeamFolder(let value): return try Dropbox.TeamLogEventTypeThawTeamFolder.coder.json(value)
                case .accountCaptureChangePolicy(let value): return try Dropbox.TeamLogEventTypeAccountCaptureChangePolicy.coder.json(value)
                case .adminEmailRemindersChanged(let value): return try Dropbox.TeamLogEventTypeAdminEmailRemindersChanged.coder.json(value)
                case .aiThirdPartySharingDropboxBasePolicyChanged(let value): return try Dropbox.TeamLogEventTypeAiThirdPartySharingDropboxBasePolicyChanged.coder.json(value)
                case .allowDownloadDisabled(let value): return try Dropbox.TeamLogEventTypeAllowDownloadDisabled.coder.json(value)
                case .allowDownloadEnabled(let value): return try Dropbox.TeamLogEventTypeAllowDownloadEnabled.coder.json(value)
                case .appleLoginChangePolicy(let value): return try Dropbox.TeamLogEventTypeAppleLoginChangePolicy.coder.json(value)
                case .appPermissionsChanged(let value): return try Dropbox.TeamLogEventTypeAppPermissionsChanged.coder.json(value)
                case .cameraUploadsPolicyChanged(let value): return try Dropbox.TeamLogEventTypeCameraUploadsPolicyChanged.coder.json(value)
                case .captureTeamSpacePolicyChanged(let value): return try Dropbox.TeamLogEventTypeCaptureTeamSpacePolicyChanged.coder.json(value)
                case .captureTranscriptPolicyChanged(let value): return try Dropbox.TeamLogEventTypeCaptureTranscriptPolicyChanged.coder.json(value)
                case .classificationChangePolicy(let value): return try Dropbox.TeamLogEventTypeClassificationChangePolicy.coder.json(value)
                case .computerBackupPolicyChanged(let value): return try Dropbox.TeamLogEventTypeComputerBackupPolicyChanged.coder.json(value)
                case .contentAdministrationPolicyChanged(let value): return try Dropbox.TeamLogEventTypeContentAdministrationPolicyChanged.coder.json(value)
                default: break
                }
                switch value {
                case .contentDeletionProtectionChangePolicy(let value): return try Dropbox.TeamLogEventTypeContentDeletionProtectionChangePolicy.coder.json(value)
                case .dashExternalSharingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeDashExternalSharingPolicyChanged.coder.json(value)
                case .dataPlacementRestrictionChangePolicy(let value): return try Dropbox.TeamLogEventTypeDataPlacementRestrictionChangePolicy.coder.json(value)
                case .dataPlacementRestrictionSatisfyPolicy(let value): return try Dropbox.TeamLogEventTypeDataPlacementRestrictionSatisfyPolicy.coder.json(value)
                case .defaultTeamFolderSyncPolicyChanged(let value): return try Dropbox.TeamLogEventTypeDefaultTeamFolderSyncPolicyChanged.coder.json(value)
                case .deviceApprovalsAddException(let value): return try Dropbox.TeamLogEventTypeDeviceApprovalsAddException.coder.json(value)
                case .deviceApprovalsChangeDesktopPolicy(let value): return try Dropbox.TeamLogEventTypeDeviceApprovalsChangeDesktopPolicy.coder.json(value)
                case .deviceApprovalsChangeMobilePolicy(let value): return try Dropbox.TeamLogEventTypeDeviceApprovalsChangeMobilePolicy.coder.json(value)
                case .deviceApprovalsChangeOverageAction(let value): return try Dropbox.TeamLogEventTypeDeviceApprovalsChangeOverageAction.coder.json(value)
                case .deviceApprovalsChangeUnlinkAction(let value): return try Dropbox.TeamLogEventTypeDeviceApprovalsChangeUnlinkAction.coder.json(value)
                case .deviceApprovalsRemoveException(let value): return try Dropbox.TeamLogEventTypeDeviceApprovalsRemoveException.coder.json(value)
                case .directoryRestrictionsAddMembers(let value): return try Dropbox.TeamLogEventTypeDirectoryRestrictionsAddMembers.coder.json(value)
                case .directoryRestrictionsRemoveMembers(let value): return try Dropbox.TeamLogEventTypeDirectoryRestrictionsRemoveMembers.coder.json(value)
                case .dropboxPasswordsPolicyChanged(let value): return try Dropbox.TeamLogEventTypeDropboxPasswordsPolicyChanged.coder.json(value)
                case .emailIngestPolicyChanged(let value): return try Dropbox.TeamLogEventTypeEmailIngestPolicyChanged.coder.json(value)
                case .emmAddException(let value): return try Dropbox.TeamLogEventTypeEmmAddException.coder.json(value)
                case .emmChangePolicy(let value): return try Dropbox.TeamLogEventTypeEmmChangePolicy.coder.json(value)
                case .emmRemoveException(let value): return try Dropbox.TeamLogEventTypeEmmRemoveException.coder.json(value)
                case .enterpriseManagedAuthPolicyChanged(let value): return try Dropbox.TeamLogEventTypeEnterpriseManagedAuthPolicyChanged.coder.json(value)
                case .extendedVersionHistoryChangePolicy(let value): return try Dropbox.TeamLogEventTypeExtendedVersionHistoryChangePolicy.coder.json(value)
                case .externalDriveBackupPolicyChanged(let value): return try Dropbox.TeamLogEventTypeExternalDriveBackupPolicyChanged.coder.json(value)
                case .fileCommentsChangePolicy(let value): return try Dropbox.TeamLogEventTypeFileCommentsChangePolicy.coder.json(value)
                case .fileLockingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeFileLockingPolicyChanged.coder.json(value)
                case .fileProviderMigrationPolicyChanged(let value): return try Dropbox.TeamLogEventTypeFileProviderMigrationPolicyChanged.coder.json(value)
                case .fileRequestsChangePolicy(let value): return try Dropbox.TeamLogEventTypeFileRequestsChangePolicy.coder.json(value)
                case .fileRequestsEmailsEnabled(let value): return try Dropbox.TeamLogEventTypeFileRequestsEmailsEnabled.coder.json(value)
                case .fileRequestsEmailsRestrictedToTeamOnly(let value): return try Dropbox.TeamLogEventTypeFileRequestsEmailsRestrictedToTeamOnly.coder.json(value)
                case .fileTransfersPolicyChanged(let value): return try Dropbox.TeamLogEventTypeFileTransfersPolicyChanged.coder.json(value)
                case .flexibleFileNamesPolicyChanged(let value): return try Dropbox.TeamLogEventTypeFlexibleFileNamesPolicyChanged.coder.json(value)
                case .folderLinkRestrictionPolicyChanged(let value): return try Dropbox.TeamLogEventTypeFolderLinkRestrictionPolicyChanged.coder.json(value)
                case .googleSsoChangePolicy(let value): return try Dropbox.TeamLogEventTypeGoogleSsoChangePolicy.coder.json(value)
                case .groupUserManagementChangePolicy(let value): return try Dropbox.TeamLogEventTypeGroupUserManagementChangePolicy.coder.json(value)
                case .integrationPolicyChanged(let value): return try Dropbox.TeamLogEventTypeIntegrationPolicyChanged.coder.json(value)
                case .inviteAcceptanceEmailPolicyChanged(let value): return try Dropbox.TeamLogEventTypeInviteAcceptanceEmailPolicyChanged.coder.json(value)
                case .mediaHubAddingPeoplePolicyChanged(let value): return try Dropbox.TeamLogEventTypeMediaHubAddingPeoplePolicyChanged.coder.json(value)
                case .mediaHubDownloadPolicyChanged(let value): return try Dropbox.TeamLogEventTypeMediaHubDownloadPolicyChanged.coder.json(value)
                case .mediaHubLinkSharingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeMediaHubLinkSharingPolicyChanged.coder.json(value)
                case .memberRequestsChangePolicy(let value): return try Dropbox.TeamLogEventTypeMemberRequestsChangePolicy.coder.json(value)
                case .memberSendInvitePolicyChanged(let value): return try Dropbox.TeamLogEventTypeMemberSendInvitePolicyChanged.coder.json(value)
                case .memberSpaceLimitsAddException(let value): return try Dropbox.TeamLogEventTypeMemberSpaceLimitsAddException.coder.json(value)
                case .memberSpaceLimitsChangeCapsTypePolicy(let value): return try Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeCapsTypePolicy.coder.json(value)
                case .memberSpaceLimitsChangePolicy(let value): return try Dropbox.TeamLogEventTypeMemberSpaceLimitsChangePolicy.coder.json(value)
                case .memberSpaceLimitsRemoveException(let value): return try Dropbox.TeamLogEventTypeMemberSpaceLimitsRemoveException.coder.json(value)
                case .memberSuggestionsChangePolicy(let value): return try Dropbox.TeamLogEventTypeMemberSuggestionsChangePolicy.coder.json(value)
                case .microsoftLoginChangePolicy(let value): return try Dropbox.TeamLogEventTypeMicrosoftLoginChangePolicy.coder.json(value)
                case .microsoftOfficeAddinChangePolicy(let value): return try Dropbox.TeamLogEventTypeMicrosoftOfficeAddinChangePolicy.coder.json(value)
                case .multiTeamIdentityPolicyChanged(let value): return try Dropbox.TeamLogEventTypeMultiTeamIdentityPolicyChanged.coder.json(value)
                case .networkControlChangePolicy(let value): return try Dropbox.TeamLogEventTypeNetworkControlChangePolicy.coder.json(value)
                case .paperChangeDeploymentPolicy(let value): return try Dropbox.TeamLogEventTypePaperChangeDeploymentPolicy.coder.json(value)
                case .paperChangeMemberLinkPolicy(let value): return try Dropbox.TeamLogEventTypePaperChangeMemberLinkPolicy.coder.json(value)
                case .paperChangeMemberPolicy(let value): return try Dropbox.TeamLogEventTypePaperChangeMemberPolicy.coder.json(value)
                case .paperChangePolicy(let value): return try Dropbox.TeamLogEventTypePaperChangePolicy.coder.json(value)
                case .paperDefaultFolderPolicyChanged(let value): return try Dropbox.TeamLogEventTypePaperDefaultFolderPolicyChanged.coder.json(value)
                case .paperDesktopPolicyChanged(let value): return try Dropbox.TeamLogEventTypePaperDesktopPolicyChanged.coder.json(value)
                case .paperEnabledUsersGroupAddition(let value): return try Dropbox.TeamLogEventTypePaperEnabledUsersGroupAddition.coder.json(value)
                case .paperEnabledUsersGroupRemoval(let value): return try Dropbox.TeamLogEventTypePaperEnabledUsersGroupRemoval.coder.json(value)
                case .paperOfflineModePolicyChanged(let value): return try Dropbox.TeamLogEventTypePaperOfflineModePolicyChanged.coder.json(value)
                case .passkeyLoginPolicyChanged(let value): return try Dropbox.TeamLogEventTypePasskeyLoginPolicyChanged.coder.json(value)
                case .passwordStrengthRequirementsChangePolicy(let value): return try Dropbox.TeamLogEventTypePasswordStrengthRequirementsChangePolicy.coder.json(value)
                case .permanentDeleteChangePolicy(let value): return try Dropbox.TeamLogEventTypePermanentDeleteChangePolicy.coder.json(value)
                case .previewsAiPolicyChanged(let value): return try Dropbox.TeamLogEventTypePreviewsAiPolicyChanged.coder.json(value)
                case .replayAddingPeoplePolicyChanged(let value): return try Dropbox.TeamLogEventTypeReplayAddingPeoplePolicyChanged.coder.json(value)
                case .replaySharingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeReplaySharingPolicyChanged.coder.json(value)
                case .resellerSupportChangePolicy(let value): return try Dropbox.TeamLogEventTypeResellerSupportChangePolicy.coder.json(value)
                case .rewindPolicyChanged(let value): return try Dropbox.TeamLogEventTypeRewindPolicyChanged.coder.json(value)
                case .sendAndTrackPolicyChanged(let value): return try Dropbox.TeamLogEventTypeSendAndTrackPolicyChanged.coder.json(value)
                case .sendExternalSharingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeSendExternalSharingPolicyChanged.coder.json(value)
                case .sendForSignaturePolicyChanged(let value): return try Dropbox.TeamLogEventTypeSendForSignaturePolicyChanged.coder.json(value)
                case .sharedLinkDefaultPermissionsPolicyChanged(let value): return try Dropbox.TeamLogEventTypeSharedLinkDefaultPermissionsPolicyChanged.coder.json(value)
                case .sharingChangeFolderJoinPolicy(let value): return try Dropbox.TeamLogEventTypeSharingChangeFolderJoinPolicy.coder.json(value)
                case .sharingChangeLinkAllowChangeExpirationPolicy(let value): return try Dropbox.TeamLogEventTypeSharingChangeLinkAllowChangeExpirationPolicy.coder.json(value)
                case .sharingChangeLinkDefaultExpirationPolicy(let value): return try Dropbox.TeamLogEventTypeSharingChangeLinkDefaultExpirationPolicy.coder.json(value)
                case .sharingChangeLinkEnforcePasswordPolicy(let value): return try Dropbox.TeamLogEventTypeSharingChangeLinkEnforcePasswordPolicy.coder.json(value)
                case .sharingChangeLinkPolicy(let value): return try Dropbox.TeamLogEventTypeSharingChangeLinkPolicy.coder.json(value)
                case .sharingChangeMemberPolicy(let value): return try Dropbox.TeamLogEventTypeSharingChangeMemberPolicy.coder.json(value)
                case .showcaseChangeDownloadPolicy(let value): return try Dropbox.TeamLogEventTypeShowcaseChangeDownloadPolicy.coder.json(value)
                case .showcaseChangeEnabledPolicy(let value): return try Dropbox.TeamLogEventTypeShowcaseChangeEnabledPolicy.coder.json(value)
                case .showcaseChangeExternalSharingPolicy(let value): return try Dropbox.TeamLogEventTypeShowcaseChangeExternalSharingPolicy.coder.json(value)
                case .signExternalSharingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeSignExternalSharingPolicyChanged.coder.json(value)
                case .signTemplateCreationPermissionChanged(let value): return try Dropbox.TeamLogEventTypeSignTemplateCreationPermissionChanged.coder.json(value)
                case .smarterSmartSyncPolicyChanged(let value): return try Dropbox.TeamLogEventTypeSmarterSmartSyncPolicyChanged.coder.json(value)
                case .smartSyncChangePolicy(let value): return try Dropbox.TeamLogEventTypeSmartSyncChangePolicy.coder.json(value)
                case .smartSyncNotOptOut(let value): return try Dropbox.TeamLogEventTypeSmartSyncNotOptOut.coder.json(value)
                case .smartSyncOptOut(let value): return try Dropbox.TeamLogEventTypeSmartSyncOptOut.coder.json(value)
                case .ssoChangePolicy(let value): return try Dropbox.TeamLogEventTypeSsoChangePolicy.coder.json(value)
                case .stackCrossTeamAccessPolicyChanged(let value): return try Dropbox.TeamLogEventTypeStackCrossTeamAccessPolicyChanged.coder.json(value)
                case .teamBrandingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeTeamBrandingPolicyChanged.coder.json(value)
                case .teamExtensionsPolicyChanged(let value): return try Dropbox.TeamLogEventTypeTeamExtensionsPolicyChanged.coder.json(value)
                case .teamExternalSharingControlsActivationStateChanged(let value): return try Dropbox.TeamLogEventTypeTeamExternalSharingControlsActivationStateChanged.coder.json(value)
                case .teamExternalSharingControlsRecipientListsChanged(let value): return try Dropbox.TeamLogEventTypeTeamExternalSharingControlsRecipientListsChanged.coder.json(value)
                case .teamMemberStorageRequestPolicyChanged(let value): return try Dropbox.TeamLogEventTypeTeamMemberStorageRequestPolicyChanged.coder.json(value)
                case .teamSelectiveSyncPolicyChanged(let value): return try Dropbox.TeamLogEventTypeTeamSelectiveSyncPolicyChanged.coder.json(value)
                case .teamSharingWhitelistSubjectsChanged(let value): return try Dropbox.TeamLogEventTypeTeamSharingWhitelistSubjectsChanged.coder.json(value)
                case .tfaAddException(let value): return try Dropbox.TeamLogEventTypeTfaAddException.coder.json(value)
                case .tfaChangePolicy(let value): return try Dropbox.TeamLogEventTypeTfaChangePolicy.coder.json(value)
                case .tfaRemoveException(let value): return try Dropbox.TeamLogEventTypeTfaRemoveException.coder.json(value)
                case .topLevelContentPolicyChanged(let value): return try Dropbox.TeamLogEventTypeTopLevelContentPolicyChanged.coder.json(value)
                case .twoAccountChangePolicy(let value): return try Dropbox.TeamLogEventTypeTwoAccountChangePolicy.coder.json(value)
                case .viewerInfoPolicyChanged(let value): return try Dropbox.TeamLogEventTypeViewerInfoPolicyChanged.coder.json(value)
                case .watermarkingPolicyChanged(let value): return try Dropbox.TeamLogEventTypeWatermarkingPolicyChanged.coder.json(value)
                default: break
                }
                switch value {
                case .webSessionsChangeActiveSessionLimit(let value): return try Dropbox.TeamLogEventTypeWebSessionsChangeActiveSessionLimit.coder.json(value)
                case .webSessionsChangeFixedLengthPolicy(let value): return try Dropbox.TeamLogEventTypeWebSessionsChangeFixedLengthPolicy.coder.json(value)
                case .webSessionsChangeIdleLengthPolicy(let value): return try Dropbox.TeamLogEventTypeWebSessionsChangeIdleLengthPolicy.coder.json(value)
                case .dataResidencyMigrationRequestSuccessful(let value): return try Dropbox.TeamLogEventTypeDataResidencyMigrationRequestSuccessful.coder.json(value)
                case .dataResidencyMigrationRequestUnsuccessful(let value): return try Dropbox.TeamLogEventTypeDataResidencyMigrationRequestUnsuccessful.coder.json(value)
                case .teamMergeFrom(let value): return try Dropbox.TeamLogEventTypeTeamMergeFrom.coder.json(value)
                case .teamMergeTo(let value): return try Dropbox.TeamLogEventTypeTeamMergeTo.coder.json(value)
                case .teamProfileAddBackground(let value): return try Dropbox.TeamLogEventTypeTeamProfileAddBackground.coder.json(value)
                case .teamProfileAddLogo(let value): return try Dropbox.TeamLogEventTypeTeamProfileAddLogo.coder.json(value)
                case .teamProfileChangeBackground(let value): return try Dropbox.TeamLogEventTypeTeamProfileChangeBackground.coder.json(value)
                case .teamProfileChangeDefaultLanguage(let value): return try Dropbox.TeamLogEventTypeTeamProfileChangeDefaultLanguage.coder.json(value)
                case .teamProfileChangeLogo(let value): return try Dropbox.TeamLogEventTypeTeamProfileChangeLogo.coder.json(value)
                case .teamProfileChangeName(let value): return try Dropbox.TeamLogEventTypeTeamProfileChangeName.coder.json(value)
                case .teamProfileRemoveBackground(let value): return try Dropbox.TeamLogEventTypeTeamProfileRemoveBackground.coder.json(value)
                case .teamProfileRemoveLogo(let value): return try Dropbox.TeamLogEventTypeTeamProfileRemoveLogo.coder.json(value)
                case .passkeyAdd(let value): return try Dropbox.TeamLogEventTypePasskeyAdd.coder.json(value)
                case .passkeyRemove(let value): return try Dropbox.TeamLogEventTypePasskeyRemove.coder.json(value)
                case .tfaAddBackupPhone(let value): return try Dropbox.TeamLogEventTypeTfaAddBackupPhone.coder.json(value)
                case .tfaAddSecurityKey(let value): return try Dropbox.TeamLogEventTypeTfaAddSecurityKey.coder.json(value)
                case .tfaChangeBackupPhone(let value): return try Dropbox.TeamLogEventTypeTfaChangeBackupPhone.coder.json(value)
                case .tfaChangeStatus(let value): return try Dropbox.TeamLogEventTypeTfaChangeStatus.coder.json(value)
                case .tfaRemoveBackupPhone(let value): return try Dropbox.TeamLogEventTypeTfaRemoveBackupPhone.coder.json(value)
                case .tfaRemoveSecurityKey(let value): return try Dropbox.TeamLogEventTypeTfaRemoveSecurityKey.coder.json(value)
                case .tfaReset(let value): return try Dropbox.TeamLogEventTypeTfaReset.coder.json(value)
                case .changedEnterpriseAdminRole(let value): return try Dropbox.TeamLogEventTypeChangedEnterpriseAdminRole.coder.json(value)
                case .changedEnterpriseConnectedTeamStatus(let value): return try Dropbox.TeamLogEventTypeChangedEnterpriseConnectedTeamStatus.coder.json(value)
                case .endedEnterpriseAdminSession(let value): return try Dropbox.TeamLogEventTypeEndedEnterpriseAdminSession.coder.json(value)
                case .endedEnterpriseAdminSessionDeprecated(let value): return try Dropbox.TeamLogEventTypeEndedEnterpriseAdminSessionDeprecated.coder.json(value)
                case .enterpriseSettingsLocking(let value): return try Dropbox.TeamLogEventTypeEnterpriseSettingsLocking.coder.json(value)
                case .guestAdminChangeStatus(let value): return try Dropbox.TeamLogEventTypeGuestAdminChangeStatus.coder.json(value)
                case .startedEnterpriseAdminSession(let value): return try Dropbox.TeamLogEventTypeStartedEnterpriseAdminSession.coder.json(value)
                case .teamMergeRequestAccepted(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestAccepted.coder.json(value)
                case .teamMergeRequestAcceptedShownToPrimaryTeam(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestAcceptedShownToPrimaryTeam.coder.json(value)
                case .teamMergeRequestAcceptedShownToSecondaryTeam(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestAcceptedShownToSecondaryTeam.coder.json(value)
                case .teamMergeRequestAutoCanceled(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestAutoCanceled.coder.json(value)
                case .teamMergeRequestCanceled(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestCanceled.coder.json(value)
                case .teamMergeRequestCanceledShownToPrimaryTeam(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestCanceledShownToPrimaryTeam.coder.json(value)
                case .teamMergeRequestCanceledShownToSecondaryTeam(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestCanceledShownToSecondaryTeam.coder.json(value)
                case .teamMergeRequestExpired(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestExpired.coder.json(value)
                case .teamMergeRequestExpiredShownToPrimaryTeam(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestExpiredShownToPrimaryTeam.coder.json(value)
                case .teamMergeRequestExpiredShownToSecondaryTeam(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestExpiredShownToSecondaryTeam.coder.json(value)
                case .teamMergeRequestRejectedShownToPrimaryTeam(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToPrimaryTeam.coder.json(value)
                case .teamMergeRequestRejectedShownToSecondaryTeam(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToSecondaryTeam.coder.json(value)
                case .teamMergeRequestReminder(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestReminder.coder.json(value)
                case .teamMergeRequestReminderShownToPrimaryTeam(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestReminderShownToPrimaryTeam.coder.json(value)
                case .teamMergeRequestReminderShownToSecondaryTeam(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestReminderShownToSecondaryTeam.coder.json(value)
                case .teamMergeRequestRevoked(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestRevoked.coder.json(value)
                case .teamMergeRequestSentShownToPrimaryTeam(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestSentShownToPrimaryTeam.coder.json(value)
                case .teamMergeRequestSentShownToSecondaryTeam(let value): return try Dropbox.TeamLogEventTypeTeamMergeRequestSentShownToSecondaryTeam.coder.json(value)
                default: break
                }
                throw .unknown
            }
        )
    }
}
