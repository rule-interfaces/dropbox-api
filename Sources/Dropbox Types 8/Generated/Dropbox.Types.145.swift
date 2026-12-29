public import Dropbox_Types_1
public import Dropbox_Types_2
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum TeamLogEventDetails: Hashable, Sendable, JSON.Coded {
        indirect case adminAlertingAlertStateChangedDetails(Dropbox.TeamLogEventDetailsAdminAlertingAlertStateChangedDetails)
        indirect case adminAlertingChangedAlertConfigDetails(Dropbox.TeamLogEventDetailsAdminAlertingChangedAlertConfigDetails)
        indirect case adminAlertingTriggeredAlertDetails(Dropbox.TeamLogEventDetailsAdminAlertingTriggeredAlertDetails)
        indirect case ransomwareRestoreProcessCompletedDetails(Dropbox.TeamLogEventDetailsRansomwareRestoreProcessCompletedDetails)
        indirect case ransomwareRestoreProcessStartedDetails(Dropbox.TeamLogEventDetailsRansomwareRestoreProcessStartedDetails)
        indirect case appBlockedByPermissionsDetails(Dropbox.TeamLogEventDetailsAppBlockedByPermissionsDetails)
        indirect case appLinkTeamDetails(Dropbox.TeamLogEventDetailsAppLinkTeamDetails)
        indirect case appLinkUserDetails(Dropbox.TeamLogEventDetailsAppLinkUserDetails)
        indirect case appUnlinkTeamDetails(Dropbox.TeamLogEventDetailsAppUnlinkTeamDetails)
        indirect case appUnlinkUserDetails(Dropbox.TeamLogEventDetailsAppUnlinkUserDetails)
        indirect case integrationConnectedDetails(Dropbox.TeamLogEventDetailsIntegrationConnectedDetails)
        indirect case integrationDisconnectedDetails(Dropbox.TeamLogEventDetailsIntegrationDisconnectedDetails)
        indirect case fileAddCommentDetails(Dropbox.TeamLogEventDetailsFileAddCommentDetails)
        indirect case fileChangeCommentSubscriptionDetails(Dropbox.TeamLogEventDetailsFileChangeCommentSubscriptionDetails)
        indirect case fileDeleteCommentDetails(Dropbox.TeamLogEventDetailsFileDeleteCommentDetails)
        indirect case fileEditCommentDetails(Dropbox.TeamLogEventDetailsFileEditCommentDetails)
        indirect case fileLikeCommentDetails(Dropbox.TeamLogEventDetailsFileLikeCommentDetails)
        indirect case fileResolveCommentDetails(Dropbox.TeamLogEventDetailsFileResolveCommentDetails)
        indirect case fileUnlikeCommentDetails(Dropbox.TeamLogEventDetailsFileUnlikeCommentDetails)
        indirect case fileUnresolveCommentDetails(Dropbox.TeamLogEventDetailsFileUnresolveCommentDetails)
        indirect case dashAddedCommentToStackDetails(Dropbox.TeamLogEventDetailsDashAddedCommentToStackDetails)
        indirect case dashAddedConnectorDetails(Dropbox.TeamLogEventDetailsDashAddedConnectorDetails)
        indirect case dashAddedLinkToStackDetails(Dropbox.TeamLogEventDetailsDashAddedLinkToStackDetails)
        indirect case dashAddedTeamEmailDomainAllowlistDetails(Dropbox.TeamLogEventDetailsDashAddedTeamEmailDomainAllowlistDetails)
        indirect case dashAdminAddedOrgWideConnectorDetails(Dropbox.TeamLogEventDetailsDashAdminAddedOrgWideConnectorDetails)
        indirect case dashAdminDisabledConnectorDetails(Dropbox.TeamLogEventDetailsDashAdminDisabledConnectorDetails)
        indirect case dashAdminEnabledConnectorDetails(Dropbox.TeamLogEventDetailsDashAdminEnabledConnectorDetails)
        indirect case dashAdminRemovedOrgWideConnectorDetails(Dropbox.TeamLogEventDetailsDashAdminRemovedOrgWideConnectorDetails)
        indirect case dashArchivedStackDetails(Dropbox.TeamLogEventDetailsDashArchivedStackDetails)
        indirect case dashChangedAudienceOfSharedLinkToStackDetails(Dropbox.TeamLogEventDetailsDashChangedAudienceOfSharedLinkToStackDetails)
        indirect case dashClonedStackDetails(Dropbox.TeamLogEventDetailsDashClonedStackDetails)
        indirect case dashConnectorToolsCallDetails(Dropbox.TeamLogEventDetailsDashConnectorToolsCallDetails)
        indirect case dashCreatedStackDetails(Dropbox.TeamLogEventDetailsDashCreatedStackDetails)
        indirect case dashDeletedCommentFromStackDetails(Dropbox.TeamLogEventDetailsDashDeletedCommentFromStackDetails)
        indirect case dashDeletedStackDetails(Dropbox.TeamLogEventDetailsDashDeletedStackDetails)
        indirect case dashEditedCommentInStackDetails(Dropbox.TeamLogEventDetailsDashEditedCommentInStackDetails)
        indirect case dashExternalUserOpenedStackDetails(Dropbox.TeamLogEventDetailsDashExternalUserOpenedStackDetails)
        indirect case dashFirstLaunchedDesktopDetails(Dropbox.TeamLogEventDetailsDashFirstLaunchedDesktopDetails)
        indirect case dashFirstLaunchedExtensionDetails(Dropbox.TeamLogEventDetailsDashFirstLaunchedExtensionDetails)
        indirect case dashFirstLaunchedWebStartPageDetails(Dropbox.TeamLogEventDetailsDashFirstLaunchedWebStartPageDetails)
        indirect case dashOpenedSharedLinkToStackDetails(Dropbox.TeamLogEventDetailsDashOpenedSharedLinkToStackDetails)
        indirect case dashOpenedStackDetails(Dropbox.TeamLogEventDetailsDashOpenedStackDetails)
        indirect case dashPreviewOptOutStatusChangedDetails(Dropbox.TeamLogEventDetailsDashPreviewOptOutStatusChangedDetails)
        indirect case dashRemovedConnectorDetails(Dropbox.TeamLogEventDetailsDashRemovedConnectorDetails)
        indirect case dashRemovedLinkFromStackDetails(Dropbox.TeamLogEventDetailsDashRemovedLinkFromStackDetails)
        indirect case dashRemovedSharedLinkToStackDetails(Dropbox.TeamLogEventDetailsDashRemovedSharedLinkToStackDetails)
        indirect case dashRemovedTeamEmailDomainAllowlistDetails(Dropbox.TeamLogEventDetailsDashRemovedTeamEmailDomainAllowlistDetails)
        indirect case dashRenamedStackDetails(Dropbox.TeamLogEventDetailsDashRenamedStackDetails)
        indirect case dashSharedLinkToStackDetails(Dropbox.TeamLogEventDetailsDashSharedLinkToStackDetails)
        indirect case dashUnarchivedStackDetails(Dropbox.TeamLogEventDetailsDashUnarchivedStackDetails)
        indirect case dashViewedCompanyStackDetails(Dropbox.TeamLogEventDetailsDashViewedCompanyStackDetails)
        indirect case dashViewedExternalAiActivityReportDetails(Dropbox.TeamLogEventDetailsDashViewedExternalAiActivityReportDetails)
        indirect case governancePolicyAddFoldersDetails(Dropbox.TeamLogEventDetailsGovernancePolicyAddFoldersDetails)
        indirect case governancePolicyAddFolderFailedDetails(Dropbox.TeamLogEventDetailsGovernancePolicyAddFolderFailedDetails)
        indirect case governancePolicyContentDisposedDetails(Dropbox.TeamLogEventDetailsGovernancePolicyContentDisposedDetails)
        indirect case governancePolicyCreateDetails(Dropbox.TeamLogEventDetailsGovernancePolicyCreateDetails)
        indirect case governancePolicyDeleteDetails(Dropbox.TeamLogEventDetailsGovernancePolicyDeleteDetails)
        indirect case governancePolicyEditDetailsDetails(Dropbox.TeamLogEventDetailsGovernancePolicyEditDetailsDetails)
        indirect case governancePolicyEditDurationDetails(Dropbox.TeamLogEventDetailsGovernancePolicyEditDurationDetails)
        indirect case governancePolicyExportCreatedDetails(Dropbox.TeamLogEventDetailsGovernancePolicyExportCreatedDetails)
        indirect case governancePolicyExportRemovedDetails(Dropbox.TeamLogEventDetailsGovernancePolicyExportRemovedDetails)
        indirect case governancePolicyRemoveFoldersDetails(Dropbox.TeamLogEventDetailsGovernancePolicyRemoveFoldersDetails)
        indirect case governancePolicyReportCreatedDetails(Dropbox.TeamLogEventDetailsGovernancePolicyReportCreatedDetails)
        indirect case governancePolicyZipPartDownloadedDetails(Dropbox.TeamLogEventDetailsGovernancePolicyZipPartDownloadedDetails)
        indirect case legalHoldsActivateAHoldDetails(Dropbox.TeamLogEventDetailsLegalHoldsActivateAHoldDetails)
        indirect case legalHoldsAddMembersDetails(Dropbox.TeamLogEventDetailsLegalHoldsAddMembersDetails)
        indirect case legalHoldsChangeHoldDetailsDetails(Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldDetailsDetails)
        indirect case legalHoldsChangeHoldNameDetails(Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldNameDetails)
        indirect case legalHoldsExportAHoldDetails(Dropbox.TeamLogEventDetailsLegalHoldsExportAHoldDetails)
        indirect case legalHoldsExportCancelledDetails(Dropbox.TeamLogEventDetailsLegalHoldsExportCancelledDetails)
        indirect case legalHoldsExportDownloadedDetails(Dropbox.TeamLogEventDetailsLegalHoldsExportDownloadedDetails)
        indirect case legalHoldsExportRemovedDetails(Dropbox.TeamLogEventDetailsLegalHoldsExportRemovedDetails)
        indirect case legalHoldsReleaseAHoldDetails(Dropbox.TeamLogEventDetailsLegalHoldsReleaseAHoldDetails)
        indirect case legalHoldsRemoveMembersDetails(Dropbox.TeamLogEventDetailsLegalHoldsRemoveMembersDetails)
        indirect case legalHoldsReportAHoldDetails(Dropbox.TeamLogEventDetailsLegalHoldsReportAHoldDetails)
        indirect case deviceChangeIpDesktopDetails(Dropbox.TeamLogEventDetailsDeviceChangeIpDesktopDetails)
        indirect case deviceChangeIpMobileDetails(Dropbox.TeamLogEventDetailsDeviceChangeIpMobileDetails)
        indirect case deviceChangeIpWebDetails(Dropbox.TeamLogEventDetailsDeviceChangeIpWebDetails)
        indirect case deviceDeleteOnUnlinkFailDetails(Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkFailDetails)
        indirect case deviceDeleteOnUnlinkSuccessDetails(Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkSuccessDetails)
        indirect case deviceLinkFailDetails(Dropbox.TeamLogEventDetailsDeviceLinkFailDetails)
        indirect case deviceLinkSuccessDetails(Dropbox.TeamLogEventDetailsDeviceLinkSuccessDetails)
        indirect case deviceManagementDisabledDetails(Dropbox.TeamLogEventDetailsDeviceManagementDisabledDetails)
        indirect case deviceManagementEnabledDetails(Dropbox.TeamLogEventDetailsDeviceManagementEnabledDetails)
        indirect case deviceSyncBackupStatusChangedDetails(Dropbox.TeamLogEventDetailsDeviceSyncBackupStatusChangedDetails)
        indirect case deviceUnlinkDetails(Dropbox.TeamLogEventDetailsDeviceUnlinkDetails)
        indirect case dropboxPasswordsExportedDetails(Dropbox.TeamLogEventDetailsDropboxPasswordsExportedDetails)
        indirect case dropboxPasswordsNewDeviceEnrolledDetails(Dropbox.TeamLogEventDetailsDropboxPasswordsNewDeviceEnrolledDetails)
        indirect case emmRefreshAuthTokenDetails(Dropbox.TeamLogEventDetailsEmmRefreshAuthTokenDetails)
        indirect case externalDriveBackupEligibilityStatusCheckedDetails(Dropbox.TeamLogEventDetailsExternalDriveBackupEligibilityStatusCheckedDetails)
        indirect case externalDriveBackupStatusChangedDetails(Dropbox.TeamLogEventDetailsExternalDriveBackupStatusChangedDetails)
        indirect case accountCaptureChangeAvailabilityDetails(Dropbox.TeamLogEventDetailsAccountCaptureChangeAvailabilityDetails)
        indirect case accountCaptureMigrateAccountDetails(Dropbox.TeamLogEventDetailsAccountCaptureMigrateAccountDetails)
        indirect case accountCaptureNotificationEmailsSentDetails(Dropbox.TeamLogEventDetailsAccountCaptureNotificationEmailsSentDetails)
        indirect case accountCaptureRelinquishAccountDetails(Dropbox.TeamLogEventDetailsAccountCaptureRelinquishAccountDetails)
        indirect case disabledDomainInvitesDetails(Dropbox.TeamLogEventDetailsDisabledDomainInvitesDetails)
        indirect case domainInvitesApproveRequestToJoinTeamDetails(Dropbox.TeamLogEventDetailsDomainInvitesApproveRequestToJoinTeamDetails)
        indirect case domainInvitesDeclineRequestToJoinTeamDetails(Dropbox.TeamLogEventDetailsDomainInvitesDeclineRequestToJoinTeamDetails)
        indirect case domainInvitesEmailExistingUsersDetails(Dropbox.TeamLogEventDetailsDomainInvitesEmailExistingUsersDetails)
        indirect case domainInvitesRequestToJoinTeamDetails(Dropbox.TeamLogEventDetailsDomainInvitesRequestToJoinTeamDetails)
        indirect case domainInvitesSetInviteNewUserPrefToNoDetails(Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToNoDetails)
        indirect case domainInvitesSetInviteNewUserPrefToYesDetails(Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToYesDetails)
        indirect case domainVerificationAddDomainFailDetails(Dropbox.TeamLogEventDetailsDomainVerificationAddDomainFailDetails)
        indirect case domainVerificationAddDomainSuccessDetails(Dropbox.TeamLogEventDetailsDomainVerificationAddDomainSuccessDetails)
        indirect case domainVerificationRemoveDomainDetails(Dropbox.TeamLogEventDetailsDomainVerificationRemoveDomainDetails)
        indirect case enabledDomainInvitesDetails(Dropbox.TeamLogEventDetailsEnabledDomainInvitesDetails)
        indirect case encryptedFolderCancelTeamKeyRotationDetails(Dropbox.TeamLogEventDetailsEncryptedFolderCancelTeamKeyRotationDetails)
        indirect case encryptedFolderEnrollBackupKeyDetails(Dropbox.TeamLogEventDetailsEncryptedFolderEnrollBackupKeyDetails)
        indirect case encryptedFolderEnrollClientDetails(Dropbox.TeamLogEventDetailsEncryptedFolderEnrollClientDetails)
        indirect case encryptedFolderEnrollTeamDetails(Dropbox.TeamLogEventDetailsEncryptedFolderEnrollTeamDetails)
        indirect case encryptedFolderFinishTeamUnenrollmentDetails(Dropbox.TeamLogEventDetailsEncryptedFolderFinishTeamUnenrollmentDetails)
        indirect case encryptedFolderInitTeamKeyRotationDetails(Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamKeyRotationDetails)
        indirect case encryptedFolderInitTeamUnenrollmentDetails(Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamUnenrollmentDetails)
        indirect case encryptedFolderRemoveBackupKeyDetails(Dropbox.TeamLogEventDetailsEncryptedFolderRemoveBackupKeyDetails)
        indirect case encryptedFolderRotateTeamKeyDetails(Dropbox.TeamLogEventDetailsEncryptedFolderRotateTeamKeyDetails)
        indirect case encryptedFolderUnenrollClientDetails(Dropbox.TeamLogEventDetailsEncryptedFolderUnenrollClientDetails)
        indirect case teamEncryptionKeyActivateKeyDetails(Dropbox.TeamLogEventDetailsTeamEncryptionKeyActivateKeyDetails)
        indirect case teamEncryptionKeyCancelKeyDeletionDetails(Dropbox.TeamLogEventDetailsTeamEncryptionKeyCancelKeyDeletionDetails)
        indirect case teamEncryptionKeyCreateKeyDetails(Dropbox.TeamLogEventDetailsTeamEncryptionKeyCreateKeyDetails)
        indirect case teamEncryptionKeyDeactivateKeyDetails(Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeactivateKeyDetails)
        indirect case teamEncryptionKeyDeleteKeyDetails(Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeleteKeyDetails)
        indirect case teamEncryptionKeyDisableKeyDetails(Dropbox.TeamLogEventDetailsTeamEncryptionKeyDisableKeyDetails)
        indirect case teamEncryptionKeyEnableKeyDetails(Dropbox.TeamLogEventDetailsTeamEncryptionKeyEnableKeyDetails)
        indirect case teamEncryptionKeyRotateKeyDetails(Dropbox.TeamLogEventDetailsTeamEncryptionKeyRotateKeyDetails)
        indirect case teamEncryptionKeyScheduleKeyDeletionDetails(Dropbox.TeamLogEventDetailsTeamEncryptionKeyScheduleKeyDeletionDetails)
        indirect case applyNamingConventionDetails(Dropbox.TeamLogEventDetailsApplyNamingConventionDetails)
        indirect case createFolderDetails(Dropbox.TeamLogEventDetailsCreateFolderDetails)
        indirect case fileAddDetails(Dropbox.TeamLogEventDetailsFileAddDetails)
        indirect case fileAddFromAutomationDetails(Dropbox.TeamLogEventDetailsFileAddFromAutomationDetails)
        indirect case fileCopyDetails(Dropbox.TeamLogEventDetailsFileCopyDetails)
        indirect case fileDeleteDetails(Dropbox.TeamLogEventDetailsFileDeleteDetails)
        indirect case fileDownloadDetails(Dropbox.TeamLogEventDetailsFileDownloadDetails)
        indirect case fileEditDetails(Dropbox.TeamLogEventDetailsFileEditDetails)
        indirect case fileGetCopyReferenceDetails(Dropbox.TeamLogEventDetailsFileGetCopyReferenceDetails)
        indirect case fileLockingLockStatusChangedDetails(Dropbox.TeamLogEventDetailsFileLockingLockStatusChangedDetails)
        indirect case fileMoveDetails(Dropbox.TeamLogEventDetailsFileMoveDetails)
        indirect case filePermanentlyDeleteDetails(Dropbox.TeamLogEventDetailsFilePermanentlyDeleteDetails)
        indirect case filePreviewDetails(Dropbox.TeamLogEventDetailsFilePreviewDetails)
        indirect case fileRenameDetails(Dropbox.TeamLogEventDetailsFileRenameDetails)
        indirect case fileRestoreDetails(Dropbox.TeamLogEventDetailsFileRestoreDetails)
        indirect case fileRevertDetails(Dropbox.TeamLogEventDetailsFileRevertDetails)
        indirect case fileRollbackChangesDetails(Dropbox.TeamLogEventDetailsFileRollbackChangesDetails)
        indirect case fileSaveCopyReferenceDetails(Dropbox.TeamLogEventDetailsFileSaveCopyReferenceDetails)
        indirect case folderOverviewDescriptionChangedDetails(Dropbox.TeamLogEventDetailsFolderOverviewDescriptionChangedDetails)
        indirect case folderOverviewItemPinnedDetails(Dropbox.TeamLogEventDetailsFolderOverviewItemPinnedDetails)
        indirect case folderOverviewItemUnpinnedDetails(Dropbox.TeamLogEventDetailsFolderOverviewItemUnpinnedDetails)
        indirect case mediaHubFileDownloadedDetails(Dropbox.TeamLogEventDetailsMediaHubFileDownloadedDetails)
        indirect case objectLabelAddedDetails(Dropbox.TeamLogEventDetailsObjectLabelAddedDetails)
        indirect case objectLabelRemovedDetails(Dropbox.TeamLogEventDetailsObjectLabelRemovedDetails)
        indirect case objectLabelUpdatedValueDetails(Dropbox.TeamLogEventDetailsObjectLabelUpdatedValueDetails)
        indirect case organizeFolderWithTidyDetails(Dropbox.TeamLogEventDetailsOrganizeFolderWithTidyDetails)
        indirect case replayFileDeleteDetails(Dropbox.TeamLogEventDetailsReplayFileDeleteDetails)
        indirect case replayFileDownloadedDetails(Dropbox.TeamLogEventDetailsReplayFileDownloadedDetails)
        indirect case replayTeamProjectCreatedDetails(Dropbox.TeamLogEventDetailsReplayTeamProjectCreatedDetails)
        indirect case rewindFolderDetails(Dropbox.TeamLogEventDetailsRewindFolderDetails)
        indirect case undoNamingConventionDetails(Dropbox.TeamLogEventDetailsUndoNamingConventionDetails)
        indirect case undoOrganizeFolderWithTidyDetails(Dropbox.TeamLogEventDetailsUndoOrganizeFolderWithTidyDetails)
        indirect case userTagsAddedDetails(Dropbox.TeamLogEventDetailsUserTagsAddedDetails)
        indirect case userTagsRemovedDetails(Dropbox.TeamLogEventDetailsUserTagsRemovedDetails)
        indirect case emailIngestReceiveFileDetails(Dropbox.TeamLogEventDetailsEmailIngestReceiveFileDetails)
        indirect case fileRequestAutoCloseDetails(Dropbox.TeamLogEventDetailsFileRequestAutoCloseDetails)
        indirect case fileRequestChangeDetails(Dropbox.TeamLogEventDetailsFileRequestChangeDetails)
        indirect case fileRequestCloseDetails(Dropbox.TeamLogEventDetailsFileRequestCloseDetails)
        indirect case fileRequestCreateDetails(Dropbox.TeamLogEventDetailsFileRequestCreateDetails)
        indirect case fileRequestDeleteDetails(Dropbox.TeamLogEventDetailsFileRequestDeleteDetails)
        indirect case fileRequestReceiveFileDetails(Dropbox.TeamLogEventDetailsFileRequestReceiveFileDetails)
        indirect case groupAddExternalIdDetails(Dropbox.TeamLogEventDetailsGroupAddExternalIdDetails)
        indirect case groupAddMemberDetails(Dropbox.TeamLogEventDetailsGroupAddMemberDetails)
        indirect case groupChangeExternalIdDetails(Dropbox.TeamLogEventDetailsGroupChangeExternalIdDetails)
        indirect case groupChangeManagementTypeDetails(Dropbox.TeamLogEventDetailsGroupChangeManagementTypeDetails)
        indirect case groupChangeMemberRoleDetails(Dropbox.TeamLogEventDetailsGroupChangeMemberRoleDetails)
        indirect case groupCreateDetails(Dropbox.TeamLogEventDetailsGroupCreateDetails)
        indirect case groupDeleteDetails(Dropbox.TeamLogEventDetailsGroupDeleteDetails)
        indirect case groupDescriptionUpdatedDetails(Dropbox.TeamLogEventDetailsGroupDescriptionUpdatedDetails)
        indirect case groupExternalSharingSettingOverrideChangedDetails(Dropbox.TeamLogEventDetailsGroupExternalSharingSettingOverrideChangedDetails)
        indirect case groupJoinPolicyUpdatedDetails(Dropbox.TeamLogEventDetailsGroupJoinPolicyUpdatedDetails)
        indirect case groupMovedDetails(Dropbox.TeamLogEventDetailsGroupMovedDetails)
        indirect case groupRemoveExternalIdDetails(Dropbox.TeamLogEventDetailsGroupRemoveExternalIdDetails)
        indirect case groupRemoveMemberDetails(Dropbox.TeamLogEventDetailsGroupRemoveMemberDetails)
        indirect case groupRenameDetails(Dropbox.TeamLogEventDetailsGroupRenameDetails)
        indirect case accountLockOrUnlockedDetails(Dropbox.TeamLogEventDetailsAccountLockOrUnlockedDetails)
        indirect case emmErrorDetails(Dropbox.TeamLogEventDetailsEmmErrorDetails)
        indirect case guestAdminSignedInViaTrustedTeamsDetails(Dropbox.TeamLogEventDetailsGuestAdminSignedInViaTrustedTeamsDetails)
        indirect case guestAdminSignedOutViaTrustedTeamsDetails(Dropbox.TeamLogEventDetailsGuestAdminSignedOutViaTrustedTeamsDetails)
        indirect case loginFailDetails(Dropbox.TeamLogEventDetailsLoginFailDetails)
        indirect case loginSuccessDetails(Dropbox.TeamLogEventDetailsLoginSuccessDetails)
        indirect case logoutDetails(Dropbox.TeamLogEventDetailsLogoutDetails)
        indirect case resellerSupportSessionEndDetails(Dropbox.TeamLogEventDetailsResellerSupportSessionEndDetails)
        indirect case resellerSupportSessionStartDetails(Dropbox.TeamLogEventDetailsResellerSupportSessionStartDetails)
        indirect case signInAsSessionEndDetails(Dropbox.TeamLogEventDetailsSignInAsSessionEndDetails)
        indirect case signInAsSessionStartDetails(Dropbox.TeamLogEventDetailsSignInAsSessionStartDetails)
        indirect case ssoErrorDetails(Dropbox.TeamLogEventDetailsSsoErrorDetails)
        indirect case addonAssignedDetails(Dropbox.TeamLogEventDetailsAddonAssignedDetails)
        indirect case addonRemovedDetails(Dropbox.TeamLogEventDetailsAddonRemovedDetails)
        indirect case backupAdminInvitationSentDetails(Dropbox.TeamLogEventDetailsBackupAdminInvitationSentDetails)
        indirect case backupInvitationOpenedDetails(Dropbox.TeamLogEventDetailsBackupInvitationOpenedDetails)
        indirect case createTeamInviteLinkDetails(Dropbox.TeamLogEventDetailsCreateTeamInviteLinkDetails)
        indirect case deleteTeamInviteLinkDetails(Dropbox.TeamLogEventDetailsDeleteTeamInviteLinkDetails)
        indirect case memberAddExternalIdDetails(Dropbox.TeamLogEventDetailsMemberAddExternalIdDetails)
        indirect case memberAddNameDetails(Dropbox.TeamLogEventDetailsMemberAddNameDetails)
        indirect case memberChangeAdminRoleDetails(Dropbox.TeamLogEventDetailsMemberChangeAdminRoleDetails)
        indirect case memberChangeEmailDetails(Dropbox.TeamLogEventDetailsMemberChangeEmailDetails)
        indirect case memberChangeExternalIdDetails(Dropbox.TeamLogEventDetailsMemberChangeExternalIdDetails)
        indirect case memberChangeMembershipTypeDetails(Dropbox.TeamLogEventDetailsMemberChangeMembershipTypeDetails)
        indirect case memberChangeNameDetails(Dropbox.TeamLogEventDetailsMemberChangeNameDetails)
        indirect case memberChangeResellerRoleDetails(Dropbox.TeamLogEventDetailsMemberChangeResellerRoleDetails)
        indirect case memberChangeStatusDetails(Dropbox.TeamLogEventDetailsMemberChangeStatusDetails)
        indirect case memberDeleteManualContactsDetails(Dropbox.TeamLogEventDetailsMemberDeleteManualContactsDetails)
        indirect case memberDeleteProfilePhotoDetails(Dropbox.TeamLogEventDetailsMemberDeleteProfilePhotoDetails)
        indirect case memberFolderContentsAccessedDetails(Dropbox.TeamLogEventDetailsMemberFolderContentsAccessedDetails)
        indirect case memberPermanentlyDeleteAccountContentsDetails(Dropbox.TeamLogEventDetailsMemberPermanentlyDeleteAccountContentsDetails)
        indirect case memberRemoveExternalIdDetails(Dropbox.TeamLogEventDetailsMemberRemoveExternalIdDetails)
        indirect case memberSetProfilePhotoDetails(Dropbox.TeamLogEventDetailsMemberSetProfilePhotoDetails)
        indirect case memberSpaceLimitsAddCustomQuotaDetails(Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddCustomQuotaDetails)
        indirect case memberSpaceLimitsChangeCustomQuotaDetails(Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCustomQuotaDetails)
        indirect case memberSpaceLimitsChangeStatusDetails(Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeStatusDetails)
        indirect case memberSpaceLimitsRemoveCustomQuotaDetails(Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveCustomQuotaDetails)
        indirect case memberSuggestDetails(Dropbox.TeamLogEventDetailsMemberSuggestDetails)
        indirect case memberTransferAccountContentsDetails(Dropbox.TeamLogEventDetailsMemberTransferAccountContentsDetails)
        indirect case pendingSecondaryEmailAddedDetails(Dropbox.TeamLogEventDetailsPendingSecondaryEmailAddedDetails)
        indirect case productAssignedToMemberDetails(Dropbox.TeamLogEventDetailsProductAssignedToMemberDetails)
        indirect case productRemovedFromMemberDetails(Dropbox.TeamLogEventDetailsProductRemovedFromMemberDetails)
        indirect case secondaryEmailDeletedDetails(Dropbox.TeamLogEventDetailsSecondaryEmailDeletedDetails)
        indirect case secondaryEmailVerifiedDetails(Dropbox.TeamLogEventDetailsSecondaryEmailVerifiedDetails)
        indirect case secondaryMailsPolicyChangedDetails(Dropbox.TeamLogEventDetailsSecondaryMailsPolicyChangedDetails)
        indirect case binderAddPageDetails(Dropbox.TeamLogEventDetailsBinderAddPageDetails)
        indirect case binderAddSectionDetails(Dropbox.TeamLogEventDetailsBinderAddSectionDetails)
        indirect case binderRemovePageDetails(Dropbox.TeamLogEventDetailsBinderRemovePageDetails)
        indirect case binderRemoveSectionDetails(Dropbox.TeamLogEventDetailsBinderRemoveSectionDetails)
        indirect case binderRenamePageDetails(Dropbox.TeamLogEventDetailsBinderRenamePageDetails)
        indirect case binderRenameSectionDetails(Dropbox.TeamLogEventDetailsBinderRenameSectionDetails)
        indirect case binderReorderPageDetails(Dropbox.TeamLogEventDetailsBinderReorderPageDetails)
        indirect case binderReorderSectionDetails(Dropbox.TeamLogEventDetailsBinderReorderSectionDetails)
        indirect case paperContentAddMemberDetails(Dropbox.TeamLogEventDetailsPaperContentAddMemberDetails)
        indirect case paperContentAddToFolderDetails(Dropbox.TeamLogEventDetailsPaperContentAddToFolderDetails)
        indirect case paperContentArchiveDetails(Dropbox.TeamLogEventDetailsPaperContentArchiveDetails)
        indirect case paperContentCreateDetails(Dropbox.TeamLogEventDetailsPaperContentCreateDetails)
        indirect case paperContentPermanentlyDeleteDetails(Dropbox.TeamLogEventDetailsPaperContentPermanentlyDeleteDetails)
        indirect case paperContentRemoveFromFolderDetails(Dropbox.TeamLogEventDetailsPaperContentRemoveFromFolderDetails)
        indirect case paperContentRemoveMemberDetails(Dropbox.TeamLogEventDetailsPaperContentRemoveMemberDetails)
        indirect case paperContentRenameDetails(Dropbox.TeamLogEventDetailsPaperContentRenameDetails)
        indirect case paperContentRestoreDetails(Dropbox.TeamLogEventDetailsPaperContentRestoreDetails)
        indirect case paperDocAddCommentDetails(Dropbox.TeamLogEventDetailsPaperDocAddCommentDetails)
        indirect case paperDocChangeMemberRoleDetails(Dropbox.TeamLogEventDetailsPaperDocChangeMemberRoleDetails)
        indirect case paperDocChangeSharingPolicyDetails(Dropbox.TeamLogEventDetailsPaperDocChangeSharingPolicyDetails)
        indirect case paperDocChangeSubscriptionDetails(Dropbox.TeamLogEventDetailsPaperDocChangeSubscriptionDetails)
        indirect case paperDocDeletedDetails(Dropbox.TeamLogEventDetailsPaperDocDeletedDetails)
        indirect case paperDocDeleteCommentDetails(Dropbox.TeamLogEventDetailsPaperDocDeleteCommentDetails)
        indirect case paperDocDownloadDetails(Dropbox.TeamLogEventDetailsPaperDocDownloadDetails)
        indirect case paperDocEditDetails(Dropbox.TeamLogEventDetailsPaperDocEditDetails)
        indirect case paperDocEditCommentDetails(Dropbox.TeamLogEventDetailsPaperDocEditCommentDetails)
        indirect case paperDocFollowedDetails(Dropbox.TeamLogEventDetailsPaperDocFollowedDetails)
        indirect case paperDocMentionDetails(Dropbox.TeamLogEventDetailsPaperDocMentionDetails)
        indirect case paperDocOwnershipChangedDetails(Dropbox.TeamLogEventDetailsPaperDocOwnershipChangedDetails)
        indirect case paperDocRequestAccessDetails(Dropbox.TeamLogEventDetailsPaperDocRequestAccessDetails)
        indirect case paperDocResolveCommentDetails(Dropbox.TeamLogEventDetailsPaperDocResolveCommentDetails)
        indirect case paperDocRevertDetails(Dropbox.TeamLogEventDetailsPaperDocRevertDetails)
        indirect case paperDocSlackShareDetails(Dropbox.TeamLogEventDetailsPaperDocSlackShareDetails)
        indirect case paperDocTeamInviteDetails(Dropbox.TeamLogEventDetailsPaperDocTeamInviteDetails)
        indirect case paperDocTrashedDetails(Dropbox.TeamLogEventDetailsPaperDocTrashedDetails)
        indirect case paperDocUnresolveCommentDetails(Dropbox.TeamLogEventDetailsPaperDocUnresolveCommentDetails)
        indirect case paperDocUntrashedDetails(Dropbox.TeamLogEventDetailsPaperDocUntrashedDetails)
        indirect case paperDocViewDetails(Dropbox.TeamLogEventDetailsPaperDocViewDetails)
        indirect case paperExternalViewAllowDetails(Dropbox.TeamLogEventDetailsPaperExternalViewAllowDetails)
        indirect case paperExternalViewDefaultTeamDetails(Dropbox.TeamLogEventDetailsPaperExternalViewDefaultTeamDetails)
        indirect case paperExternalViewForbidDetails(Dropbox.TeamLogEventDetailsPaperExternalViewForbidDetails)
        indirect case paperFolderChangeSubscriptionDetails(Dropbox.TeamLogEventDetailsPaperFolderChangeSubscriptionDetails)
        indirect case paperFolderDeletedDetails(Dropbox.TeamLogEventDetailsPaperFolderDeletedDetails)
        indirect case paperFolderFollowedDetails(Dropbox.TeamLogEventDetailsPaperFolderFollowedDetails)
        indirect case paperFolderTeamInviteDetails(Dropbox.TeamLogEventDetailsPaperFolderTeamInviteDetails)
        indirect case paperPublishedLinkChangePermissionDetails(Dropbox.TeamLogEventDetailsPaperPublishedLinkChangePermissionDetails)
        indirect case paperPublishedLinkCreateDetails(Dropbox.TeamLogEventDetailsPaperPublishedLinkCreateDetails)
        indirect case paperPublishedLinkDisabledDetails(Dropbox.TeamLogEventDetailsPaperPublishedLinkDisabledDetails)
        indirect case paperPublishedLinkViewDetails(Dropbox.TeamLogEventDetailsPaperPublishedLinkViewDetails)
        indirect case passwordChangeDetails(Dropbox.TeamLogEventDetailsPasswordChangeDetails)
        indirect case passwordResetDetails(Dropbox.TeamLogEventDetailsPasswordResetDetails)
        indirect case passwordResetAllDetails(Dropbox.TeamLogEventDetailsPasswordResetAllDetails)
        indirect case protectActionAddCollaboratorDetails(Dropbox.TeamLogEventDetailsProtectActionAddCollaboratorDetails)
        indirect case protectActionAddLinkDetails(Dropbox.TeamLogEventDetailsProtectActionAddLinkDetails)
        indirect case protectActionDeleteDetails(Dropbox.TeamLogEventDetailsProtectActionDeleteDetails)
        indirect case protectActionExportDetails(Dropbox.TeamLogEventDetailsProtectActionExportDetails)
        indirect case protectActionRemoveCollaboratorDetails(Dropbox.TeamLogEventDetailsProtectActionRemoveCollaboratorDetails)
        indirect case protectActionRemoveDomainsDetails(Dropbox.TeamLogEventDetailsProtectActionRemoveDomainsDetails)
        indirect case protectActionRemoveLinkDetails(Dropbox.TeamLogEventDetailsProtectActionRemoveLinkDetails)
        indirect case protectActionStopSharingDetails(Dropbox.TeamLogEventDetailsProtectActionStopSharingDetails)
        indirect case protectCustomDataTypeCreatedDetails(Dropbox.TeamLogEventDetailsProtectCustomDataTypeCreatedDetails)
        indirect case protectCustomDataTypeDeletedDetails(Dropbox.TeamLogEventDetailsProtectCustomDataTypeDeletedDetails)
        indirect case protectCustomDataTypeDisabledDetails(Dropbox.TeamLogEventDetailsProtectCustomDataTypeDisabledDetails)
        indirect case protectCustomDataTypeEnabledDetails(Dropbox.TeamLogEventDetailsProtectCustomDataTypeEnabledDetails)
        indirect case protectCustomDataTypeModifiedDetails(Dropbox.TeamLogEventDetailsProtectCustomDataTypeModifiedDetails)
        indirect case protectInternalDomainsChangedDetails(Dropbox.TeamLogEventDetailsProtectInternalDomainsChangedDetails)
        indirect case protectPolicyActivatedDetails(Dropbox.TeamLogEventDetailsProtectPolicyActivatedDetails)
        indirect case protectPolicyDeactivatedDetails(Dropbox.TeamLogEventDetailsProtectPolicyDeactivatedDetails)
        indirect case protectPolicyScheduledDetails(Dropbox.TeamLogEventDetailsProtectPolicyScheduledDetails)
        indirect case protectPolicyUpdatedDetails(Dropbox.TeamLogEventDetailsProtectPolicyUpdatedDetails)
        indirect case protectReportViewDetails(Dropbox.TeamLogEventDetailsProtectReportViewDetails)
        indirect case protectTrustedCollaboratorsListCreatedDetails(Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListCreatedDetails)
        indirect case protectTrustedCollaboratorsListDeletedDetails(Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListDeletedDetails)
        indirect case protectTrustedCollaboratorsListModifiedDetails(Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListModifiedDetails)
        indirect case classificationCreateReportDetails(Dropbox.TeamLogEventDetailsClassificationCreateReportDetails)
        indirect case classificationCreateReportFailDetails(Dropbox.TeamLogEventDetailsClassificationCreateReportFailDetails)
        indirect case emmCreateExceptionsReportDetails(Dropbox.TeamLogEventDetailsEmmCreateExceptionsReportDetails)
        indirect case emmCreateUsageReportDetails(Dropbox.TeamLogEventDetailsEmmCreateUsageReportDetails)
        indirect case exportMembersReportDetails(Dropbox.TeamLogEventDetailsExportMembersReportDetails)
        indirect case exportMembersReportFailDetails(Dropbox.TeamLogEventDetailsExportMembersReportFailDetails)
        indirect case externalSharingCreateReportDetails(Dropbox.TeamLogEventDetailsExternalSharingCreateReportDetails)
        indirect case externalSharingReportFailedDetails(Dropbox.TeamLogEventDetailsExternalSharingReportFailedDetails)
        indirect case memberAccessDetailsCreateReportDetails(Dropbox.TeamLogEventDetailsMemberAccessDetailsCreateReportDetails)
        indirect case memberAccessDetailsCreateReportFailedDetails(Dropbox.TeamLogEventDetailsMemberAccessDetailsCreateReportFailedDetails)
        indirect case noExpirationLinkGenCreateReportDetails(Dropbox.TeamLogEventDetailsNoExpirationLinkGenCreateReportDetails)
        indirect case noExpirationLinkGenReportFailedDetails(Dropbox.TeamLogEventDetailsNoExpirationLinkGenReportFailedDetails)
        indirect case noPasswordLinkGenCreateReportDetails(Dropbox.TeamLogEventDetailsNoPasswordLinkGenCreateReportDetails)
        indirect case noPasswordLinkGenReportFailedDetails(Dropbox.TeamLogEventDetailsNoPasswordLinkGenReportFailedDetails)
        indirect case noPasswordLinkViewCreateReportDetails(Dropbox.TeamLogEventDetailsNoPasswordLinkViewCreateReportDetails)
        indirect case noPasswordLinkViewReportFailedDetails(Dropbox.TeamLogEventDetailsNoPasswordLinkViewReportFailedDetails)
        indirect case outdatedLinkViewCreateReportDetails(Dropbox.TeamLogEventDetailsOutdatedLinkViewCreateReportDetails)
        indirect case outdatedLinkViewReportFailedDetails(Dropbox.TeamLogEventDetailsOutdatedLinkViewReportFailedDetails)
        indirect case paperAdminExportStartDetails(Dropbox.TeamLogEventDetailsPaperAdminExportStartDetails)
        indirect case ransomwareAlertCreateReportDetails(Dropbox.TeamLogEventDetailsRansomwareAlertCreateReportDetails)
        indirect case ransomwareAlertCreateReportFailedDetails(Dropbox.TeamLogEventDetailsRansomwareAlertCreateReportFailedDetails)
        indirect case sharedFoldersCreateReportDetails(Dropbox.TeamLogEventDetailsSharedFoldersCreateReportDetails)
        indirect case sharedFoldersCreateReportFailedDetails(Dropbox.TeamLogEventDetailsSharedFoldersCreateReportFailedDetails)
        indirect case smartSyncCreateAdminPrivilegeReportDetails(Dropbox.TeamLogEventDetailsSmartSyncCreateAdminPrivilegeReportDetails)
        indirect case teamActivityCreateReportDetails(Dropbox.TeamLogEventDetailsTeamActivityCreateReportDetails)
        indirect case teamActivityCreateReportFailDetails(Dropbox.TeamLogEventDetailsTeamActivityCreateReportFailDetails)
        indirect case teamFoldersCreateReportDetails(Dropbox.TeamLogEventDetailsTeamFoldersCreateReportDetails)
        indirect case teamFoldersCreateReportFailedDetails(Dropbox.TeamLogEventDetailsTeamFoldersCreateReportFailedDetails)
        indirect case teamStorageCreateReportDetails(Dropbox.TeamLogEventDetailsTeamStorageCreateReportDetails)
        indirect case teamStorageCreateReportFailedDetails(Dropbox.TeamLogEventDetailsTeamStorageCreateReportFailedDetails)
        indirect case collectionShareDetails(Dropbox.TeamLogEventDetailsCollectionShareDetails)
        indirect case fileTransfersFileAddDetails(Dropbox.TeamLogEventDetailsFileTransfersFileAddDetails)
        indirect case fileTransfersTransferDeleteDetails(Dropbox.TeamLogEventDetailsFileTransfersTransferDeleteDetails)
        indirect case fileTransfersTransferDownloadDetails(Dropbox.TeamLogEventDetailsFileTransfersTransferDownloadDetails)
        indirect case fileTransfersTransferSendDetails(Dropbox.TeamLogEventDetailsFileTransfersTransferSendDetails)
        indirect case fileTransfersTransferViewDetails(Dropbox.TeamLogEventDetailsFileTransfersTransferViewDetails)
        indirect case mediaHubProjectTeamAddDetails(Dropbox.TeamLogEventDetailsMediaHubProjectTeamAddDetails)
        indirect case mediaHubProjectTeamDeleteDetails(Dropbox.TeamLogEventDetailsMediaHubProjectTeamDeleteDetails)
        indirect case mediaHubProjectTeamRoleChangedDetails(Dropbox.TeamLogEventDetailsMediaHubProjectTeamRoleChangedDetails)
        indirect case mediaHubSharedLinkAudienceChangedDetails(Dropbox.TeamLogEventDetailsMediaHubSharedLinkAudienceChangedDetails)
        indirect case mediaHubSharedLinkCreatedDetails(Dropbox.TeamLogEventDetailsMediaHubSharedLinkCreatedDetails)
        indirect case mediaHubSharedLinkDownloadSettingChangedDetails(Dropbox.TeamLogEventDetailsMediaHubSharedLinkDownloadSettingChangedDetails)
        indirect case mediaHubSharedLinkRevokedDetails(Dropbox.TeamLogEventDetailsMediaHubSharedLinkRevokedDetails)
        indirect case noteAclInviteOnlyDetails(Dropbox.TeamLogEventDetailsNoteAclInviteOnlyDetails)
        indirect case noteAclLinkDetails(Dropbox.TeamLogEventDetailsNoteAclLinkDetails)
        indirect case noteAclTeamLinkDetails(Dropbox.TeamLogEventDetailsNoteAclTeamLinkDetails)
        indirect case noteSharedDetails(Dropbox.TeamLogEventDetailsNoteSharedDetails)
        indirect case noteShareReceiveDetails(Dropbox.TeamLogEventDetailsNoteShareReceiveDetails)
        indirect case openNoteSharedDetails(Dropbox.TeamLogEventDetailsOpenNoteSharedDetails)
        indirect case replayFileSharedLinkCreatedDetails(Dropbox.TeamLogEventDetailsReplayFileSharedLinkCreatedDetails)
        indirect case replayFileSharedLinkModifiedDetails(Dropbox.TeamLogEventDetailsReplayFileSharedLinkModifiedDetails)
        indirect case replayProjectTeamAddDetails(Dropbox.TeamLogEventDetailsReplayProjectTeamAddDetails)
        indirect case replayProjectTeamDeleteDetails(Dropbox.TeamLogEventDetailsReplayProjectTeamDeleteDetails)
        indirect case sendAndTrackFileAddedDetails(Dropbox.TeamLogEventDetailsSendAndTrackFileAddedDetails)
        indirect case sendAndTrackFileRenamedDetails(Dropbox.TeamLogEventDetailsSendAndTrackFileRenamedDetails)
        indirect case sendAndTrackFileUpdatedDetails(Dropbox.TeamLogEventDetailsSendAndTrackFileUpdatedDetails)
        indirect case sendAndTrackLinkCreatedDetails(Dropbox.TeamLogEventDetailsSendAndTrackLinkCreatedDetails)
        indirect case sendAndTrackLinkDeletedDetails(Dropbox.TeamLogEventDetailsSendAndTrackLinkDeletedDetails)
        indirect case sendAndTrackLinkUpdatedDetails(Dropbox.TeamLogEventDetailsSendAndTrackLinkUpdatedDetails)
        indirect case sendAndTrackLinkViewedDetails(Dropbox.TeamLogEventDetailsSendAndTrackLinkViewedDetails)
        indirect case sendAndTrackRemovedFileAndAssociatedLinksDetails(Dropbox.TeamLogEventDetailsSendAndTrackRemovedFileAndAssociatedLinksDetails)
        indirect case sfAddGroupDetails(Dropbox.TeamLogEventDetailsSfAddGroupDetails)
        indirect case sfAllowNonMembersToViewSharedLinksDetails(Dropbox.TeamLogEventDetailsSfAllowNonMembersToViewSharedLinksDetails)
        indirect case sfExternalInviteWarnDetails(Dropbox.TeamLogEventDetailsSfExternalInviteWarnDetails)
        indirect case sfFbInviteDetails(Dropbox.TeamLogEventDetailsSfFbInviteDetails)
        indirect case sfFbInviteChangeRoleDetails(Dropbox.TeamLogEventDetailsSfFbInviteChangeRoleDetails)
        indirect case sfFbUninviteDetails(Dropbox.TeamLogEventDetailsSfFbUninviteDetails)
        indirect case sfInviteGroupDetails(Dropbox.TeamLogEventDetailsSfInviteGroupDetails)
        indirect case sfTeamGrantAccessDetails(Dropbox.TeamLogEventDetailsSfTeamGrantAccessDetails)
        indirect case sfTeamInviteDetails(Dropbox.TeamLogEventDetailsSfTeamInviteDetails)
        indirect case sfTeamInviteChangeRoleDetails(Dropbox.TeamLogEventDetailsSfTeamInviteChangeRoleDetails)
        indirect case sfTeamJoinDetails(Dropbox.TeamLogEventDetailsSfTeamJoinDetails)
        indirect case sfTeamJoinFromOobLinkDetails(Dropbox.TeamLogEventDetailsSfTeamJoinFromOobLinkDetails)
        indirect case sfTeamUninviteDetails(Dropbox.TeamLogEventDetailsSfTeamUninviteDetails)
        indirect case sharedContentAddInviteesDetails(Dropbox.TeamLogEventDetailsSharedContentAddInviteesDetails)
        indirect case sharedContentAddLinkExpiryDetails(Dropbox.TeamLogEventDetailsSharedContentAddLinkExpiryDetails)
        indirect case sharedContentAddLinkPasswordDetails(Dropbox.TeamLogEventDetailsSharedContentAddLinkPasswordDetails)
        indirect case sharedContentAddMemberDetails(Dropbox.TeamLogEventDetailsSharedContentAddMemberDetails)
        indirect case sharedContentChangeDownloadsPolicyDetails(Dropbox.TeamLogEventDetailsSharedContentChangeDownloadsPolicyDetails)
        indirect case sharedContentChangeInviteeRoleDetails(Dropbox.TeamLogEventDetailsSharedContentChangeInviteeRoleDetails)
        indirect case sharedContentChangeLinkAudienceDetails(Dropbox.TeamLogEventDetailsSharedContentChangeLinkAudienceDetails)
        indirect case sharedContentChangeLinkExpiryDetails(Dropbox.TeamLogEventDetailsSharedContentChangeLinkExpiryDetails)
        indirect case sharedContentChangeLinkPasswordDetails(Dropbox.TeamLogEventDetailsSharedContentChangeLinkPasswordDetails)
        indirect case sharedContentChangeMemberRoleDetails(Dropbox.TeamLogEventDetailsSharedContentChangeMemberRoleDetails)
        indirect case sharedContentChangeViewerInfoPolicyDetails(Dropbox.TeamLogEventDetailsSharedContentChangeViewerInfoPolicyDetails)
        indirect case sharedContentClaimInvitationDetails(Dropbox.TeamLogEventDetailsSharedContentClaimInvitationDetails)
        indirect case sharedContentCopyDetails(Dropbox.TeamLogEventDetailsSharedContentCopyDetails)
        indirect case sharedContentDownloadDetails(Dropbox.TeamLogEventDetailsSharedContentDownloadDetails)
        indirect case sharedContentRelinquishMembershipDetails(Dropbox.TeamLogEventDetailsSharedContentRelinquishMembershipDetails)
        indirect case sharedContentRemoveInviteesDetails(Dropbox.TeamLogEventDetailsSharedContentRemoveInviteesDetails)
        indirect case sharedContentRemoveLinkExpiryDetails(Dropbox.TeamLogEventDetailsSharedContentRemoveLinkExpiryDetails)
        indirect case sharedContentRemoveLinkPasswordDetails(Dropbox.TeamLogEventDetailsSharedContentRemoveLinkPasswordDetails)
        indirect case sharedContentRemoveMemberDetails(Dropbox.TeamLogEventDetailsSharedContentRemoveMemberDetails)
        indirect case sharedContentRequestAccessDetails(Dropbox.TeamLogEventDetailsSharedContentRequestAccessDetails)
        indirect case sharedContentRestoreInviteesDetails(Dropbox.TeamLogEventDetailsSharedContentRestoreInviteesDetails)
        indirect case sharedContentRestoreMemberDetails(Dropbox.TeamLogEventDetailsSharedContentRestoreMemberDetails)
        indirect case sharedContentUnshareDetails(Dropbox.TeamLogEventDetailsSharedContentUnshareDetails)
        indirect case sharedContentViewDetails(Dropbox.TeamLogEventDetailsSharedContentViewDetails)
        indirect case sharedFolderChangeLinkPolicyDetails(Dropbox.TeamLogEventDetailsSharedFolderChangeLinkPolicyDetails)
        indirect case sharedFolderChangeMembersInheritancePolicyDetails(Dropbox.TeamLogEventDetailsSharedFolderChangeMembersInheritancePolicyDetails)
        indirect case sharedFolderChangeMembersManagementPolicyDetails(Dropbox.TeamLogEventDetailsSharedFolderChangeMembersManagementPolicyDetails)
        indirect case sharedFolderChangeMembersPolicyDetails(Dropbox.TeamLogEventDetailsSharedFolderChangeMembersPolicyDetails)
        indirect case sharedFolderCreateDetails(Dropbox.TeamLogEventDetailsSharedFolderCreateDetails)
        indirect case sharedFolderDeclineInvitationDetails(Dropbox.TeamLogEventDetailsSharedFolderDeclineInvitationDetails)
        indirect case sharedFolderMountDetails(Dropbox.TeamLogEventDetailsSharedFolderMountDetails)
        indirect case sharedFolderNestDetails(Dropbox.TeamLogEventDetailsSharedFolderNestDetails)
        indirect case sharedFolderTransferMembershipDetails(Dropbox.TeamLogEventDetailsSharedFolderTransferMembershipDetails)
        indirect case sharedFolderTransferOwnershipDetails(Dropbox.TeamLogEventDetailsSharedFolderTransferOwnershipDetails)
        indirect case sharedFolderUnmountDetails(Dropbox.TeamLogEventDetailsSharedFolderUnmountDetails)
        indirect case sharedLinkAddExpiryDetails(Dropbox.TeamLogEventDetailsSharedLinkAddExpiryDetails)
        indirect case sharedLinkChangeExpiryDetails(Dropbox.TeamLogEventDetailsSharedLinkChangeExpiryDetails)
        indirect case sharedLinkChangeVisibilityDetails(Dropbox.TeamLogEventDetailsSharedLinkChangeVisibilityDetails)
        indirect case sharedLinkCopyDetails(Dropbox.TeamLogEventDetailsSharedLinkCopyDetails)
        indirect case sharedLinkCreateDetails(Dropbox.TeamLogEventDetailsSharedLinkCreateDetails)
        indirect case sharedLinkDisableDetails(Dropbox.TeamLogEventDetailsSharedLinkDisableDetails)
        indirect case sharedLinkDownloadDetails(Dropbox.TeamLogEventDetailsSharedLinkDownloadDetails)
        indirect case sharedLinkRemoveExpiryDetails(Dropbox.TeamLogEventDetailsSharedLinkRemoveExpiryDetails)
        indirect case sharedLinkRemoveVisitorDetails(Dropbox.TeamLogEventDetailsSharedLinkRemoveVisitorDetails)
        indirect case sharedLinkSettingsAddExpirationDetails(Dropbox.TeamLogEventDetailsSharedLinkSettingsAddExpirationDetails)
        indirect case sharedLinkSettingsAddPasswordDetails(Dropbox.TeamLogEventDetailsSharedLinkSettingsAddPasswordDetails)
        indirect case sharedLinkSettingsAllowDownloadDisabledDetails(Dropbox.TeamLogEventDetailsSharedLinkSettingsAllowDownloadDisabledDetails)
        indirect case sharedLinkSettingsAllowDownloadEnabledDetails(Dropbox.TeamLogEventDetailsSharedLinkSettingsAllowDownloadEnabledDetails)
        indirect case sharedLinkSettingsChangeAudienceDetails(Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeAudienceDetails)
        indirect case sharedLinkSettingsChangeExpirationDetails(Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeExpirationDetails)
        indirect case sharedLinkSettingsChangePasswordDetails(Dropbox.TeamLogEventDetailsSharedLinkSettingsChangePasswordDetails)
        indirect case sharedLinkSettingsRemoveExpirationDetails(Dropbox.TeamLogEventDetailsSharedLinkSettingsRemoveExpirationDetails)
        indirect case sharedLinkSettingsRemovePasswordDetails(Dropbox.TeamLogEventDetailsSharedLinkSettingsRemovePasswordDetails)
        indirect case sharedLinkShareDetails(Dropbox.TeamLogEventDetailsSharedLinkShareDetails)
        indirect case sharedLinkViewDetails(Dropbox.TeamLogEventDetailsSharedLinkViewDetails)
        indirect case sharedNoteOpenedDetails(Dropbox.TeamLogEventDetailsSharedNoteOpenedDetails)
        indirect case shmodelDisableDownloadsDetails(Dropbox.TeamLogEventDetailsShmodelDisableDownloadsDetails)
        indirect case shmodelEnableDownloadsDetails(Dropbox.TeamLogEventDetailsShmodelEnableDownloadsDetails)
        indirect case shmodelGroupShareDetails(Dropbox.TeamLogEventDetailsShmodelGroupShareDetails)
        indirect case showcaseAccessGrantedDetails(Dropbox.TeamLogEventDetailsShowcaseAccessGrantedDetails)
        indirect case showcaseAddMemberDetails(Dropbox.TeamLogEventDetailsShowcaseAddMemberDetails)
        indirect case showcaseArchivedDetails(Dropbox.TeamLogEventDetailsShowcaseArchivedDetails)
        indirect case showcaseCreatedDetails(Dropbox.TeamLogEventDetailsShowcaseCreatedDetails)
        indirect case showcaseDeleteCommentDetails(Dropbox.TeamLogEventDetailsShowcaseDeleteCommentDetails)
        indirect case showcaseEditedDetails(Dropbox.TeamLogEventDetailsShowcaseEditedDetails)
        indirect case showcaseEditCommentDetails(Dropbox.TeamLogEventDetailsShowcaseEditCommentDetails)
        indirect case showcaseFileAddedDetails(Dropbox.TeamLogEventDetailsShowcaseFileAddedDetails)
        indirect case showcaseFileDownloadDetails(Dropbox.TeamLogEventDetailsShowcaseFileDownloadDetails)
        indirect case showcaseFileRemovedDetails(Dropbox.TeamLogEventDetailsShowcaseFileRemovedDetails)
        indirect case showcaseFileViewDetails(Dropbox.TeamLogEventDetailsShowcaseFileViewDetails)
        indirect case showcasePermanentlyDeletedDetails(Dropbox.TeamLogEventDetailsShowcasePermanentlyDeletedDetails)
        indirect case showcasePostCommentDetails(Dropbox.TeamLogEventDetailsShowcasePostCommentDetails)
        indirect case showcaseRemoveMemberDetails(Dropbox.TeamLogEventDetailsShowcaseRemoveMemberDetails)
        indirect case showcaseRenamedDetails(Dropbox.TeamLogEventDetailsShowcaseRenamedDetails)
        indirect case showcaseRequestAccessDetails(Dropbox.TeamLogEventDetailsShowcaseRequestAccessDetails)
        indirect case showcaseResolveCommentDetails(Dropbox.TeamLogEventDetailsShowcaseResolveCommentDetails)
        indirect case showcaseRestoredDetails(Dropbox.TeamLogEventDetailsShowcaseRestoredDetails)
        indirect case showcaseTrashedDetails(Dropbox.TeamLogEventDetailsShowcaseTrashedDetails)
        indirect case showcaseTrashedDeprecatedDetails(Dropbox.TeamLogEventDetailsShowcaseTrashedDeprecatedDetails)
        indirect case showcaseUnresolveCommentDetails(Dropbox.TeamLogEventDetailsShowcaseUnresolveCommentDetails)
        indirect case showcaseUntrashedDetails(Dropbox.TeamLogEventDetailsShowcaseUntrashedDetails)
        indirect case showcaseUntrashedDeprecatedDetails(Dropbox.TeamLogEventDetailsShowcaseUntrashedDeprecatedDetails)
        indirect case showcaseViewDetails(Dropbox.TeamLogEventDetailsShowcaseViewDetails)
        indirect case signSignatureRequestCanceledDetails(Dropbox.TeamLogEventDetailsSignSignatureRequestCanceledDetails)
        indirect case signSignatureRequestCompletedDetails(Dropbox.TeamLogEventDetailsSignSignatureRequestCompletedDetails)
        indirect case signSignatureRequestDeclinedDetails(Dropbox.TeamLogEventDetailsSignSignatureRequestDeclinedDetails)
        indirect case signSignatureRequestOpenedDetails(Dropbox.TeamLogEventDetailsSignSignatureRequestOpenedDetails)
        indirect case signSignatureRequestReminderSentDetails(Dropbox.TeamLogEventDetailsSignSignatureRequestReminderSentDetails)
        indirect case signSignatureRequestSentDetails(Dropbox.TeamLogEventDetailsSignSignatureRequestSentDetails)
        indirect case signTemplateCreatedDetails(Dropbox.TeamLogEventDetailsSignTemplateCreatedDetails)
        indirect case signTemplateSharedDetails(Dropbox.TeamLogEventDetailsSignTemplateSharedDetails)
        indirect case riscSecurityEventDetails(Dropbox.TeamLogEventDetailsRiscSecurityEventDetails)
        indirect case ssoAddCertDetails(Dropbox.TeamLogEventDetailsSsoAddCertDetails)
        indirect case ssoAddLoginUrlDetails(Dropbox.TeamLogEventDetailsSsoAddLoginUrlDetails)
        indirect case ssoAddLogoutUrlDetails(Dropbox.TeamLogEventDetailsSsoAddLogoutUrlDetails)
        indirect case ssoChangeCertDetails(Dropbox.TeamLogEventDetailsSsoChangeCertDetails)
        indirect case ssoChangeLoginUrlDetails(Dropbox.TeamLogEventDetailsSsoChangeLoginUrlDetails)
        indirect case ssoChangeLogoutUrlDetails(Dropbox.TeamLogEventDetailsSsoChangeLogoutUrlDetails)
        indirect case ssoChangeSamlIdentityModeDetails(Dropbox.TeamLogEventDetailsSsoChangeSamlIdentityModeDetails)
        indirect case ssoRemoveCertDetails(Dropbox.TeamLogEventDetailsSsoRemoveCertDetails)
        indirect case ssoRemoveLoginUrlDetails(Dropbox.TeamLogEventDetailsSsoRemoveLoginUrlDetails)
        indirect case ssoRemoveLogoutUrlDetails(Dropbox.TeamLogEventDetailsSsoRemoveLogoutUrlDetails)
        indirect case freezeTeamFolderDetails(Dropbox.TeamLogEventDetailsFreezeTeamFolderDetails)
        indirect case retrieveFrozenFileDetails(Dropbox.TeamLogEventDetailsRetrieveFrozenFileDetails)
        indirect case teamFolderChangeStatusDetails(Dropbox.TeamLogEventDetailsTeamFolderChangeStatusDetails)
        indirect case teamFolderCreateDetails(Dropbox.TeamLogEventDetailsTeamFolderCreateDetails)
        indirect case teamFolderDowngradeDetails(Dropbox.TeamLogEventDetailsTeamFolderDowngradeDetails)
        indirect case teamFolderPermanentlyDeleteDetails(Dropbox.TeamLogEventDetailsTeamFolderPermanentlyDeleteDetails)
        indirect case teamFolderRenameDetails(Dropbox.TeamLogEventDetailsTeamFolderRenameDetails)
        indirect case teamFolderSpaceLimitsChangeCapsTypeDetails(Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeCapsTypeDetails)
        indirect case teamFolderSpaceLimitsChangeLimitDetails(Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeLimitDetails)
        indirect case teamFolderSpaceLimitsChangeNotificationTargetDetails(Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeNotificationTargetDetails)
        indirect case teamSelectiveSyncSettingsChangedDetails(Dropbox.TeamLogEventDetailsTeamSelectiveSyncSettingsChangedDetails)
        indirect case thawTeamFolderDetails(Dropbox.TeamLogEventDetailsThawTeamFolderDetails)
        indirect case accountCaptureChangePolicyDetails(Dropbox.TeamLogEventDetailsAccountCaptureChangePolicyDetails)
        indirect case adminEmailRemindersChangedDetails(Dropbox.TeamLogEventDetailsAdminEmailRemindersChangedDetails)
        indirect case aiThirdPartySharingDropboxBasePolicyChangedDetails(Dropbox.TeamLogEventDetailsAiThirdPartySharingDropboxBasePolicyChangedDetails)
        indirect case allowDownloadDisabledDetails(Dropbox.TeamLogEventDetailsAllowDownloadDisabledDetails)
        indirect case allowDownloadEnabledDetails(Dropbox.TeamLogEventDetailsAllowDownloadEnabledDetails)
        indirect case appleLoginChangePolicyDetails(Dropbox.TeamLogEventDetailsAppleLoginChangePolicyDetails)
        indirect case appPermissionsChangedDetails(Dropbox.TeamLogEventDetailsAppPermissionsChangedDetails)
        indirect case cameraUploadsPolicyChangedDetails(Dropbox.TeamLogEventDetailsCameraUploadsPolicyChangedDetails)
        indirect case captureTeamSpacePolicyChangedDetails(Dropbox.TeamLogEventDetailsCaptureTeamSpacePolicyChangedDetails)
        indirect case captureTranscriptPolicyChangedDetails(Dropbox.TeamLogEventDetailsCaptureTranscriptPolicyChangedDetails)
        indirect case classificationChangePolicyDetails(Dropbox.TeamLogEventDetailsClassificationChangePolicyDetails)
        indirect case computerBackupPolicyChangedDetails(Dropbox.TeamLogEventDetailsComputerBackupPolicyChangedDetails)
        indirect case contentAdministrationPolicyChangedDetails(Dropbox.TeamLogEventDetailsContentAdministrationPolicyChangedDetails)
        indirect case contentDeletionProtectionChangePolicyDetails(Dropbox.TeamLogEventDetailsContentDeletionProtectionChangePolicyDetails)
        indirect case dashExternalSharingPolicyChangedDetails(Dropbox.TeamLogEventDetailsDashExternalSharingPolicyChangedDetails)
        indirect case dataPlacementRestrictionChangePolicyDetails(Dropbox.TeamLogEventDetailsDataPlacementRestrictionChangePolicyDetails)
        indirect case dataPlacementRestrictionSatisfyPolicyDetails(Dropbox.TeamLogEventDetailsDataPlacementRestrictionSatisfyPolicyDetails)
        indirect case defaultTeamFolderSyncPolicyChangedDetails(Dropbox.TeamLogEventDetailsDefaultTeamFolderSyncPolicyChangedDetails)
        indirect case deviceApprovalsAddExceptionDetails(Dropbox.TeamLogEventDetailsDeviceApprovalsAddExceptionDetails)
        indirect case deviceApprovalsChangeDesktopPolicyDetails(Dropbox.TeamLogEventDetailsDeviceApprovalsChangeDesktopPolicyDetails)
        indirect case deviceApprovalsChangeMobilePolicyDetails(Dropbox.TeamLogEventDetailsDeviceApprovalsChangeMobilePolicyDetails)
        indirect case deviceApprovalsChangeOverageActionDetails(Dropbox.TeamLogEventDetailsDeviceApprovalsChangeOverageActionDetails)
        indirect case deviceApprovalsChangeUnlinkActionDetails(Dropbox.TeamLogEventDetailsDeviceApprovalsChangeUnlinkActionDetails)
        indirect case deviceApprovalsRemoveExceptionDetails(Dropbox.TeamLogEventDetailsDeviceApprovalsRemoveExceptionDetails)
        indirect case directoryRestrictionsAddMembersDetails(Dropbox.TeamLogEventDetailsDirectoryRestrictionsAddMembersDetails)
        indirect case directoryRestrictionsRemoveMembersDetails(Dropbox.TeamLogEventDetailsDirectoryRestrictionsRemoveMembersDetails)
        indirect case dropboxPasswordsPolicyChangedDetails(Dropbox.TeamLogEventDetailsDropboxPasswordsPolicyChangedDetails)
        indirect case emailIngestPolicyChangedDetails(Dropbox.TeamLogEventDetailsEmailIngestPolicyChangedDetails)
        indirect case emmAddExceptionDetails(Dropbox.TeamLogEventDetailsEmmAddExceptionDetails)
        indirect case emmChangePolicyDetails(Dropbox.TeamLogEventDetailsEmmChangePolicyDetails)
        indirect case emmRemoveExceptionDetails(Dropbox.TeamLogEventDetailsEmmRemoveExceptionDetails)
        indirect case enterpriseManagedAuthPolicyChangedDetails(Dropbox.TeamLogEventDetailsEnterpriseManagedAuthPolicyChangedDetails)
        indirect case extendedVersionHistoryChangePolicyDetails(Dropbox.TeamLogEventDetailsExtendedVersionHistoryChangePolicyDetails)
        indirect case externalDriveBackupPolicyChangedDetails(Dropbox.TeamLogEventDetailsExternalDriveBackupPolicyChangedDetails)
        indirect case fileCommentsChangePolicyDetails(Dropbox.TeamLogEventDetailsFileCommentsChangePolicyDetails)
        indirect case fileLockingPolicyChangedDetails(Dropbox.TeamLogEventDetailsFileLockingPolicyChangedDetails)
        indirect case fileProviderMigrationPolicyChangedDetails(Dropbox.TeamLogEventDetailsFileProviderMigrationPolicyChangedDetails)
        indirect case fileRequestsChangePolicyDetails(Dropbox.TeamLogEventDetailsFileRequestsChangePolicyDetails)
        indirect case fileRequestsEmailsEnabledDetails(Dropbox.TeamLogEventDetailsFileRequestsEmailsEnabledDetails)
        indirect case fileRequestsEmailsRestrictedToTeamOnlyDetails(Dropbox.TeamLogEventDetailsFileRequestsEmailsRestrictedToTeamOnlyDetails)
        indirect case fileTransfersPolicyChangedDetails(Dropbox.TeamLogEventDetailsFileTransfersPolicyChangedDetails)
        indirect case flexibleFileNamesPolicyChangedDetails(Dropbox.TeamLogEventDetailsFlexibleFileNamesPolicyChangedDetails)
        indirect case folderLinkRestrictionPolicyChangedDetails(Dropbox.TeamLogEventDetailsFolderLinkRestrictionPolicyChangedDetails)
        indirect case googleSsoChangePolicyDetails(Dropbox.TeamLogEventDetailsGoogleSsoChangePolicyDetails)
        indirect case groupUserManagementChangePolicyDetails(Dropbox.TeamLogEventDetailsGroupUserManagementChangePolicyDetails)
        indirect case integrationPolicyChangedDetails(Dropbox.TeamLogEventDetailsIntegrationPolicyChangedDetails)
        indirect case inviteAcceptanceEmailPolicyChangedDetails(Dropbox.TeamLogEventDetailsInviteAcceptanceEmailPolicyChangedDetails)
        indirect case mediaHubAddingPeoplePolicyChangedDetails(Dropbox.TeamLogEventDetailsMediaHubAddingPeoplePolicyChangedDetails)
        indirect case mediaHubDownloadPolicyChangedDetails(Dropbox.TeamLogEventDetailsMediaHubDownloadPolicyChangedDetails)
        indirect case mediaHubLinkSharingPolicyChangedDetails(Dropbox.TeamLogEventDetailsMediaHubLinkSharingPolicyChangedDetails)
        indirect case memberRequestsChangePolicyDetails(Dropbox.TeamLogEventDetailsMemberRequestsChangePolicyDetails)
        indirect case memberSendInvitePolicyChangedDetails(Dropbox.TeamLogEventDetailsMemberSendInvitePolicyChangedDetails)
        indirect case memberSpaceLimitsAddExceptionDetails(Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddExceptionDetails)
        indirect case memberSpaceLimitsChangeCapsTypePolicyDetails(Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCapsTypePolicyDetails)
        indirect case memberSpaceLimitsChangePolicyDetails(Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangePolicyDetails)
        indirect case memberSpaceLimitsRemoveExceptionDetails(Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveExceptionDetails)
        indirect case memberSuggestionsChangePolicyDetails(Dropbox.TeamLogEventDetailsMemberSuggestionsChangePolicyDetails)
        indirect case microsoftLoginChangePolicyDetails(Dropbox.TeamLogEventDetailsMicrosoftLoginChangePolicyDetails)
        indirect case microsoftOfficeAddinChangePolicyDetails(Dropbox.TeamLogEventDetailsMicrosoftOfficeAddinChangePolicyDetails)
        indirect case multiTeamIdentityPolicyChangedDetails(Dropbox.TeamLogEventDetailsMultiTeamIdentityPolicyChangedDetails)
        indirect case networkControlChangePolicyDetails(Dropbox.TeamLogEventDetailsNetworkControlChangePolicyDetails)
        indirect case paperChangeDeploymentPolicyDetails(Dropbox.TeamLogEventDetailsPaperChangeDeploymentPolicyDetails)
        indirect case paperChangeMemberLinkPolicyDetails(Dropbox.TeamLogEventDetailsPaperChangeMemberLinkPolicyDetails)
        indirect case paperChangeMemberPolicyDetails(Dropbox.TeamLogEventDetailsPaperChangeMemberPolicyDetails)
        indirect case paperChangePolicyDetails(Dropbox.TeamLogEventDetailsPaperChangePolicyDetails)
        indirect case paperDefaultFolderPolicyChangedDetails(Dropbox.TeamLogEventDetailsPaperDefaultFolderPolicyChangedDetails)
        indirect case paperDesktopPolicyChangedDetails(Dropbox.TeamLogEventDetailsPaperDesktopPolicyChangedDetails)
        indirect case paperEnabledUsersGroupAdditionDetails(Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupAdditionDetails)
        indirect case paperEnabledUsersGroupRemovalDetails(Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupRemovalDetails)
        indirect case paperOfflineModePolicyChangedDetails(Dropbox.TeamLogEventDetailsPaperOfflineModePolicyChangedDetails)
        indirect case passkeyLoginPolicyChangedDetails(Dropbox.TeamLogEventDetailsPasskeyLoginPolicyChangedDetails)
        indirect case passwordStrengthRequirementsChangePolicyDetails(Dropbox.TeamLogEventDetailsPasswordStrengthRequirementsChangePolicyDetails)
        indirect case permanentDeleteChangePolicyDetails(Dropbox.TeamLogEventDetailsPermanentDeleteChangePolicyDetails)
        indirect case previewsAiPolicyChangedDetails(Dropbox.TeamLogEventDetailsPreviewsAiPolicyChangedDetails)
        indirect case replayAddingPeoplePolicyChangedDetails(Dropbox.TeamLogEventDetailsReplayAddingPeoplePolicyChangedDetails)
        indirect case replaySharingPolicyChangedDetails(Dropbox.TeamLogEventDetailsReplaySharingPolicyChangedDetails)
        indirect case resellerSupportChangePolicyDetails(Dropbox.TeamLogEventDetailsResellerSupportChangePolicyDetails)
        indirect case rewindPolicyChangedDetails(Dropbox.TeamLogEventDetailsRewindPolicyChangedDetails)
        indirect case sendAndTrackPolicyChangedDetails(Dropbox.TeamLogEventDetailsSendAndTrackPolicyChangedDetails)
        indirect case sendExternalSharingPolicyChangedDetails(Dropbox.TeamLogEventDetailsSendExternalSharingPolicyChangedDetails)
        indirect case sendForSignaturePolicyChangedDetails(Dropbox.TeamLogEventDetailsSendForSignaturePolicyChangedDetails)
        indirect case sharedLinkDefaultPermissionsPolicyChangedDetails(Dropbox.TeamLogEventDetailsSharedLinkDefaultPermissionsPolicyChangedDetails)
        indirect case sharingChangeFolderJoinPolicyDetails(Dropbox.TeamLogEventDetailsSharingChangeFolderJoinPolicyDetails)
        indirect case sharingChangeLinkAllowChangeExpirationPolicyDetails(Dropbox.TeamLogEventDetailsSharingChangeLinkAllowChangeExpirationPolicyDetails)
        indirect case sharingChangeLinkDefaultExpirationPolicyDetails(Dropbox.TeamLogEventDetailsSharingChangeLinkDefaultExpirationPolicyDetails)
        indirect case sharingChangeLinkEnforcePasswordPolicyDetails(Dropbox.TeamLogEventDetailsSharingChangeLinkEnforcePasswordPolicyDetails)
        indirect case sharingChangeLinkPolicyDetails(Dropbox.TeamLogEventDetailsSharingChangeLinkPolicyDetails)
        indirect case sharingChangeMemberPolicyDetails(Dropbox.TeamLogEventDetailsSharingChangeMemberPolicyDetails)
        indirect case showcaseChangeDownloadPolicyDetails(Dropbox.TeamLogEventDetailsShowcaseChangeDownloadPolicyDetails)
        indirect case showcaseChangeEnabledPolicyDetails(Dropbox.TeamLogEventDetailsShowcaseChangeEnabledPolicyDetails)
        indirect case showcaseChangeExternalSharingPolicyDetails(Dropbox.TeamLogEventDetailsShowcaseChangeExternalSharingPolicyDetails)
        indirect case signExternalSharingPolicyChangedDetails(Dropbox.TeamLogEventDetailsSignExternalSharingPolicyChangedDetails)
        indirect case signTemplateCreationPermissionChangedDetails(Dropbox.TeamLogEventDetailsSignTemplateCreationPermissionChangedDetails)
        indirect case smarterSmartSyncPolicyChangedDetails(Dropbox.TeamLogEventDetailsSmarterSmartSyncPolicyChangedDetails)
        indirect case smartSyncChangePolicyDetails(Dropbox.TeamLogEventDetailsSmartSyncChangePolicyDetails)
        indirect case smartSyncNotOptOutDetails(Dropbox.TeamLogEventDetailsSmartSyncNotOptOutDetails)
        indirect case smartSyncOptOutDetails(Dropbox.TeamLogEventDetailsSmartSyncOptOutDetails)
        indirect case ssoChangePolicyDetails(Dropbox.TeamLogEventDetailsSsoChangePolicyDetails)
        indirect case stackCrossTeamAccessPolicyChangedDetails(Dropbox.TeamLogEventDetailsStackCrossTeamAccessPolicyChangedDetails)
        indirect case teamBrandingPolicyChangedDetails(Dropbox.TeamLogEventDetailsTeamBrandingPolicyChangedDetails)
        indirect case teamExtensionsPolicyChangedDetails(Dropbox.TeamLogEventDetailsTeamExtensionsPolicyChangedDetails)
        indirect case teamExternalSharingControlsActivationStateChangedDetails(Dropbox.TeamLogEventDetailsTeamExternalSharingControlsActivationStateChangedDetails)
        indirect case teamExternalSharingControlsRecipientListsChangedDetails(Dropbox.TeamLogEventDetailsTeamExternalSharingControlsRecipientListsChangedDetails)
        indirect case teamMemberStorageRequestPolicyChangedDetails(Dropbox.TeamLogEventDetailsTeamMemberStorageRequestPolicyChangedDetails)
        indirect case teamSelectiveSyncPolicyChangedDetails(Dropbox.TeamLogEventDetailsTeamSelectiveSyncPolicyChangedDetails)
        indirect case teamSharingWhitelistSubjectsChangedDetails(Dropbox.TeamLogEventDetailsTeamSharingWhitelistSubjectsChangedDetails)
        indirect case tfaAddExceptionDetails(Dropbox.TeamLogEventDetailsTfaAddExceptionDetails)
        indirect case tfaChangePolicyDetails(Dropbox.TeamLogEventDetailsTfaChangePolicyDetails)
        indirect case tfaRemoveExceptionDetails(Dropbox.TeamLogEventDetailsTfaRemoveExceptionDetails)
        indirect case topLevelContentPolicyChangedDetails(Dropbox.TeamLogEventDetailsTopLevelContentPolicyChangedDetails)
        indirect case twoAccountChangePolicyDetails(Dropbox.TeamLogEventDetailsTwoAccountChangePolicyDetails)
        indirect case viewerInfoPolicyChangedDetails(Dropbox.TeamLogEventDetailsViewerInfoPolicyChangedDetails)
        indirect case watermarkingPolicyChangedDetails(Dropbox.TeamLogEventDetailsWatermarkingPolicyChangedDetails)
        indirect case webSessionsChangeActiveSessionLimitDetails(Dropbox.TeamLogEventDetailsWebSessionsChangeActiveSessionLimitDetails)
        indirect case webSessionsChangeFixedLengthPolicyDetails(Dropbox.TeamLogEventDetailsWebSessionsChangeFixedLengthPolicyDetails)
        indirect case webSessionsChangeIdleLengthPolicyDetails(Dropbox.TeamLogEventDetailsWebSessionsChangeIdleLengthPolicyDetails)
        indirect case dataResidencyMigrationRequestSuccessfulDetails(Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestSuccessfulDetails)
        indirect case dataResidencyMigrationRequestUnsuccessfulDetails(Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestUnsuccessfulDetails)
        indirect case teamMergeFromDetails(Dropbox.TeamLogEventDetailsTeamMergeFromDetails)
        indirect case teamMergeToDetails(Dropbox.TeamLogEventDetailsTeamMergeToDetails)
        indirect case teamProfileAddBackgroundDetails(Dropbox.TeamLogEventDetailsTeamProfileAddBackgroundDetails)
        indirect case teamProfileAddLogoDetails(Dropbox.TeamLogEventDetailsTeamProfileAddLogoDetails)
        indirect case teamProfileChangeBackgroundDetails(Dropbox.TeamLogEventDetailsTeamProfileChangeBackgroundDetails)
        indirect case teamProfileChangeDefaultLanguageDetails(Dropbox.TeamLogEventDetailsTeamProfileChangeDefaultLanguageDetails)
        indirect case teamProfileChangeLogoDetails(Dropbox.TeamLogEventDetailsTeamProfileChangeLogoDetails)
        indirect case teamProfileChangeNameDetails(Dropbox.TeamLogEventDetailsTeamProfileChangeNameDetails)
        indirect case teamProfileRemoveBackgroundDetails(Dropbox.TeamLogEventDetailsTeamProfileRemoveBackgroundDetails)
        indirect case teamProfileRemoveLogoDetails(Dropbox.TeamLogEventDetailsTeamProfileRemoveLogoDetails)
        indirect case passkeyAddDetails(Dropbox.TeamLogEventDetailsPasskeyAddDetails)
        indirect case passkeyRemoveDetails(Dropbox.TeamLogEventDetailsPasskeyRemoveDetails)
        indirect case tfaAddBackupPhoneDetails(Dropbox.TeamLogEventDetailsTfaAddBackupPhoneDetails)
        indirect case tfaAddSecurityKeyDetails(Dropbox.TeamLogEventDetailsTfaAddSecurityKeyDetails)
        indirect case tfaChangeBackupPhoneDetails(Dropbox.TeamLogEventDetailsTfaChangeBackupPhoneDetails)
        indirect case tfaChangeStatusDetails(Dropbox.TeamLogEventDetailsTfaChangeStatusDetails)
        indirect case tfaRemoveBackupPhoneDetails(Dropbox.TeamLogEventDetailsTfaRemoveBackupPhoneDetails)
        indirect case tfaRemoveSecurityKeyDetails(Dropbox.TeamLogEventDetailsTfaRemoveSecurityKeyDetails)
        indirect case tfaResetDetails(Dropbox.TeamLogEventDetailsTfaResetDetails)
        indirect case changedEnterpriseAdminRoleDetails(Dropbox.TeamLogEventDetailsChangedEnterpriseAdminRoleDetails)
        indirect case changedEnterpriseConnectedTeamStatusDetails(Dropbox.TeamLogEventDetailsChangedEnterpriseConnectedTeamStatusDetails)
        indirect case endedEnterpriseAdminSessionDetails(Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDetails)
        indirect case endedEnterpriseAdminSessionDeprecatedDetails(Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDeprecatedDetails)
        indirect case enterpriseSettingsLockingDetails(Dropbox.TeamLogEventDetailsEnterpriseSettingsLockingDetails)
        indirect case guestAdminChangeStatusDetails(Dropbox.TeamLogEventDetailsGuestAdminChangeStatusDetails)
        indirect case startedEnterpriseAdminSessionDetails(Dropbox.TeamLogEventDetailsStartedEnterpriseAdminSessionDetails)
        indirect case teamMergeRequestAcceptedDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedDetails)
        indirect case teamMergeRequestAcceptedShownToPrimaryTeamDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToPrimaryTeamDetails)
        indirect case teamMergeRequestAcceptedShownToSecondaryTeamDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToSecondaryTeamDetails)
        indirect case teamMergeRequestAutoCanceledDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestAutoCanceledDetails)
        indirect case teamMergeRequestCanceledDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledDetails)
        indirect case teamMergeRequestCanceledShownToPrimaryTeamDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToPrimaryTeamDetails)
        indirect case teamMergeRequestCanceledShownToSecondaryTeamDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToSecondaryTeamDetails)
        indirect case teamMergeRequestExpiredDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredDetails)
        indirect case teamMergeRequestExpiredShownToPrimaryTeamDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredShownToPrimaryTeamDetails)
        indirect case teamMergeRequestExpiredShownToSecondaryTeamDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredShownToSecondaryTeamDetails)
        indirect case teamMergeRequestRejectedShownToPrimaryTeamDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToPrimaryTeamDetails)
        indirect case teamMergeRequestRejectedShownToSecondaryTeamDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToSecondaryTeamDetails)
        indirect case teamMergeRequestReminderDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestReminderDetails)
        indirect case teamMergeRequestReminderShownToPrimaryTeamDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToPrimaryTeamDetails)
        indirect case teamMergeRequestReminderShownToSecondaryTeamDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToSecondaryTeamDetails)
        indirect case teamMergeRequestRevokedDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestRevokedDetails)
        indirect case teamMergeRequestSentShownToPrimaryTeamDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToPrimaryTeamDetails)
        indirect case teamMergeRequestSentShownToSecondaryTeamDetails(Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToSecondaryTeamDetails)
        indirect case missingDetails(Dropbox.TeamLogEventDetailsMissingDetails)
        case other(JSON)
    }
}

extension Dropbox.TeamLogEventDetails {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("admin_alerting_alert_state_changed_details") {
                    return .adminAlertingAlertStateChangedDetails(try Dropbox.TeamLogEventDetailsAdminAlertingAlertStateChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_edit_details_details") {
                    return .governancePolicyEditDetailsDetails(try Dropbox.TeamLogEventDetailsGovernancePolicyEditDetailsDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("admin_alerting_triggered_alert_details") {
                    return .adminAlertingTriggeredAlertDetails(try Dropbox.TeamLogEventDetailsAdminAlertingTriggeredAlertDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_external_user_opened_stack_details") {
                    return .dashExternalUserOpenedStackDetails(try Dropbox.TeamLogEventDetailsDashExternalUserOpenedStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_edit_duration_details") {
                    return .governancePolicyEditDurationDetails(try Dropbox.TeamLogEventDetailsGovernancePolicyEditDurationDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_change_hold_details_details") {
                    return .legalHoldsChangeHoldDetailsDetails(try Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldDetailsDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("changed_enterprise_connected_team_status_details") {
                    return .changedEnterpriseConnectedTeamStatusDetails(try Dropbox.TeamLogEventDetailsChangedEnterpriseConnectedTeamStatusDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("enterprise_settings_locking_details") {
                    return .enterpriseSettingsLockingDetails(try Dropbox.TeamLogEventDetailsEnterpriseSettingsLockingDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("guest_admin_change_status_details") {
                    return .guestAdminChangeStatusDetails(try Dropbox.TeamLogEventDetailsGuestAdminChangeStatusDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("admin_alerting_changed_alert_config_details") {
                    return .adminAlertingChangedAlertConfigDetails(try Dropbox.TeamLogEventDetailsAdminAlertingChangedAlertConfigDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ransomware_restore_process_completed_details") {
                    return .ransomwareRestoreProcessCompletedDetails(try Dropbox.TeamLogEventDetailsRansomwareRestoreProcessCompletedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_added_comment_to_stack_details") {
                    return .dashAddedCommentToStackDetails(try Dropbox.TeamLogEventDetailsDashAddedCommentToStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_cloned_stack_details") {
                    return .dashClonedStackDetails(try Dropbox.TeamLogEventDetailsDashClonedStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_edited_comment_in_stack_details") {
                    return .dashEditedCommentInStackDetails(try Dropbox.TeamLogEventDetailsDashEditedCommentInStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_add_folder_failed_details") {
                    return .governancePolicyAddFolderFailedDetails(try Dropbox.TeamLogEventDetailsGovernancePolicyAddFolderFailedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_content_disposed_details") {
                    return .governancePolicyContentDisposedDetails(try Dropbox.TeamLogEventDetailsGovernancePolicyContentDisposedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_create_details") {
                    return .governancePolicyCreateDetails(try Dropbox.TeamLogEventDetailsGovernancePolicyCreateDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_export_created_details") {
                    return .governancePolicyExportCreatedDetails(try Dropbox.TeamLogEventDetailsGovernancePolicyExportCreatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_export_removed_details") {
                    return .governancePolicyExportRemovedDetails(try Dropbox.TeamLogEventDetailsGovernancePolicyExportRemovedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_zip_part_downloaded_details") {
                    return .governancePolicyZipPartDownloadedDetails(try Dropbox.TeamLogEventDetailsGovernancePolicyZipPartDownloadedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_activate_a_hold_details") {
                    return .legalHoldsActivateAHoldDetails(try Dropbox.TeamLogEventDetailsLegalHoldsActivateAHoldDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_change_hold_name_details") {
                    return .legalHoldsChangeHoldNameDetails(try Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldNameDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_export_cancelled_details") {
                    return .legalHoldsExportCancelledDetails(try Dropbox.TeamLogEventDetailsLegalHoldsExportCancelledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_export_downloaded_details") {
                    return .legalHoldsExportDownloadedDetails(try Dropbox.TeamLogEventDetailsLegalHoldsExportDownloadedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_export_removed_details") {
                    return .legalHoldsExportRemovedDetails(try Dropbox.TeamLogEventDetailsLegalHoldsExportRemovedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_sync_backup_status_changed_details") {
                    return .deviceSyncBackupStatusChangedDetails(try Dropbox.TeamLogEventDetailsDeviceSyncBackupStatusChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_drive_backup_eligibility_status_checked_details") {
                    return .externalDriveBackupEligibilityStatusCheckedDetails(try Dropbox.TeamLogEventDetailsExternalDriveBackupEligibilityStatusCheckedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_drive_backup_status_changed_details") {
                    return .externalDriveBackupStatusChangedDetails(try Dropbox.TeamLogEventDetailsExternalDriveBackupStatusChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("binder_add_page_details") { return .binderAddPageDetails(try Dropbox.TeamLogEventDetailsBinderAddPageDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("binder_add_section_details") {
                    return .binderAddSectionDetails(try Dropbox.TeamLogEventDetailsBinderAddSectionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("binder_remove_page_details") {
                    return .binderRemovePageDetails(try Dropbox.TeamLogEventDetailsBinderRemovePageDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("binder_remove_section_details") {
                    return .binderRemoveSectionDetails(try Dropbox.TeamLogEventDetailsBinderRemoveSectionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("binder_rename_page_details") {
                    return .binderRenamePageDetails(try Dropbox.TeamLogEventDetailsBinderRenamePageDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("binder_rename_section_details") {
                    return .binderRenameSectionDetails(try Dropbox.TeamLogEventDetailsBinderRenameSectionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("binder_reorder_page_details") {
                    return .binderReorderPageDetails(try Dropbox.TeamLogEventDetailsBinderReorderPageDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("binder_reorder_section_details") {
                    return .binderReorderSectionDetails(try Dropbox.TeamLogEventDetailsBinderReorderSectionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_add_to_folder_details") {
                    return .paperContentAddToFolderDetails(try Dropbox.TeamLogEventDetailsPaperContentAddToFolderDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_published_link_change_permission_details") {
                    return .paperPublishedLinkChangePermissionDetails(try Dropbox.TeamLogEventDetailsPaperPublishedLinkChangePermissionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_shared_link_audience_changed_details") {
                    return .mediaHubSharedLinkAudienceChangedDetails(try Dropbox.TeamLogEventDetailsMediaHubSharedLinkAudienceChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_shared_link_download_setting_changed_details") {
                    return .mediaHubSharedLinkDownloadSettingChangedDetails(try Dropbox.TeamLogEventDetailsMediaHubSharedLinkDownloadSettingChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_add_group_details") { return .sfAddGroupDetails(try Dropbox.TeamLogEventDetailsSfAddGroupDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_content_copy_details") {
                    return .sharedContentCopyDetails(try Dropbox.TeamLogEventDetailsSharedContentCopyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_transfer_membership_details") {
                    return .sharedFolderTransferMembershipDetails(try Dropbox.TeamLogEventDetailsSharedFolderTransferMembershipDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("risc_security_event_details") {
                    return .riscSecurityEventDetails(try Dropbox.TeamLogEventDetailsRiscSecurityEventDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("retrieve_frozen_file_details") {
                    return .retrieveFrozenFileDetails(try Dropbox.TeamLogEventDetailsRetrieveFrozenFileDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("classification_change_policy_details") {
                    return .classificationChangePolicyDetails(try Dropbox.TeamLogEventDetailsClassificationChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("integration_policy_changed_details") {
                    return .integrationPolicyChangedDetails(try Dropbox.TeamLogEventDetailsIntegrationPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("changed_enterprise_admin_role_details") {
                    return .changedEnterpriseAdminRoleDetails(try Dropbox.TeamLogEventDetailsChangedEnterpriseAdminRoleDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_added_connector_details") {
                    return .dashAddedConnectorDetails(try Dropbox.TeamLogEventDetailsDashAddedConnectorDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_added_link_to_stack_details") {
                    return .dashAddedLinkToStackDetails(try Dropbox.TeamLogEventDetailsDashAddedLinkToStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_admin_added_org_wide_connector_details") {
                    return .dashAdminAddedOrgWideConnectorDetails(try Dropbox.TeamLogEventDetailsDashAdminAddedOrgWideConnectorDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_admin_removed_org_wide_connector_details") {
                    return .dashAdminRemovedOrgWideConnectorDetails(try Dropbox.TeamLogEventDetailsDashAdminRemovedOrgWideConnectorDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_connector_tools_call_details") {
                    return .dashConnectorToolsCallDetails(try Dropbox.TeamLogEventDetailsDashConnectorToolsCallDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_deleted_comment_from_stack_details") {
                    return .dashDeletedCommentFromStackDetails(try Dropbox.TeamLogEventDetailsDashDeletedCommentFromStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_removed_connector_details") {
                    return .dashRemovedConnectorDetails(try Dropbox.TeamLogEventDetailsDashRemovedConnectorDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_removed_link_from_stack_details") {
                    return .dashRemovedLinkFromStackDetails(try Dropbox.TeamLogEventDetailsDashRemovedLinkFromStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_renamed_stack_details") {
                    return .dashRenamedStackDetails(try Dropbox.TeamLogEventDetailsDashRenamedStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_add_folders_details") {
                    return .governancePolicyAddFoldersDetails(try Dropbox.TeamLogEventDetailsGovernancePolicyAddFoldersDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_delete_details") {
                    return .governancePolicyDeleteDetails(try Dropbox.TeamLogEventDetailsGovernancePolicyDeleteDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_remove_folders_details") {
                    return .governancePolicyRemoveFoldersDetails(try Dropbox.TeamLogEventDetailsGovernancePolicyRemoveFoldersDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("governance_policy_report_created_details") {
                    return .governancePolicyReportCreatedDetails(try Dropbox.TeamLogEventDetailsGovernancePolicyReportCreatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_add_members_details") {
                    return .legalHoldsAddMembersDetails(try Dropbox.TeamLogEventDetailsLegalHoldsAddMembersDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_export_a_hold_details") {
                    return .legalHoldsExportAHoldDetails(try Dropbox.TeamLogEventDetailsLegalHoldsExportAHoldDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_release_a_hold_details") {
                    return .legalHoldsReleaseAHoldDetails(try Dropbox.TeamLogEventDetailsLegalHoldsReleaseAHoldDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_remove_members_details") {
                    return .legalHoldsRemoveMembersDetails(try Dropbox.TeamLogEventDetailsLegalHoldsRemoveMembersDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legal_holds_report_a_hold_details") {
                    return .legalHoldsReportAHoldDetails(try Dropbox.TeamLogEventDetailsLegalHoldsReportAHoldDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dropbox_passwords_new_device_enrolled_details") {
                    return .dropboxPasswordsNewDeviceEnrolledDetails(try Dropbox.TeamLogEventDetailsDropboxPasswordsNewDeviceEnrolledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_email_existing_users_details") {
                    return .domainInvitesEmailExistingUsersDetails(try Dropbox.TeamLogEventDetailsDomainInvitesEmailExistingUsersDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_locking_lock_status_changed_details") {
                    return .fileLockingLockStatusChangedDetails(try Dropbox.TeamLogEventDetailsFileLockingLockStatusChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folder_overview_item_pinned_details") {
                    return .folderOverviewItemPinnedDetails(try Dropbox.TeamLogEventDetailsFolderOverviewItemPinnedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folder_overview_item_unpinned_details") {
                    return .folderOverviewItemUnpinnedDetails(try Dropbox.TeamLogEventDetailsFolderOverviewItemUnpinnedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("email_ingest_receive_file_details") {
                    return .emailIngestReceiveFileDetails(try Dropbox.TeamLogEventDetailsEmailIngestReceiveFileDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_change_external_id_details") {
                    return .groupChangeExternalIdDetails(try Dropbox.TeamLogEventDetailsGroupChangeExternalIdDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_external_sharing_setting_override_changed_details") {
                    return .groupExternalSharingSettingOverrideChangedDetails(try Dropbox.TeamLogEventDetailsGroupExternalSharingSettingOverrideChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_rename_details") { return .groupRenameDetails(try Dropbox.TeamLogEventDetailsGroupRenameDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("account_lock_or_unlocked_details") {
                    return .accountLockOrUnlockedDetails(try Dropbox.TeamLogEventDetailsAccountLockOrUnlockedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("login_fail_details") { return .loginFailDetails(try Dropbox.TeamLogEventDetailsLoginFailDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("addon_assigned_details") { return .addonAssignedDetails(try Dropbox.TeamLogEventDetailsAddonAssignedDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("addon_removed_details") { return .addonRemovedDetails(try Dropbox.TeamLogEventDetailsAddonRemovedDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("create_team_invite_link_details") {
                    return .createTeamInviteLinkDetails(try Dropbox.TeamLogEventDetailsCreateTeamInviteLinkDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_change_external_id_details") {
                    return .memberChangeExternalIdDetails(try Dropbox.TeamLogEventDetailsMemberChangeExternalIdDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_change_membership_type_details") {
                    return .memberChangeMembershipTypeDetails(try Dropbox.TeamLogEventDetailsMemberChangeMembershipTypeDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_change_reseller_role_details") {
                    return .memberChangeResellerRoleDetails(try Dropbox.TeamLogEventDetailsMemberChangeResellerRoleDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_change_custom_quota_details") {
                    return .memberSpaceLimitsChangeCustomQuotaDetails(try Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCustomQuotaDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_change_status_details") {
                    return .memberSpaceLimitsChangeStatusDetails(try Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeStatusDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("product_assigned_to_member_details") {
                    return .productAssignedToMemberDetails(try Dropbox.TeamLogEventDetailsProductAssignedToMemberDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("product_removed_from_member_details") {
                    return .productRemovedFromMemberDetails(try Dropbox.TeamLogEventDetailsProductRemovedFromMemberDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("secondary_mails_policy_changed_details") {
                    return .secondaryMailsPolicyChangedDetails(try Dropbox.TeamLogEventDetailsSecondaryMailsPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_change_member_role_details") {
                    return .paperDocChangeMemberRoleDetails(try Dropbox.TeamLogEventDetailsPaperDocChangeMemberRoleDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_change_subscription_details") {
                    return .paperDocChangeSubscriptionDetails(try Dropbox.TeamLogEventDetailsPaperDocChangeSubscriptionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_download_details") {
                    return .paperDocDownloadDetails(try Dropbox.TeamLogEventDetailsPaperDocDownloadDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_ownership_changed_details") {
                    return .paperDocOwnershipChangedDetails(try Dropbox.TeamLogEventDetailsPaperDocOwnershipChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_folder_change_subscription_details") {
                    return .paperFolderChangeSubscriptionDetails(try Dropbox.TeamLogEventDetailsPaperFolderChangeSubscriptionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_created_details") {
                    return .protectCustomDataTypeCreatedDetails(try Dropbox.TeamLogEventDetailsProtectCustomDataTypeCreatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_deleted_details") {
                    return .protectCustomDataTypeDeletedDetails(try Dropbox.TeamLogEventDetailsProtectCustomDataTypeDeletedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_disabled_details") {
                    return .protectCustomDataTypeDisabledDetails(try Dropbox.TeamLogEventDetailsProtectCustomDataTypeDisabledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_enabled_details") {
                    return .protectCustomDataTypeEnabledDetails(try Dropbox.TeamLogEventDetailsProtectCustomDataTypeEnabledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_custom_data_type_modified_details") {
                    return .protectCustomDataTypeModifiedDetails(try Dropbox.TeamLogEventDetailsProtectCustomDataTypeModifiedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_trusted_collaborators_list_created_details") {
                    return .protectTrustedCollaboratorsListCreatedDetails(try Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListCreatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_trusted_collaborators_list_deleted_details") {
                    return .protectTrustedCollaboratorsListDeletedDetails(try Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListDeletedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_trusted_collaborators_list_modified_details") {
                    return .protectTrustedCollaboratorsListModifiedDetails(try Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListModifiedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_expiration_link_gen_create_report_details") {
                    return .noExpirationLinkGenCreateReportDetails(try Dropbox.TeamLogEventDetailsNoExpirationLinkGenCreateReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_password_link_gen_create_report_details") {
                    return .noPasswordLinkGenCreateReportDetails(try Dropbox.TeamLogEventDetailsNoPasswordLinkGenCreateReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_password_link_view_create_report_details") {
                    return .noPasswordLinkViewCreateReportDetails(try Dropbox.TeamLogEventDetailsNoPasswordLinkViewCreateReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("outdated_link_view_create_report_details") {
                    return .outdatedLinkViewCreateReportDetails(try Dropbox.TeamLogEventDetailsOutdatedLinkViewCreateReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_activity_create_report_details") {
                    return .teamActivityCreateReportDetails(try Dropbox.TeamLogEventDetailsTeamActivityCreateReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_project_team_role_changed_details") {
                    return .mediaHubProjectTeamRoleChangedDetails(try Dropbox.TeamLogEventDetailsMediaHubProjectTeamRoleChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_shared_link_created_details") {
                    return .mediaHubSharedLinkCreatedDetails(try Dropbox.TeamLogEventDetailsMediaHubSharedLinkCreatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_allow_non_members_to_view_shared_links_details") {
                    return .sfAllowNonMembersToViewSharedLinksDetails(try Dropbox.TeamLogEventDetailsSfAllowNonMembersToViewSharedLinksDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_external_invite_warn_details") {
                    return .sfExternalInviteWarnDetails(try Dropbox.TeamLogEventDetailsSfExternalInviteWarnDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_fb_invite_details") { return .sfFbInviteDetails(try Dropbox.TeamLogEventDetailsSfFbInviteDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_fb_invite_change_role_details") {
                    return .sfFbInviteChangeRoleDetails(try Dropbox.TeamLogEventDetailsSfFbInviteChangeRoleDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_fb_uninvite_details") { return .sfFbUninviteDetails(try Dropbox.TeamLogEventDetailsSfFbUninviteDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_team_grant_access_details") {
                    return .sfTeamGrantAccessDetails(try Dropbox.TeamLogEventDetailsSfTeamGrantAccessDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_team_invite_details") { return .sfTeamInviteDetails(try Dropbox.TeamLogEventDetailsSfTeamInviteDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_team_invite_change_role_details") {
                    return .sfTeamInviteChangeRoleDetails(try Dropbox.TeamLogEventDetailsSfTeamInviteChangeRoleDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_team_join_details") { return .sfTeamJoinDetails(try Dropbox.TeamLogEventDetailsSfTeamJoinDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sf_team_join_from_oob_link_details") {
                    return .sfTeamJoinFromOobLinkDetails(try Dropbox.TeamLogEventDetailsSfTeamJoinFromOobLinkDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_team_uninvite_details") { return .sfTeamUninviteDetails(try Dropbox.TeamLogEventDetailsSfTeamUninviteDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_content_add_invitees_details") {
                    return .sharedContentAddInviteesDetails(try Dropbox.TeamLogEventDetailsSharedContentAddInviteesDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_invitee_role_details") {
                    return .sharedContentChangeInviteeRoleDetails(try Dropbox.TeamLogEventDetailsSharedContentChangeInviteeRoleDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_download_details") {
                    return .sharedContentDownloadDetails(try Dropbox.TeamLogEventDetailsSharedContentDownloadDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_restore_invitees_details") {
                    return .sharedContentRestoreInviteesDetails(try Dropbox.TeamLogEventDetailsSharedContentRestoreInviteesDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_view_details") {
                    return .sharedContentViewDetails(try Dropbox.TeamLogEventDetailsSharedContentViewDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_change_audience_details") {
                    return .sharedLinkSettingsChangeAudienceDetails(try Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeAudienceDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_file_download_details") {
                    return .showcaseFileDownloadDetails(try Dropbox.TeamLogEventDetailsShowcaseFileDownloadDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_canceled_details") {
                    return .signSignatureRequestCanceledDetails(try Dropbox.TeamLogEventDetailsSignSignatureRequestCanceledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_completed_details") {
                    return .signSignatureRequestCompletedDetails(try Dropbox.TeamLogEventDetailsSignSignatureRequestCompletedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_declined_details") {
                    return .signSignatureRequestDeclinedDetails(try Dropbox.TeamLogEventDetailsSignSignatureRequestDeclinedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_opened_details") {
                    return .signSignatureRequestOpenedDetails(try Dropbox.TeamLogEventDetailsSignSignatureRequestOpenedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_reminder_sent_details") {
                    return .signSignatureRequestReminderSentDetails(try Dropbox.TeamLogEventDetailsSignSignatureRequestReminderSentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_signature_request_sent_details") {
                    return .signSignatureRequestSentDetails(try Dropbox.TeamLogEventDetailsSignSignatureRequestSentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_template_created_details") {
                    return .signTemplateCreatedDetails(try Dropbox.TeamLogEventDetailsSignTemplateCreatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_template_shared_details") {
                    return .signTemplateSharedDetails(try Dropbox.TeamLogEventDetailsSignTemplateSharedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sso_change_login_url_details") {
                    return .ssoChangeLoginUrlDetails(try Dropbox.TeamLogEventDetailsSsoChangeLoginUrlDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sso_change_saml_identity_mode_details") {
                    return .ssoChangeSamlIdentityModeDetails(try Dropbox.TeamLogEventDetailsSsoChangeSamlIdentityModeDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_rename_details") {
                    return .teamFolderRenameDetails(try Dropbox.TeamLogEventDetailsTeamFolderRenameDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_selective_sync_settings_changed_details") {
                    return .teamSelectiveSyncSettingsChangedDetails(try Dropbox.TeamLogEventDetailsTeamSelectiveSyncSettingsChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("admin_email_reminders_changed_details") {
                    return .adminEmailRemindersChangedDetails(try Dropbox.TeamLogEventDetailsAdminEmailRemindersChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ai_third_party_sharing_dropbox_base_policy_changed_details") {
                    return .aiThirdPartySharingDropboxBasePolicyChangedDetails(try Dropbox.TeamLogEventDetailsAiThirdPartySharingDropboxBasePolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("app_permissions_changed_details") {
                    return .appPermissionsChangedDetails(try Dropbox.TeamLogEventDetailsAppPermissionsChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("camera_uploads_policy_changed_details") {
                    return .cameraUploadsPolicyChangedDetails(try Dropbox.TeamLogEventDetailsCameraUploadsPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("capture_team_space_policy_changed_details") {
                    return .captureTeamSpacePolicyChangedDetails(try Dropbox.TeamLogEventDetailsCaptureTeamSpacePolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("capture_transcript_policy_changed_details") {
                    return .captureTranscriptPolicyChangedDetails(try Dropbox.TeamLogEventDetailsCaptureTranscriptPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("computer_backup_policy_changed_details") {
                    return .computerBackupPolicyChangedDetails(try Dropbox.TeamLogEventDetailsComputerBackupPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("content_administration_policy_changed_details") {
                    return .contentAdministrationPolicyChangedDetails(try Dropbox.TeamLogEventDetailsContentAdministrationPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_external_sharing_policy_changed_details") {
                    return .dashExternalSharingPolicyChangedDetails(try Dropbox.TeamLogEventDetailsDashExternalSharingPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("data_placement_restriction_change_policy_details") {
                    return .dataPlacementRestrictionChangePolicyDetails(try Dropbox.TeamLogEventDetailsDataPlacementRestrictionChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("default_team_folder_sync_policy_changed_details") {
                    return .defaultTeamFolderSyncPolicyChangedDetails(try Dropbox.TeamLogEventDetailsDefaultTeamFolderSyncPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dropbox_passwords_policy_changed_details") {
                    return .dropboxPasswordsPolicyChangedDetails(try Dropbox.TeamLogEventDetailsDropboxPasswordsPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("email_ingest_policy_changed_details") {
                    return .emailIngestPolicyChangedDetails(try Dropbox.TeamLogEventDetailsEmailIngestPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_drive_backup_policy_changed_details") {
                    return .externalDriveBackupPolicyChangedDetails(try Dropbox.TeamLogEventDetailsExternalDriveBackupPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_locking_policy_changed_details") {
                    return .fileLockingPolicyChangedDetails(try Dropbox.TeamLogEventDetailsFileLockingPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_provider_migration_policy_changed_details") {
                    return .fileProviderMigrationPolicyChangedDetails(try Dropbox.TeamLogEventDetailsFileProviderMigrationPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_policy_changed_details") {
                    return .fileTransfersPolicyChangedDetails(try Dropbox.TeamLogEventDetailsFileTransfersPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folder_link_restriction_policy_changed_details") {
                    return .folderLinkRestrictionPolicyChangedDetails(try Dropbox.TeamLogEventDetailsFolderLinkRestrictionPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("invite_acceptance_email_policy_changed_details") {
                    return .inviteAcceptanceEmailPolicyChangedDetails(try Dropbox.TeamLogEventDetailsInviteAcceptanceEmailPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_adding_people_policy_changed_details") {
                    return .mediaHubAddingPeoplePolicyChangedDetails(try Dropbox.TeamLogEventDetailsMediaHubAddingPeoplePolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_download_policy_changed_details") {
                    return .mediaHubDownloadPolicyChangedDetails(try Dropbox.TeamLogEventDetailsMediaHubDownloadPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_link_sharing_policy_changed_details") {
                    return .mediaHubLinkSharingPolicyChangedDetails(try Dropbox.TeamLogEventDetailsMediaHubLinkSharingPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_send_invite_policy_changed_details") {
                    return .memberSendInvitePolicyChangedDetails(try Dropbox.TeamLogEventDetailsMemberSendInvitePolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_change_caps_type_policy_details") {
                    return .memberSpaceLimitsChangeCapsTypePolicyDetails(try Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCapsTypePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_default_folder_policy_changed_details") {
                    return .paperDefaultFolderPolicyChangedDetails(try Dropbox.TeamLogEventDetailsPaperDefaultFolderPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_desktop_policy_changed_details") {
                    return .paperDesktopPolicyChangedDetails(try Dropbox.TeamLogEventDetailsPaperDesktopPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_offline_mode_policy_changed_details") {
                    return .paperOfflineModePolicyChangedDetails(try Dropbox.TeamLogEventDetailsPaperOfflineModePolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("password_strength_requirements_change_policy_details") {
                    return .passwordStrengthRequirementsChangePolicyDetails(try Dropbox.TeamLogEventDetailsPasswordStrengthRequirementsChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("previews_ai_policy_changed_details") {
                    return .previewsAiPolicyChangedDetails(try Dropbox.TeamLogEventDetailsPreviewsAiPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_adding_people_policy_changed_details") {
                    return .replayAddingPeoplePolicyChangedDetails(try Dropbox.TeamLogEventDetailsReplayAddingPeoplePolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_sharing_policy_changed_details") {
                    return .replaySharingPolicyChangedDetails(try Dropbox.TeamLogEventDetailsReplaySharingPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("reseller_support_change_policy_details") {
                    return .resellerSupportChangePolicyDetails(try Dropbox.TeamLogEventDetailsResellerSupportChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("rewind_policy_changed_details") {
                    return .rewindPolicyChangedDetails(try Dropbox.TeamLogEventDetailsRewindPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_policy_changed_details") {
                    return .sendAndTrackPolicyChangedDetails(try Dropbox.TeamLogEventDetailsSendAndTrackPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_external_sharing_policy_changed_details") {
                    return .sendExternalSharingPolicyChangedDetails(try Dropbox.TeamLogEventDetailsSendExternalSharingPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_for_signature_policy_changed_details") {
                    return .sendForSignaturePolicyChangedDetails(try Dropbox.TeamLogEventDetailsSendForSignaturePolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_default_permissions_policy_changed_details") {
                    return .sharedLinkDefaultPermissionsPolicyChangedDetails(try Dropbox.TeamLogEventDetailsSharedLinkDefaultPermissionsPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_change_download_policy_details") {
                    return .showcaseChangeDownloadPolicyDetails(try Dropbox.TeamLogEventDetailsShowcaseChangeDownloadPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_change_enabled_policy_details") {
                    return .showcaseChangeEnabledPolicyDetails(try Dropbox.TeamLogEventDetailsShowcaseChangeEnabledPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_change_external_sharing_policy_details") {
                    return .showcaseChangeExternalSharingPolicyDetails(try Dropbox.TeamLogEventDetailsShowcaseChangeExternalSharingPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_external_sharing_policy_changed_details") {
                    return .signExternalSharingPolicyChangedDetails(try Dropbox.TeamLogEventDetailsSignExternalSharingPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_template_creation_permission_changed_details") {
                    return .signTemplateCreationPermissionChangedDetails(try Dropbox.TeamLogEventDetailsSignTemplateCreationPermissionChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("smarter_smart_sync_policy_changed_details") {
                    return .smarterSmartSyncPolicyChangedDetails(try Dropbox.TeamLogEventDetailsSmarterSmartSyncPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("smart_sync_not_opt_out_details") {
                    return .smartSyncNotOptOutDetails(try Dropbox.TeamLogEventDetailsSmartSyncNotOptOutDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("smart_sync_opt_out_details") {
                    return .smartSyncOptOutDetails(try Dropbox.TeamLogEventDetailsSmartSyncOptOutDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_branding_policy_changed_details") {
                    return .teamBrandingPolicyChangedDetails(try Dropbox.TeamLogEventDetailsTeamBrandingPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_extensions_policy_changed_details") {
                    return .teamExtensionsPolicyChangedDetails(try Dropbox.TeamLogEventDetailsTeamExtensionsPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_external_sharing_controls_activation_state_changed_details") {
                    return .teamExternalSharingControlsActivationStateChangedDetails(try Dropbox.TeamLogEventDetailsTeamExternalSharingControlsActivationStateChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_selective_sync_policy_changed_details") {
                    return .teamSelectiveSyncPolicyChangedDetails(try Dropbox.TeamLogEventDetailsTeamSelectiveSyncPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_sharing_whitelist_subjects_changed_details") {
                    return .teamSharingWhitelistSubjectsChangedDetails(try Dropbox.TeamLogEventDetailsTeamSharingWhitelistSubjectsChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("top_level_content_policy_changed_details") {
                    return .topLevelContentPolicyChangedDetails(try Dropbox.TeamLogEventDetailsTopLevelContentPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("viewer_info_policy_changed_details") {
                    return .viewerInfoPolicyChangedDetails(try Dropbox.TeamLogEventDetailsViewerInfoPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("watermarking_policy_changed_details") {
                    return .watermarkingPolicyChangedDetails(try Dropbox.TeamLogEventDetailsWatermarkingPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("web_sessions_change_active_session_limit_details") {
                    return .webSessionsChangeActiveSessionLimitDetails(try Dropbox.TeamLogEventDetailsWebSessionsChangeActiveSessionLimitDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_change_default_language_details") {
                    return .teamProfileChangeDefaultLanguageDetails(try Dropbox.TeamLogEventDetailsTeamProfileChangeDefaultLanguageDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_accepted_shown_to_primary_team_details") {
                    return .teamMergeRequestAcceptedShownToPrimaryTeamDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToPrimaryTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_accepted_shown_to_secondary_team_details") {
                    return .teamMergeRequestAcceptedShownToSecondaryTeamDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToSecondaryTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_canceled_shown_to_primary_team_details") {
                    return .teamMergeRequestCanceledShownToPrimaryTeamDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToPrimaryTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_canceled_shown_to_secondary_team_details") {
                    return .teamMergeRequestCanceledShownToSecondaryTeamDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToSecondaryTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_expired_shown_to_primary_team_details") {
                    return .teamMergeRequestExpiredShownToPrimaryTeamDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredShownToPrimaryTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_rejected_shown_to_primary_team_details") {
                    return .teamMergeRequestRejectedShownToPrimaryTeamDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToPrimaryTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_reminder_shown_to_primary_team_details") {
                    return .teamMergeRequestReminderShownToPrimaryTeamDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToPrimaryTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_sent_shown_to_primary_team_details") {
                    return .teamMergeRequestSentShownToPrimaryTeamDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToPrimaryTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ransomware_restore_process_started_details") {
                    return .ransomwareRestoreProcessStartedDetails(try Dropbox.TeamLogEventDetailsRansomwareRestoreProcessStartedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("app_blocked_by_permissions_details") {
                    return .appBlockedByPermissionsDetails(try Dropbox.TeamLogEventDetailsAppBlockedByPermissionsDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("app_link_team_details") { return .appLinkTeamDetails(try Dropbox.TeamLogEventDetailsAppLinkTeamDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("app_link_user_details") { return .appLinkUserDetails(try Dropbox.TeamLogEventDetailsAppLinkUserDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("app_unlink_team_details") { return .appUnlinkTeamDetails(try Dropbox.TeamLogEventDetailsAppUnlinkTeamDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("app_unlink_user_details") { return .appUnlinkUserDetails(try Dropbox.TeamLogEventDetailsAppUnlinkUserDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("integration_connected_details") {
                    return .integrationConnectedDetails(try Dropbox.TeamLogEventDetailsIntegrationConnectedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("integration_disconnected_details") {
                    return .integrationDisconnectedDetails(try Dropbox.TeamLogEventDetailsIntegrationDisconnectedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_change_comment_subscription_details") {
                    return .fileChangeCommentSubscriptionDetails(try Dropbox.TeamLogEventDetailsFileChangeCommentSubscriptionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_edit_comment_details") {
                    return .fileEditCommentDetails(try Dropbox.TeamLogEventDetailsFileEditCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_added_team_email_domain_allowlist_details") {
                    return .dashAddedTeamEmailDomainAllowlistDetails(try Dropbox.TeamLogEventDetailsDashAddedTeamEmailDomainAllowlistDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_admin_disabled_connector_details") {
                    return .dashAdminDisabledConnectorDetails(try Dropbox.TeamLogEventDetailsDashAdminDisabledConnectorDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_admin_enabled_connector_details") {
                    return .dashAdminEnabledConnectorDetails(try Dropbox.TeamLogEventDetailsDashAdminEnabledConnectorDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_archived_stack_details") {
                    return .dashArchivedStackDetails(try Dropbox.TeamLogEventDetailsDashArchivedStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_changed_audience_of_shared_link_to_stack_details") {
                    return .dashChangedAudienceOfSharedLinkToStackDetails(try Dropbox.TeamLogEventDetailsDashChangedAudienceOfSharedLinkToStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_created_stack_details") {
                    return .dashCreatedStackDetails(try Dropbox.TeamLogEventDetailsDashCreatedStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_deleted_stack_details") {
                    return .dashDeletedStackDetails(try Dropbox.TeamLogEventDetailsDashDeletedStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_first_launched_desktop_details") {
                    return .dashFirstLaunchedDesktopDetails(try Dropbox.TeamLogEventDetailsDashFirstLaunchedDesktopDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_first_launched_extension_details") {
                    return .dashFirstLaunchedExtensionDetails(try Dropbox.TeamLogEventDetailsDashFirstLaunchedExtensionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_first_launched_web_start_page_details") {
                    return .dashFirstLaunchedWebStartPageDetails(try Dropbox.TeamLogEventDetailsDashFirstLaunchedWebStartPageDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_opened_shared_link_to_stack_details") {
                    return .dashOpenedSharedLinkToStackDetails(try Dropbox.TeamLogEventDetailsDashOpenedSharedLinkToStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_opened_stack_details") {
                    return .dashOpenedStackDetails(try Dropbox.TeamLogEventDetailsDashOpenedStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_preview_opt_out_status_changed_details") {
                    return .dashPreviewOptOutStatusChangedDetails(try Dropbox.TeamLogEventDetailsDashPreviewOptOutStatusChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_removed_shared_link_to_stack_details") {
                    return .dashRemovedSharedLinkToStackDetails(try Dropbox.TeamLogEventDetailsDashRemovedSharedLinkToStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_removed_team_email_domain_allowlist_details") {
                    return .dashRemovedTeamEmailDomainAllowlistDetails(try Dropbox.TeamLogEventDetailsDashRemovedTeamEmailDomainAllowlistDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_shared_link_to_stack_details") {
                    return .dashSharedLinkToStackDetails(try Dropbox.TeamLogEventDetailsDashSharedLinkToStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_unarchived_stack_details") {
                    return .dashUnarchivedStackDetails(try Dropbox.TeamLogEventDetailsDashUnarchivedStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_viewed_company_stack_details") {
                    return .dashViewedCompanyStackDetails(try Dropbox.TeamLogEventDetailsDashViewedCompanyStackDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_change_ip_desktop_details") {
                    return .deviceChangeIpDesktopDetails(try Dropbox.TeamLogEventDetailsDeviceChangeIpDesktopDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_change_ip_web_details") {
                    return .deviceChangeIpWebDetails(try Dropbox.TeamLogEventDetailsDeviceChangeIpWebDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_delete_on_unlink_fail_details") {
                    return .deviceDeleteOnUnlinkFailDetails(try Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkFailDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_link_fail_details") { return .deviceLinkFailDetails(try Dropbox.TeamLogEventDetailsDeviceLinkFailDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("device_unlink_details") { return .deviceUnlinkDetails(try Dropbox.TeamLogEventDetailsDeviceUnlinkDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dropbox_passwords_exported_details") {
                    return .dropboxPasswordsExportedDetails(try Dropbox.TeamLogEventDetailsDropboxPasswordsExportedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_change_availability_details") {
                    return .accountCaptureChangeAvailabilityDetails(try Dropbox.TeamLogEventDetailsAccountCaptureChangeAvailabilityDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_migrate_account_details") {
                    return .accountCaptureMigrateAccountDetails(try Dropbox.TeamLogEventDetailsAccountCaptureMigrateAccountDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_notification_emails_sent_details") {
                    return .accountCaptureNotificationEmailsSentDetails(try Dropbox.TeamLogEventDetailsAccountCaptureNotificationEmailsSentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_relinquish_account_details") {
                    return .accountCaptureRelinquishAccountDetails(try Dropbox.TeamLogEventDetailsAccountCaptureRelinquishAccountDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_verification_add_domain_fail_details") {
                    return .domainVerificationAddDomainFailDetails(try Dropbox.TeamLogEventDetailsDomainVerificationAddDomainFailDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_verification_add_domain_success_details") {
                    return .domainVerificationAddDomainSuccessDetails(try Dropbox.TeamLogEventDetailsDomainVerificationAddDomainSuccessDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_verification_remove_domain_details") {
                    return .domainVerificationRemoveDomainDetails(try Dropbox.TeamLogEventDetailsDomainVerificationRemoveDomainDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_cancel_team_key_rotation_details") {
                    return .encryptedFolderCancelTeamKeyRotationDetails(try Dropbox.TeamLogEventDetailsEncryptedFolderCancelTeamKeyRotationDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_enroll_backup_key_details") {
                    return .encryptedFolderEnrollBackupKeyDetails(try Dropbox.TeamLogEventDetailsEncryptedFolderEnrollBackupKeyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_enroll_client_details") {
                    return .encryptedFolderEnrollClientDetails(try Dropbox.TeamLogEventDetailsEncryptedFolderEnrollClientDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_init_team_key_rotation_details") {
                    return .encryptedFolderInitTeamKeyRotationDetails(try Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamKeyRotationDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_remove_backup_key_details") {
                    return .encryptedFolderRemoveBackupKeyDetails(try Dropbox.TeamLogEventDetailsEncryptedFolderRemoveBackupKeyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_rotate_team_key_details") {
                    return .encryptedFolderRotateTeamKeyDetails(try Dropbox.TeamLogEventDetailsEncryptedFolderRotateTeamKeyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_unenroll_client_details") {
                    return .encryptedFolderUnenrollClientDetails(try Dropbox.TeamLogEventDetailsEncryptedFolderUnenrollClientDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_activate_key_details") {
                    return .teamEncryptionKeyActivateKeyDetails(try Dropbox.TeamLogEventDetailsTeamEncryptionKeyActivateKeyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_copy_details") { return .fileCopyDetails(try Dropbox.TeamLogEventDetailsFileCopyDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_move_details") { return .fileMoveDetails(try Dropbox.TeamLogEventDetailsFileMoveDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_rename_details") { return .fileRenameDetails(try Dropbox.TeamLogEventDetailsFileRenameDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_save_copy_reference_details") {
                    return .fileSaveCopyReferenceDetails(try Dropbox.TeamLogEventDetailsFileSaveCopyReferenceDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folder_overview_description_changed_details") {
                    return .folderOverviewDescriptionChangedDetails(try Dropbox.TeamLogEventDetailsFolderOverviewDescriptionChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("object_label_added_details") {
                    return .objectLabelAddedDetails(try Dropbox.TeamLogEventDetailsObjectLabelAddedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("object_label_removed_details") {
                    return .objectLabelRemovedDetails(try Dropbox.TeamLogEventDetailsObjectLabelRemovedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("object_label_updated_value_details") {
                    return .objectLabelUpdatedValueDetails(try Dropbox.TeamLogEventDetailsObjectLabelUpdatedValueDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_team_project_created_details") {
                    return .replayTeamProjectCreatedDetails(try Dropbox.TeamLogEventDetailsReplayTeamProjectCreatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("rewind_folder_details") { return .rewindFolderDetails(try Dropbox.TeamLogEventDetailsRewindFolderDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_tags_added_details") { return .userTagsAddedDetails(try Dropbox.TeamLogEventDetailsUserTagsAddedDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_tags_removed_details") {
                    return .userTagsRemovedDetails(try Dropbox.TeamLogEventDetailsUserTagsRemovedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_request_change_details") {
                    return .fileRequestChangeDetails(try Dropbox.TeamLogEventDetailsFileRequestChangeDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_request_receive_file_details") {
                    return .fileRequestReceiveFileDetails(try Dropbox.TeamLogEventDetailsFileRequestReceiveFileDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_add_external_id_details") {
                    return .groupAddExternalIdDetails(try Dropbox.TeamLogEventDetailsGroupAddExternalIdDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_add_member_details") { return .groupAddMemberDetails(try Dropbox.TeamLogEventDetailsGroupAddMemberDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_change_management_type_details") {
                    return .groupChangeManagementTypeDetails(try Dropbox.TeamLogEventDetailsGroupChangeManagementTypeDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_change_member_role_details") {
                    return .groupChangeMemberRoleDetails(try Dropbox.TeamLogEventDetailsGroupChangeMemberRoleDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_remove_external_id_details") {
                    return .groupRemoveExternalIdDetails(try Dropbox.TeamLogEventDetailsGroupRemoveExternalIdDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_error_details") { return .emmErrorDetails(try Dropbox.TeamLogEventDetailsEmmErrorDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("login_success_details") { return .loginSuccessDetails(try Dropbox.TeamLogEventDetailsLoginSuccessDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_error_details") { return .ssoErrorDetails(try Dropbox.TeamLogEventDetailsSsoErrorDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("delete_team_invite_link_details") {
                    return .deleteTeamInviteLinkDetails(try Dropbox.TeamLogEventDetailsDeleteTeamInviteLinkDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_add_external_id_details") {
                    return .memberAddExternalIdDetails(try Dropbox.TeamLogEventDetailsMemberAddExternalIdDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_add_name_details") { return .memberAddNameDetails(try Dropbox.TeamLogEventDetailsMemberAddNameDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_change_email_details") {
                    return .memberChangeEmailDetails(try Dropbox.TeamLogEventDetailsMemberChangeEmailDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_change_name_details") {
                    return .memberChangeNameDetails(try Dropbox.TeamLogEventDetailsMemberChangeNameDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_change_status_details") {
                    return .memberChangeStatusDetails(try Dropbox.TeamLogEventDetailsMemberChangeStatusDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_remove_external_id_details") {
                    return .memberRemoveExternalIdDetails(try Dropbox.TeamLogEventDetailsMemberRemoveExternalIdDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_add_custom_quota_details") {
                    return .memberSpaceLimitsAddCustomQuotaDetails(try Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddCustomQuotaDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_suggest_details") { return .memberSuggestDetails(try Dropbox.TeamLogEventDetailsMemberSuggestDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("pending_secondary_email_added_details") {
                    return .pendingSecondaryEmailAddedDetails(try Dropbox.TeamLogEventDetailsPendingSecondaryEmailAddedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("secondary_email_deleted_details") {
                    return .secondaryEmailDeletedDetails(try Dropbox.TeamLogEventDetailsSecondaryEmailDeletedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("secondary_email_verified_details") {
                    return .secondaryEmailVerifiedDetails(try Dropbox.TeamLogEventDetailsSecondaryEmailVerifiedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_add_member_details") {
                    return .paperContentAddMemberDetails(try Dropbox.TeamLogEventDetailsPaperContentAddMemberDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_archive_details") {
                    return .paperContentArchiveDetails(try Dropbox.TeamLogEventDetailsPaperContentArchiveDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_create_details") {
                    return .paperContentCreateDetails(try Dropbox.TeamLogEventDetailsPaperContentCreateDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_permanently_delete_details") {
                    return .paperContentPermanentlyDeleteDetails(try Dropbox.TeamLogEventDetailsPaperContentPermanentlyDeleteDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_remove_from_folder_details") {
                    return .paperContentRemoveFromFolderDetails(try Dropbox.TeamLogEventDetailsPaperContentRemoveFromFolderDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_remove_member_details") {
                    return .paperContentRemoveMemberDetails(try Dropbox.TeamLogEventDetailsPaperContentRemoveMemberDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_rename_details") {
                    return .paperContentRenameDetails(try Dropbox.TeamLogEventDetailsPaperContentRenameDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_content_restore_details") {
                    return .paperContentRestoreDetails(try Dropbox.TeamLogEventDetailsPaperContentRestoreDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_add_comment_details") {
                    return .paperDocAddCommentDetails(try Dropbox.TeamLogEventDetailsPaperDocAddCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_change_sharing_policy_details") {
                    return .paperDocChangeSharingPolicyDetails(try Dropbox.TeamLogEventDetailsPaperDocChangeSharingPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_deleted_details") {
                    return .paperDocDeletedDetails(try Dropbox.TeamLogEventDetailsPaperDocDeletedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_delete_comment_details") {
                    return .paperDocDeleteCommentDetails(try Dropbox.TeamLogEventDetailsPaperDocDeleteCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_edit_details") { return .paperDocEditDetails(try Dropbox.TeamLogEventDetailsPaperDocEditDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_edit_comment_details") {
                    return .paperDocEditCommentDetails(try Dropbox.TeamLogEventDetailsPaperDocEditCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_followed_details") {
                    return .paperDocFollowedDetails(try Dropbox.TeamLogEventDetailsPaperDocFollowedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_mention_details") {
                    return .paperDocMentionDetails(try Dropbox.TeamLogEventDetailsPaperDocMentionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_request_access_details") {
                    return .paperDocRequestAccessDetails(try Dropbox.TeamLogEventDetailsPaperDocRequestAccessDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_resolve_comment_details") {
                    return .paperDocResolveCommentDetails(try Dropbox.TeamLogEventDetailsPaperDocResolveCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_revert_details") { return .paperDocRevertDetails(try Dropbox.TeamLogEventDetailsPaperDocRevertDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_doc_slack_share_details") {
                    return .paperDocSlackShareDetails(try Dropbox.TeamLogEventDetailsPaperDocSlackShareDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_team_invite_details") {
                    return .paperDocTeamInviteDetails(try Dropbox.TeamLogEventDetailsPaperDocTeamInviteDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_trashed_details") {
                    return .paperDocTrashedDetails(try Dropbox.TeamLogEventDetailsPaperDocTrashedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_unresolve_comment_details") {
                    return .paperDocUnresolveCommentDetails(try Dropbox.TeamLogEventDetailsPaperDocUnresolveCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_untrashed_details") {
                    return .paperDocUntrashedDetails(try Dropbox.TeamLogEventDetailsPaperDocUntrashedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_doc_view_details") { return .paperDocViewDetails(try Dropbox.TeamLogEventDetailsPaperDocViewDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_external_view_allow_details") {
                    return .paperExternalViewAllowDetails(try Dropbox.TeamLogEventDetailsPaperExternalViewAllowDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_external_view_default_team_details") {
                    return .paperExternalViewDefaultTeamDetails(try Dropbox.TeamLogEventDetailsPaperExternalViewDefaultTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_external_view_forbid_details") {
                    return .paperExternalViewForbidDetails(try Dropbox.TeamLogEventDetailsPaperExternalViewForbidDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_folder_deleted_details") {
                    return .paperFolderDeletedDetails(try Dropbox.TeamLogEventDetailsPaperFolderDeletedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_folder_followed_details") {
                    return .paperFolderFollowedDetails(try Dropbox.TeamLogEventDetailsPaperFolderFollowedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_folder_team_invite_details") {
                    return .paperFolderTeamInviteDetails(try Dropbox.TeamLogEventDetailsPaperFolderTeamInviteDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_published_link_create_details") {
                    return .paperPublishedLinkCreateDetails(try Dropbox.TeamLogEventDetailsPaperPublishedLinkCreateDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_published_link_disabled_details") {
                    return .paperPublishedLinkDisabledDetails(try Dropbox.TeamLogEventDetailsPaperPublishedLinkDisabledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_published_link_view_details") {
                    return .paperPublishedLinkViewDetails(try Dropbox.TeamLogEventDetailsPaperPublishedLinkViewDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_add_collaborator_details") {
                    return .protectActionAddCollaboratorDetails(try Dropbox.TeamLogEventDetailsProtectActionAddCollaboratorDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_add_link_details") {
                    return .protectActionAddLinkDetails(try Dropbox.TeamLogEventDetailsProtectActionAddLinkDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_delete_details") {
                    return .protectActionDeleteDetails(try Dropbox.TeamLogEventDetailsProtectActionDeleteDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_export_details") {
                    return .protectActionExportDetails(try Dropbox.TeamLogEventDetailsProtectActionExportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_remove_collaborator_details") {
                    return .protectActionRemoveCollaboratorDetails(try Dropbox.TeamLogEventDetailsProtectActionRemoveCollaboratorDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_remove_domains_details") {
                    return .protectActionRemoveDomainsDetails(try Dropbox.TeamLogEventDetailsProtectActionRemoveDomainsDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_remove_link_details") {
                    return .protectActionRemoveLinkDetails(try Dropbox.TeamLogEventDetailsProtectActionRemoveLinkDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_action_stop_sharing_details") {
                    return .protectActionStopSharingDetails(try Dropbox.TeamLogEventDetailsProtectActionStopSharingDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_policy_activated_details") {
                    return .protectPolicyActivatedDetails(try Dropbox.TeamLogEventDetailsProtectPolicyActivatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_policy_deactivated_details") {
                    return .protectPolicyDeactivatedDetails(try Dropbox.TeamLogEventDetailsProtectPolicyDeactivatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_policy_scheduled_details") {
                    return .protectPolicyScheduledDetails(try Dropbox.TeamLogEventDetailsProtectPolicyScheduledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_policy_updated_details") {
                    return .protectPolicyUpdatedDetails(try Dropbox.TeamLogEventDetailsProtectPolicyUpdatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_report_view_details") {
                    return .protectReportViewDetails(try Dropbox.TeamLogEventDetailsProtectReportViewDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("classification_create_report_fail_details") {
                    return .classificationCreateReportFailDetails(try Dropbox.TeamLogEventDetailsClassificationCreateReportFailDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("export_members_report_fail_details") {
                    return .exportMembersReportFailDetails(try Dropbox.TeamLogEventDetailsExportMembersReportFailDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_sharing_report_failed_details") {
                    return .externalSharingReportFailedDetails(try Dropbox.TeamLogEventDetailsExternalSharingReportFailedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_access_details_create_report_failed_details") {
                    return .memberAccessDetailsCreateReportFailedDetails(try Dropbox.TeamLogEventDetailsMemberAccessDetailsCreateReportFailedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_expiration_link_gen_report_failed_details") {
                    return .noExpirationLinkGenReportFailedDetails(try Dropbox.TeamLogEventDetailsNoExpirationLinkGenReportFailedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_password_link_gen_report_failed_details") {
                    return .noPasswordLinkGenReportFailedDetails(try Dropbox.TeamLogEventDetailsNoPasswordLinkGenReportFailedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_password_link_view_report_failed_details") {
                    return .noPasswordLinkViewReportFailedDetails(try Dropbox.TeamLogEventDetailsNoPasswordLinkViewReportFailedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("outdated_link_view_report_failed_details") {
                    return .outdatedLinkViewReportFailedDetails(try Dropbox.TeamLogEventDetailsOutdatedLinkViewReportFailedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ransomware_alert_create_report_failed_details") {
                    return .ransomwareAlertCreateReportFailedDetails(try Dropbox.TeamLogEventDetailsRansomwareAlertCreateReportFailedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folders_create_report_failed_details") {
                    return .sharedFoldersCreateReportFailedDetails(try Dropbox.TeamLogEventDetailsSharedFoldersCreateReportFailedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_activity_create_report_fail_details") {
                    return .teamActivityCreateReportFailDetails(try Dropbox.TeamLogEventDetailsTeamActivityCreateReportFailDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folders_create_report_failed_details") {
                    return .teamFoldersCreateReportFailedDetails(try Dropbox.TeamLogEventDetailsTeamFoldersCreateReportFailedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_storage_create_report_failed_details") {
                    return .teamStorageCreateReportFailedDetails(try Dropbox.TeamLogEventDetailsTeamStorageCreateReportFailedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("collection_share_details") {
                    return .collectionShareDetails(try Dropbox.TeamLogEventDetailsCollectionShareDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_file_add_details") {
                    return .fileTransfersFileAddDetails(try Dropbox.TeamLogEventDetailsFileTransfersFileAddDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_transfer_delete_details") {
                    return .fileTransfersTransferDeleteDetails(try Dropbox.TeamLogEventDetailsFileTransfersTransferDeleteDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_transfer_download_details") {
                    return .fileTransfersTransferDownloadDetails(try Dropbox.TeamLogEventDetailsFileTransfersTransferDownloadDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_transfer_send_details") {
                    return .fileTransfersTransferSendDetails(try Dropbox.TeamLogEventDetailsFileTransfersTransferSendDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_transfers_transfer_view_details") {
                    return .fileTransfersTransferViewDetails(try Dropbox.TeamLogEventDetailsFileTransfersTransferViewDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_shared_link_revoked_details") {
                    return .mediaHubSharedLinkRevokedDetails(try Dropbox.TeamLogEventDetailsMediaHubSharedLinkRevokedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_link_created_details") {
                    return .sendAndTrackLinkCreatedDetails(try Dropbox.TeamLogEventDetailsSendAndTrackLinkCreatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_link_deleted_details") {
                    return .sendAndTrackLinkDeletedDetails(try Dropbox.TeamLogEventDetailsSendAndTrackLinkDeletedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_link_updated_details") {
                    return .sendAndTrackLinkUpdatedDetails(try Dropbox.TeamLogEventDetailsSendAndTrackLinkUpdatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_link_viewed_details") {
                    return .sendAndTrackLinkViewedDetails(try Dropbox.TeamLogEventDetailsSendAndTrackLinkViewedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sf_invite_group_details") { return .sfInviteGroupDetails(try Dropbox.TeamLogEventDetailsSfInviteGroupDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_content_add_member_details") {
                    return .sharedContentAddMemberDetails(try Dropbox.TeamLogEventDetailsSharedContentAddMemberDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_downloads_policy_details") {
                    return .sharedContentChangeDownloadsPolicyDetails(try Dropbox.TeamLogEventDetailsSharedContentChangeDownloadsPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_link_audience_details") {
                    return .sharedContentChangeLinkAudienceDetails(try Dropbox.TeamLogEventDetailsSharedContentChangeLinkAudienceDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_member_role_details") {
                    return .sharedContentChangeMemberRoleDetails(try Dropbox.TeamLogEventDetailsSharedContentChangeMemberRoleDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_viewer_info_policy_details") {
                    return .sharedContentChangeViewerInfoPolicyDetails(try Dropbox.TeamLogEventDetailsSharedContentChangeViewerInfoPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_remove_invitees_details") {
                    return .sharedContentRemoveInviteesDetails(try Dropbox.TeamLogEventDetailsSharedContentRemoveInviteesDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_restore_member_details") {
                    return .sharedContentRestoreMemberDetails(try Dropbox.TeamLogEventDetailsSharedContentRestoreMemberDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_change_link_policy_details") {
                    return .sharedFolderChangeLinkPolicyDetails(try Dropbox.TeamLogEventDetailsSharedFolderChangeLinkPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_change_members_inheritance_policy_details") {
                    return .sharedFolderChangeMembersInheritancePolicyDetails(try Dropbox.TeamLogEventDetailsSharedFolderChangeMembersInheritancePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_change_members_management_policy_details") {
                    return .sharedFolderChangeMembersManagementPolicyDetails(try Dropbox.TeamLogEventDetailsSharedFolderChangeMembersManagementPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_change_members_policy_details") {
                    return .sharedFolderChangeMembersPolicyDetails(try Dropbox.TeamLogEventDetailsSharedFolderChangeMembersPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_transfer_ownership_details") {
                    return .sharedFolderTransferOwnershipDetails(try Dropbox.TeamLogEventDetailsSharedFolderTransferOwnershipDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_add_expiry_details") {
                    return .sharedLinkAddExpiryDetails(try Dropbox.TeamLogEventDetailsSharedLinkAddExpiryDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_change_visibility_details") {
                    return .sharedLinkChangeVisibilityDetails(try Dropbox.TeamLogEventDetailsSharedLinkChangeVisibilityDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_add_expiration_details") {
                    return .sharedLinkSettingsAddExpirationDetails(try Dropbox.TeamLogEventDetailsSharedLinkSettingsAddExpirationDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_add_password_details") {
                    return .sharedLinkSettingsAddPasswordDetails(try Dropbox.TeamLogEventDetailsSharedLinkSettingsAddPasswordDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_allow_download_disabled_details") {
                    return .sharedLinkSettingsAllowDownloadDisabledDetails(try Dropbox.TeamLogEventDetailsSharedLinkSettingsAllowDownloadDisabledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_allow_download_enabled_details") {
                    return .sharedLinkSettingsAllowDownloadEnabledDetails(try Dropbox.TeamLogEventDetailsSharedLinkSettingsAllowDownloadEnabledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_change_expiration_details") {
                    return .sharedLinkSettingsChangeExpirationDetails(try Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeExpirationDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_change_password_details") {
                    return .sharedLinkSettingsChangePasswordDetails(try Dropbox.TeamLogEventDetailsSharedLinkSettingsChangePasswordDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_remove_expiration_details") {
                    return .sharedLinkSettingsRemoveExpirationDetails(try Dropbox.TeamLogEventDetailsSharedLinkSettingsRemoveExpirationDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_settings_remove_password_details") {
                    return .sharedLinkSettingsRemovePasswordDetails(try Dropbox.TeamLogEventDetailsSharedLinkSettingsRemovePasswordDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_access_granted_details") {
                    return .showcaseAccessGrantedDetails(try Dropbox.TeamLogEventDetailsShowcaseAccessGrantedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_add_member_details") {
                    return .showcaseAddMemberDetails(try Dropbox.TeamLogEventDetailsShowcaseAddMemberDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_archived_details") {
                    return .showcaseArchivedDetails(try Dropbox.TeamLogEventDetailsShowcaseArchivedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_created_details") {
                    return .showcaseCreatedDetails(try Dropbox.TeamLogEventDetailsShowcaseCreatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_delete_comment_details") {
                    return .showcaseDeleteCommentDetails(try Dropbox.TeamLogEventDetailsShowcaseDeleteCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_edited_details") { return .showcaseEditedDetails(try Dropbox.TeamLogEventDetailsShowcaseEditedDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_edit_comment_details") {
                    return .showcaseEditCommentDetails(try Dropbox.TeamLogEventDetailsShowcaseEditCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_file_added_details") {
                    return .showcaseFileAddedDetails(try Dropbox.TeamLogEventDetailsShowcaseFileAddedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_file_removed_details") {
                    return .showcaseFileRemovedDetails(try Dropbox.TeamLogEventDetailsShowcaseFileRemovedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_file_view_details") {
                    return .showcaseFileViewDetails(try Dropbox.TeamLogEventDetailsShowcaseFileViewDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_permanently_deleted_details") {
                    return .showcasePermanentlyDeletedDetails(try Dropbox.TeamLogEventDetailsShowcasePermanentlyDeletedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_post_comment_details") {
                    return .showcasePostCommentDetails(try Dropbox.TeamLogEventDetailsShowcasePostCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_remove_member_details") {
                    return .showcaseRemoveMemberDetails(try Dropbox.TeamLogEventDetailsShowcaseRemoveMemberDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_renamed_details") {
                    return .showcaseRenamedDetails(try Dropbox.TeamLogEventDetailsShowcaseRenamedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_request_access_details") {
                    return .showcaseRequestAccessDetails(try Dropbox.TeamLogEventDetailsShowcaseRequestAccessDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_resolve_comment_details") {
                    return .showcaseResolveCommentDetails(try Dropbox.TeamLogEventDetailsShowcaseResolveCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_restored_details") {
                    return .showcaseRestoredDetails(try Dropbox.TeamLogEventDetailsShowcaseRestoredDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_trashed_details") {
                    return .showcaseTrashedDetails(try Dropbox.TeamLogEventDetailsShowcaseTrashedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_trashed_deprecated_details") {
                    return .showcaseTrashedDeprecatedDetails(try Dropbox.TeamLogEventDetailsShowcaseTrashedDeprecatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_unresolve_comment_details") {
                    return .showcaseUnresolveCommentDetails(try Dropbox.TeamLogEventDetailsShowcaseUnresolveCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_untrashed_details") {
                    return .showcaseUntrashedDetails(try Dropbox.TeamLogEventDetailsShowcaseUntrashedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_untrashed_deprecated_details") {
                    return .showcaseUntrashedDeprecatedDetails(try Dropbox.TeamLogEventDetailsShowcaseUntrashedDeprecatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("showcase_view_details") { return .showcaseViewDetails(try Dropbox.TeamLogEventDetailsShowcaseViewDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_add_cert_details") { return .ssoAddCertDetails(try Dropbox.TeamLogEventDetailsSsoAddCertDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_add_login_url_details") {
                    return .ssoAddLoginUrlDetails(try Dropbox.TeamLogEventDetailsSsoAddLoginUrlDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sso_change_cert_details") { return .ssoChangeCertDetails(try Dropbox.TeamLogEventDetailsSsoChangeCertDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso_remove_login_url_details") {
                    return .ssoRemoveLoginUrlDetails(try Dropbox.TeamLogEventDetailsSsoRemoveLoginUrlDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sso_remove_logout_url_details") {
                    return .ssoRemoveLogoutUrlDetails(try Dropbox.TeamLogEventDetailsSsoRemoveLogoutUrlDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_change_status_details") {
                    return .teamFolderChangeStatusDetails(try Dropbox.TeamLogEventDetailsTeamFolderChangeStatusDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_downgrade_details") {
                    return .teamFolderDowngradeDetails(try Dropbox.TeamLogEventDetailsTeamFolderDowngradeDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_space_limits_change_caps_type_details") {
                    return .teamFolderSpaceLimitsChangeCapsTypeDetails(try Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeCapsTypeDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_space_limits_change_limit_details") {
                    return .teamFolderSpaceLimitsChangeLimitDetails(try Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeLimitDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_space_limits_change_notification_target_details") {
                    return .teamFolderSpaceLimitsChangeNotificationTargetDetails(try Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeNotificationTargetDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("account_capture_change_policy_details") {
                    return .accountCaptureChangePolicyDetails(try Dropbox.TeamLogEventDetailsAccountCaptureChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("apple_login_change_policy_details") {
                    return .appleLoginChangePolicyDetails(try Dropbox.TeamLogEventDetailsAppleLoginChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("content_deletion_protection_change_policy_details") {
                    return .contentDeletionProtectionChangePolicyDetails(try Dropbox.TeamLogEventDetailsContentDeletionProtectionChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("data_placement_restriction_satisfy_policy_details") {
                    return .dataPlacementRestrictionSatisfyPolicyDetails(try Dropbox.TeamLogEventDetailsDataPlacementRestrictionSatisfyPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_change_policy_details") {
                    return .emmChangePolicyDetails(try Dropbox.TeamLogEventDetailsEmmChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("enterprise_managed_auth_policy_changed_details") {
                    return .enterpriseManagedAuthPolicyChangedDetails(try Dropbox.TeamLogEventDetailsEnterpriseManagedAuthPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("extended_version_history_change_policy_details") {
                    return .extendedVersionHistoryChangePolicyDetails(try Dropbox.TeamLogEventDetailsExtendedVersionHistoryChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_comments_change_policy_details") {
                    return .fileCommentsChangePolicyDetails(try Dropbox.TeamLogEventDetailsFileCommentsChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_requests_change_policy_details") {
                    return .fileRequestsChangePolicyDetails(try Dropbox.TeamLogEventDetailsFileRequestsChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("flexible_file_names_policy_changed_details") {
                    return .flexibleFileNamesPolicyChangedDetails(try Dropbox.TeamLogEventDetailsFlexibleFileNamesPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("google_sso_change_policy_details") {
                    return .googleSsoChangePolicyDetails(try Dropbox.TeamLogEventDetailsGoogleSsoChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_user_management_change_policy_details") {
                    return .groupUserManagementChangePolicyDetails(try Dropbox.TeamLogEventDetailsGroupUserManagementChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_requests_change_policy_details") {
                    return .memberRequestsChangePolicyDetails(try Dropbox.TeamLogEventDetailsMemberRequestsChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_suggestions_change_policy_details") {
                    return .memberSuggestionsChangePolicyDetails(try Dropbox.TeamLogEventDetailsMemberSuggestionsChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("microsoft_login_change_policy_details") {
                    return .microsoftLoginChangePolicyDetails(try Dropbox.TeamLogEventDetailsMicrosoftLoginChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("microsoft_office_addin_change_policy_details") {
                    return .microsoftOfficeAddinChangePolicyDetails(try Dropbox.TeamLogEventDetailsMicrosoftOfficeAddinChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("multi_team_identity_policy_changed_details") {
                    return .multiTeamIdentityPolicyChangedDetails(try Dropbox.TeamLogEventDetailsMultiTeamIdentityPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("network_control_change_policy_details") {
                    return .networkControlChangePolicyDetails(try Dropbox.TeamLogEventDetailsNetworkControlChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_change_deployment_policy_details") {
                    return .paperChangeDeploymentPolicyDetails(try Dropbox.TeamLogEventDetailsPaperChangeDeploymentPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_change_member_link_policy_details") {
                    return .paperChangeMemberLinkPolicyDetails(try Dropbox.TeamLogEventDetailsPaperChangeMemberLinkPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_change_member_policy_details") {
                    return .paperChangeMemberPolicyDetails(try Dropbox.TeamLogEventDetailsPaperChangeMemberPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_change_policy_details") {
                    return .paperChangePolicyDetails(try Dropbox.TeamLogEventDetailsPaperChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("passkey_login_policy_changed_details") {
                    return .passkeyLoginPolicyChangedDetails(try Dropbox.TeamLogEventDetailsPasskeyLoginPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("permanent_delete_change_policy_details") {
                    return .permanentDeleteChangePolicyDetails(try Dropbox.TeamLogEventDetailsPermanentDeleteChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_folder_join_policy_details") {
                    return .sharingChangeFolderJoinPolicyDetails(try Dropbox.TeamLogEventDetailsSharingChangeFolderJoinPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_link_allow_change_expiration_policy_details") {
                    return .sharingChangeLinkAllowChangeExpirationPolicyDetails(try Dropbox.TeamLogEventDetailsSharingChangeLinkAllowChangeExpirationPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_link_default_expiration_policy_details") {
                    return .sharingChangeLinkDefaultExpirationPolicyDetails(try Dropbox.TeamLogEventDetailsSharingChangeLinkDefaultExpirationPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_link_enforce_password_policy_details") {
                    return .sharingChangeLinkEnforcePasswordPolicyDetails(try Dropbox.TeamLogEventDetailsSharingChangeLinkEnforcePasswordPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_link_policy_details") {
                    return .sharingChangeLinkPolicyDetails(try Dropbox.TeamLogEventDetailsSharingChangeLinkPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sharing_change_member_policy_details") {
                    return .sharingChangeMemberPolicyDetails(try Dropbox.TeamLogEventDetailsSharingChangeMemberPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sso_change_policy_details") {
                    return .ssoChangePolicyDetails(try Dropbox.TeamLogEventDetailsSsoChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("stack_cross_team_access_policy_changed_details") {
                    return .stackCrossTeamAccessPolicyChangedDetails(try Dropbox.TeamLogEventDetailsStackCrossTeamAccessPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_member_storage_request_policy_changed_details") {
                    return .teamMemberStorageRequestPolicyChangedDetails(try Dropbox.TeamLogEventDetailsTeamMemberStorageRequestPolicyChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("tfa_change_policy_details") {
                    return .tfaChangePolicyDetails(try Dropbox.TeamLogEventDetailsTfaChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("two_account_change_policy_details") {
                    return .twoAccountChangePolicyDetails(try Dropbox.TeamLogEventDetailsTwoAccountChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_from_details") { return .teamMergeFromDetails(try Dropbox.TeamLogEventDetailsTeamMergeFromDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_merge_to_details") { return .teamMergeToDetails(try Dropbox.TeamLogEventDetailsTeamMergeToDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_profile_change_name_details") {
                    return .teamProfileChangeNameDetails(try Dropbox.TeamLogEventDetailsTeamProfileChangeNameDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("tfa_change_status_details") {
                    return .tfaChangeStatusDetails(try Dropbox.TeamLogEventDetailsTfaChangeStatusDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ended_enterprise_admin_session_deprecated_details") {
                    return .endedEnterpriseAdminSessionDeprecatedDetails(try Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDeprecatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("started_enterprise_admin_session_details") {
                    return .startedEnterpriseAdminSessionDetails(try Dropbox.TeamLogEventDetailsStartedEnterpriseAdminSessionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_accepted_details") {
                    return .teamMergeRequestAcceptedDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_canceled_details") {
                    return .teamMergeRequestCanceledDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_expired_details") {
                    return .teamMergeRequestExpiredDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_expired_shown_to_secondary_team_details") {
                    return .teamMergeRequestExpiredShownToSecondaryTeamDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredShownToSecondaryTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_rejected_shown_to_secondary_team_details") {
                    return .teamMergeRequestRejectedShownToSecondaryTeamDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToSecondaryTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_reminder_details") {
                    return .teamMergeRequestReminderDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestReminderDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_reminder_shown_to_secondary_team_details") {
                    return .teamMergeRequestReminderShownToSecondaryTeamDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToSecondaryTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_revoked_details") {
                    return .teamMergeRequestRevokedDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestRevokedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_sent_shown_to_secondary_team_details") {
                    return .teamMergeRequestSentShownToSecondaryTeamDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToSecondaryTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_add_comment_details") { return .fileAddCommentDetails(try Dropbox.TeamLogEventDetailsFileAddCommentDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_delete_comment_details") {
                    return .fileDeleteCommentDetails(try Dropbox.TeamLogEventDetailsFileDeleteCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_like_comment_details") {
                    return .fileLikeCommentDetails(try Dropbox.TeamLogEventDetailsFileLikeCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_resolve_comment_details") {
                    return .fileResolveCommentDetails(try Dropbox.TeamLogEventDetailsFileResolveCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_unlike_comment_details") {
                    return .fileUnlikeCommentDetails(try Dropbox.TeamLogEventDetailsFileUnlikeCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_unresolve_comment_details") {
                    return .fileUnresolveCommentDetails(try Dropbox.TeamLogEventDetailsFileUnresolveCommentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("dash_viewed_external_ai_activity_report_details") {
                    return .dashViewedExternalAiActivityReportDetails(try Dropbox.TeamLogEventDetailsDashViewedExternalAiActivityReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_change_ip_mobile_details") {
                    return .deviceChangeIpMobileDetails(try Dropbox.TeamLogEventDetailsDeviceChangeIpMobileDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_delete_on_unlink_success_details") {
                    return .deviceDeleteOnUnlinkSuccessDetails(try Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkSuccessDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_link_success_details") {
                    return .deviceLinkSuccessDetails(try Dropbox.TeamLogEventDetailsDeviceLinkSuccessDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_management_disabled_details") {
                    return .deviceManagementDisabledDetails(try Dropbox.TeamLogEventDetailsDeviceManagementDisabledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_management_enabled_details") {
                    return .deviceManagementEnabledDetails(try Dropbox.TeamLogEventDetailsDeviceManagementEnabledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_refresh_auth_token_details") {
                    return .emmRefreshAuthTokenDetails(try Dropbox.TeamLogEventDetailsEmmRefreshAuthTokenDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("disabled_domain_invites_details") {
                    return .disabledDomainInvitesDetails(try Dropbox.TeamLogEventDetailsDisabledDomainInvitesDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_approve_request_to_join_team_details") {
                    return .domainInvitesApproveRequestToJoinTeamDetails(try Dropbox.TeamLogEventDetailsDomainInvitesApproveRequestToJoinTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_decline_request_to_join_team_details") {
                    return .domainInvitesDeclineRequestToJoinTeamDetails(try Dropbox.TeamLogEventDetailsDomainInvitesDeclineRequestToJoinTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_request_to_join_team_details") {
                    return .domainInvitesRequestToJoinTeamDetails(try Dropbox.TeamLogEventDetailsDomainInvitesRequestToJoinTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_set_invite_new_user_pref_to_no_details") {
                    return .domainInvitesSetInviteNewUserPrefToNoDetails(try Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToNoDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("domain_invites_set_invite_new_user_pref_to_yes_details") {
                    return .domainInvitesSetInviteNewUserPrefToYesDetails(try Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToYesDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("enabled_domain_invites_details") {
                    return .enabledDomainInvitesDetails(try Dropbox.TeamLogEventDetailsEnabledDomainInvitesDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_enroll_team_details") {
                    return .encryptedFolderEnrollTeamDetails(try Dropbox.TeamLogEventDetailsEncryptedFolderEnrollTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_finish_team_unenrollment_details") {
                    return .encryptedFolderFinishTeamUnenrollmentDetails(try Dropbox.TeamLogEventDetailsEncryptedFolderFinishTeamUnenrollmentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encrypted_folder_init_team_unenrollment_details") {
                    return .encryptedFolderInitTeamUnenrollmentDetails(try Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamUnenrollmentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_cancel_key_deletion_details") {
                    return .teamEncryptionKeyCancelKeyDeletionDetails(try Dropbox.TeamLogEventDetailsTeamEncryptionKeyCancelKeyDeletionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_create_key_details") {
                    return .teamEncryptionKeyCreateKeyDetails(try Dropbox.TeamLogEventDetailsTeamEncryptionKeyCreateKeyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_deactivate_key_details") {
                    return .teamEncryptionKeyDeactivateKeyDetails(try Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeactivateKeyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_delete_key_details") {
                    return .teamEncryptionKeyDeleteKeyDetails(try Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeleteKeyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_disable_key_details") {
                    return .teamEncryptionKeyDisableKeyDetails(try Dropbox.TeamLogEventDetailsTeamEncryptionKeyDisableKeyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_enable_key_details") {
                    return .teamEncryptionKeyEnableKeyDetails(try Dropbox.TeamLogEventDetailsTeamEncryptionKeyEnableKeyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_rotate_key_details") {
                    return .teamEncryptionKeyRotateKeyDetails(try Dropbox.TeamLogEventDetailsTeamEncryptionKeyRotateKeyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_encryption_key_schedule_key_deletion_details") {
                    return .teamEncryptionKeyScheduleKeyDeletionDetails(try Dropbox.TeamLogEventDetailsTeamEncryptionKeyScheduleKeyDeletionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("apply_naming_convention_details") {
                    return .applyNamingConventionDetails(try Dropbox.TeamLogEventDetailsApplyNamingConventionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("create_folder_details") { return .createFolderDetails(try Dropbox.TeamLogEventDetailsCreateFolderDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_add_details") { return .fileAddDetails(try Dropbox.TeamLogEventDetailsFileAddDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_add_from_automation_details") {
                    return .fileAddFromAutomationDetails(try Dropbox.TeamLogEventDetailsFileAddFromAutomationDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_delete_details") { return .fileDeleteDetails(try Dropbox.TeamLogEventDetailsFileDeleteDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_download_details") { return .fileDownloadDetails(try Dropbox.TeamLogEventDetailsFileDownloadDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_edit_details") { return .fileEditDetails(try Dropbox.TeamLogEventDetailsFileEditDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_get_copy_reference_details") {
                    return .fileGetCopyReferenceDetails(try Dropbox.TeamLogEventDetailsFileGetCopyReferenceDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_permanently_delete_details") {
                    return .filePermanentlyDeleteDetails(try Dropbox.TeamLogEventDetailsFilePermanentlyDeleteDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_preview_details") { return .filePreviewDetails(try Dropbox.TeamLogEventDetailsFilePreviewDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_restore_details") { return .fileRestoreDetails(try Dropbox.TeamLogEventDetailsFileRestoreDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_revert_details") { return .fileRevertDetails(try Dropbox.TeamLogEventDetailsFileRevertDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_rollback_changes_details") {
                    return .fileRollbackChangesDetails(try Dropbox.TeamLogEventDetailsFileRollbackChangesDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_file_downloaded_details") {
                    return .mediaHubFileDownloadedDetails(try Dropbox.TeamLogEventDetailsMediaHubFileDownloadedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("organize_folder_with_tidy_details") {
                    return .organizeFolderWithTidyDetails(try Dropbox.TeamLogEventDetailsOrganizeFolderWithTidyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_file_delete_details") {
                    return .replayFileDeleteDetails(try Dropbox.TeamLogEventDetailsReplayFileDeleteDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_file_downloaded_details") {
                    return .replayFileDownloadedDetails(try Dropbox.TeamLogEventDetailsReplayFileDownloadedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("undo_naming_convention_details") {
                    return .undoNamingConventionDetails(try Dropbox.TeamLogEventDetailsUndoNamingConventionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("undo_organize_folder_with_tidy_details") {
                    return .undoOrganizeFolderWithTidyDetails(try Dropbox.TeamLogEventDetailsUndoOrganizeFolderWithTidyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_request_auto_close_details") {
                    return .fileRequestAutoCloseDetails(try Dropbox.TeamLogEventDetailsFileRequestAutoCloseDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_request_close_details") {
                    return .fileRequestCloseDetails(try Dropbox.TeamLogEventDetailsFileRequestCloseDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_request_create_details") {
                    return .fileRequestCreateDetails(try Dropbox.TeamLogEventDetailsFileRequestCreateDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_request_delete_details") {
                    return .fileRequestDeleteDetails(try Dropbox.TeamLogEventDetailsFileRequestDeleteDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_create_details") { return .groupCreateDetails(try Dropbox.TeamLogEventDetailsGroupCreateDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_delete_details") { return .groupDeleteDetails(try Dropbox.TeamLogEventDetailsGroupDeleteDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_description_updated_details") {
                    return .groupDescriptionUpdatedDetails(try Dropbox.TeamLogEventDetailsGroupDescriptionUpdatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_join_policy_updated_details") {
                    return .groupJoinPolicyUpdatedDetails(try Dropbox.TeamLogEventDetailsGroupJoinPolicyUpdatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("group_moved_details") { return .groupMovedDetails(try Dropbox.TeamLogEventDetailsGroupMovedDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_remove_member_details") {
                    return .groupRemoveMemberDetails(try Dropbox.TeamLogEventDetailsGroupRemoveMemberDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("guest_admin_signed_in_via_trusted_teams_details") {
                    return .guestAdminSignedInViaTrustedTeamsDetails(try Dropbox.TeamLogEventDetailsGuestAdminSignedInViaTrustedTeamsDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("guest_admin_signed_out_via_trusted_teams_details") {
                    return .guestAdminSignedOutViaTrustedTeamsDetails(try Dropbox.TeamLogEventDetailsGuestAdminSignedOutViaTrustedTeamsDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("logout_details") { return .logoutDetails(try Dropbox.TeamLogEventDetailsLogoutDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("reseller_support_session_end_details") {
                    return .resellerSupportSessionEndDetails(try Dropbox.TeamLogEventDetailsResellerSupportSessionEndDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("reseller_support_session_start_details") {
                    return .resellerSupportSessionStartDetails(try Dropbox.TeamLogEventDetailsResellerSupportSessionStartDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_in_as_session_end_details") {
                    return .signInAsSessionEndDetails(try Dropbox.TeamLogEventDetailsSignInAsSessionEndDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sign_in_as_session_start_details") {
                    return .signInAsSessionStartDetails(try Dropbox.TeamLogEventDetailsSignInAsSessionStartDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("backup_admin_invitation_sent_details") {
                    return .backupAdminInvitationSentDetails(try Dropbox.TeamLogEventDetailsBackupAdminInvitationSentDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("backup_invitation_opened_details") {
                    return .backupInvitationOpenedDetails(try Dropbox.TeamLogEventDetailsBackupInvitationOpenedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_change_admin_role_details") {
                    return .memberChangeAdminRoleDetails(try Dropbox.TeamLogEventDetailsMemberChangeAdminRoleDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_delete_manual_contacts_details") {
                    return .memberDeleteManualContactsDetails(try Dropbox.TeamLogEventDetailsMemberDeleteManualContactsDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_delete_profile_photo_details") {
                    return .memberDeleteProfilePhotoDetails(try Dropbox.TeamLogEventDetailsMemberDeleteProfilePhotoDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_folder_contents_accessed_details") {
                    return .memberFolderContentsAccessedDetails(try Dropbox.TeamLogEventDetailsMemberFolderContentsAccessedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_permanently_delete_account_contents_details") {
                    return .memberPermanentlyDeleteAccountContentsDetails(try Dropbox.TeamLogEventDetailsMemberPermanentlyDeleteAccountContentsDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_set_profile_photo_details") {
                    return .memberSetProfilePhotoDetails(try Dropbox.TeamLogEventDetailsMemberSetProfilePhotoDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_remove_custom_quota_details") {
                    return .memberSpaceLimitsRemoveCustomQuotaDetails(try Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveCustomQuotaDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_transfer_account_contents_details") {
                    return .memberTransferAccountContentsDetails(try Dropbox.TeamLogEventDetailsMemberTransferAccountContentsDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("password_change_details") { return .passwordChangeDetails(try Dropbox.TeamLogEventDetailsPasswordChangeDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password_reset_details") { return .passwordResetDetails(try Dropbox.TeamLogEventDetailsPasswordResetDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password_reset_all_details") {
                    return .passwordResetAllDetails(try Dropbox.TeamLogEventDetailsPasswordResetAllDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("protect_internal_domains_changed_details") {
                    return .protectInternalDomainsChangedDetails(try Dropbox.TeamLogEventDetailsProtectInternalDomainsChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("classification_create_report_details") {
                    return .classificationCreateReportDetails(try Dropbox.TeamLogEventDetailsClassificationCreateReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_create_exceptions_report_details") {
                    return .emmCreateExceptionsReportDetails(try Dropbox.TeamLogEventDetailsEmmCreateExceptionsReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_create_usage_report_details") {
                    return .emmCreateUsageReportDetails(try Dropbox.TeamLogEventDetailsEmmCreateUsageReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("export_members_report_details") {
                    return .exportMembersReportDetails(try Dropbox.TeamLogEventDetailsExportMembersReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_sharing_create_report_details") {
                    return .externalSharingCreateReportDetails(try Dropbox.TeamLogEventDetailsExternalSharingCreateReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_access_details_create_report_details") {
                    return .memberAccessDetailsCreateReportDetails(try Dropbox.TeamLogEventDetailsMemberAccessDetailsCreateReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_admin_export_start_details") {
                    return .paperAdminExportStartDetails(try Dropbox.TeamLogEventDetailsPaperAdminExportStartDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("ransomware_alert_create_report_details") {
                    return .ransomwareAlertCreateReportDetails(try Dropbox.TeamLogEventDetailsRansomwareAlertCreateReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folders_create_report_details") {
                    return .sharedFoldersCreateReportDetails(try Dropbox.TeamLogEventDetailsSharedFoldersCreateReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("smart_sync_create_admin_privilege_report_details") {
                    return .smartSyncCreateAdminPrivilegeReportDetails(try Dropbox.TeamLogEventDetailsSmartSyncCreateAdminPrivilegeReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folders_create_report_details") {
                    return .teamFoldersCreateReportDetails(try Dropbox.TeamLogEventDetailsTeamFoldersCreateReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_storage_create_report_details") {
                    return .teamStorageCreateReportDetails(try Dropbox.TeamLogEventDetailsTeamStorageCreateReportDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_project_team_add_details") {
                    return .mediaHubProjectTeamAddDetails(try Dropbox.TeamLogEventDetailsMediaHubProjectTeamAddDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("media_hub_project_team_delete_details") {
                    return .mediaHubProjectTeamDeleteDetails(try Dropbox.TeamLogEventDetailsMediaHubProjectTeamDeleteDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("note_acl_invite_only_details") {
                    return .noteAclInviteOnlyDetails(try Dropbox.TeamLogEventDetailsNoteAclInviteOnlyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("note_acl_link_details") { return .noteAclLinkDetails(try Dropbox.TeamLogEventDetailsNoteAclLinkDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("note_acl_team_link_details") {
                    return .noteAclTeamLinkDetails(try Dropbox.TeamLogEventDetailsNoteAclTeamLinkDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("note_shared_details") { return .noteSharedDetails(try Dropbox.TeamLogEventDetailsNoteSharedDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("note_share_receive_details") {
                    return .noteShareReceiveDetails(try Dropbox.TeamLogEventDetailsNoteShareReceiveDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("open_note_shared_details") { return .openNoteSharedDetails(try Dropbox.TeamLogEventDetailsOpenNoteSharedDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("replay_file_shared_link_created_details") {
                    return .replayFileSharedLinkCreatedDetails(try Dropbox.TeamLogEventDetailsReplayFileSharedLinkCreatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_file_shared_link_modified_details") {
                    return .replayFileSharedLinkModifiedDetails(try Dropbox.TeamLogEventDetailsReplayFileSharedLinkModifiedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_project_team_add_details") {
                    return .replayProjectTeamAddDetails(try Dropbox.TeamLogEventDetailsReplayProjectTeamAddDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("replay_project_team_delete_details") {
                    return .replayProjectTeamDeleteDetails(try Dropbox.TeamLogEventDetailsReplayProjectTeamDeleteDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_file_added_details") {
                    return .sendAndTrackFileAddedDetails(try Dropbox.TeamLogEventDetailsSendAndTrackFileAddedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_file_renamed_details") {
                    return .sendAndTrackFileRenamedDetails(try Dropbox.TeamLogEventDetailsSendAndTrackFileRenamedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_file_updated_details") {
                    return .sendAndTrackFileUpdatedDetails(try Dropbox.TeamLogEventDetailsSendAndTrackFileUpdatedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("send_and_track_removed_file_and_associated_links_details") {
                    return .sendAndTrackRemovedFileAndAssociatedLinksDetails(try Dropbox.TeamLogEventDetailsSendAndTrackRemovedFileAndAssociatedLinksDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_add_link_expiry_details") {
                    return .sharedContentAddLinkExpiryDetails(try Dropbox.TeamLogEventDetailsSharedContentAddLinkExpiryDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_add_link_password_details") {
                    return .sharedContentAddLinkPasswordDetails(try Dropbox.TeamLogEventDetailsSharedContentAddLinkPasswordDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_link_expiry_details") {
                    return .sharedContentChangeLinkExpiryDetails(try Dropbox.TeamLogEventDetailsSharedContentChangeLinkExpiryDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_change_link_password_details") {
                    return .sharedContentChangeLinkPasswordDetails(try Dropbox.TeamLogEventDetailsSharedContentChangeLinkPasswordDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_claim_invitation_details") {
                    return .sharedContentClaimInvitationDetails(try Dropbox.TeamLogEventDetailsSharedContentClaimInvitationDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_relinquish_membership_details") {
                    return .sharedContentRelinquishMembershipDetails(try Dropbox.TeamLogEventDetailsSharedContentRelinquishMembershipDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_remove_link_expiry_details") {
                    return .sharedContentRemoveLinkExpiryDetails(try Dropbox.TeamLogEventDetailsSharedContentRemoveLinkExpiryDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_remove_link_password_details") {
                    return .sharedContentRemoveLinkPasswordDetails(try Dropbox.TeamLogEventDetailsSharedContentRemoveLinkPasswordDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_remove_member_details") {
                    return .sharedContentRemoveMemberDetails(try Dropbox.TeamLogEventDetailsSharedContentRemoveMemberDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_request_access_details") {
                    return .sharedContentRequestAccessDetails(try Dropbox.TeamLogEventDetailsSharedContentRequestAccessDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_content_unshare_details") {
                    return .sharedContentUnshareDetails(try Dropbox.TeamLogEventDetailsSharedContentUnshareDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_create_details") {
                    return .sharedFolderCreateDetails(try Dropbox.TeamLogEventDetailsSharedFolderCreateDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_decline_invitation_details") {
                    return .sharedFolderDeclineInvitationDetails(try Dropbox.TeamLogEventDetailsSharedFolderDeclineInvitationDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_mount_details") {
                    return .sharedFolderMountDetails(try Dropbox.TeamLogEventDetailsSharedFolderMountDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_nest_details") {
                    return .sharedFolderNestDetails(try Dropbox.TeamLogEventDetailsSharedFolderNestDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_folder_unmount_details") {
                    return .sharedFolderUnmountDetails(try Dropbox.TeamLogEventDetailsSharedFolderUnmountDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_change_expiry_details") {
                    return .sharedLinkChangeExpiryDetails(try Dropbox.TeamLogEventDetailsSharedLinkChangeExpiryDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_copy_details") { return .sharedLinkCopyDetails(try Dropbox.TeamLogEventDetailsSharedLinkCopyDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_link_create_details") {
                    return .sharedLinkCreateDetails(try Dropbox.TeamLogEventDetailsSharedLinkCreateDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_disable_details") {
                    return .sharedLinkDisableDetails(try Dropbox.TeamLogEventDetailsSharedLinkDisableDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_download_details") {
                    return .sharedLinkDownloadDetails(try Dropbox.TeamLogEventDetailsSharedLinkDownloadDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_remove_expiry_details") {
                    return .sharedLinkRemoveExpiryDetails(try Dropbox.TeamLogEventDetailsSharedLinkRemoveExpiryDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_remove_visitor_details") {
                    return .sharedLinkRemoveVisitorDetails(try Dropbox.TeamLogEventDetailsSharedLinkRemoveVisitorDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_share_details") {
                    return .sharedLinkShareDetails(try Dropbox.TeamLogEventDetailsSharedLinkShareDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_link_view_details") { return .sharedLinkViewDetails(try Dropbox.TeamLogEventDetailsSharedLinkViewDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_note_opened_details") {
                    return .sharedNoteOpenedDetails(try Dropbox.TeamLogEventDetailsSharedNoteOpenedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shmodel_disable_downloads_details") {
                    return .shmodelDisableDownloadsDetails(try Dropbox.TeamLogEventDetailsShmodelDisableDownloadsDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shmodel_enable_downloads_details") {
                    return .shmodelEnableDownloadsDetails(try Dropbox.TeamLogEventDetailsShmodelEnableDownloadsDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shmodel_group_share_details") {
                    return .shmodelGroupShareDetails(try Dropbox.TeamLogEventDetailsShmodelGroupShareDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sso_add_logout_url_details") {
                    return .ssoAddLogoutUrlDetails(try Dropbox.TeamLogEventDetailsSsoAddLogoutUrlDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sso_change_logout_url_details") {
                    return .ssoChangeLogoutUrlDetails(try Dropbox.TeamLogEventDetailsSsoChangeLogoutUrlDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("sso_remove_cert_details") { return .ssoRemoveCertDetails(try Dropbox.TeamLogEventDetailsSsoRemoveCertDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("freeze_team_folder_details") {
                    return .freezeTeamFolderDetails(try Dropbox.TeamLogEventDetailsFreezeTeamFolderDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_create_details") {
                    return .teamFolderCreateDetails(try Dropbox.TeamLogEventDetailsTeamFolderCreateDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_permanently_delete_details") {
                    return .teamFolderPermanentlyDeleteDetails(try Dropbox.TeamLogEventDetailsTeamFolderPermanentlyDeleteDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("thaw_team_folder_details") { return .thawTeamFolderDetails(try Dropbox.TeamLogEventDetailsThawTeamFolderDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("allow_download_disabled_details") {
                    return .allowDownloadDisabledDetails(try Dropbox.TeamLogEventDetailsAllowDownloadDisabledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("allow_download_enabled_details") {
                    return .allowDownloadEnabledDetails(try Dropbox.TeamLogEventDetailsAllowDownloadEnabledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_add_exception_details") {
                    return .deviceApprovalsAddExceptionDetails(try Dropbox.TeamLogEventDetailsDeviceApprovalsAddExceptionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_change_desktop_policy_details") {
                    return .deviceApprovalsChangeDesktopPolicyDetails(try Dropbox.TeamLogEventDetailsDeviceApprovalsChangeDesktopPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_change_mobile_policy_details") {
                    return .deviceApprovalsChangeMobilePolicyDetails(try Dropbox.TeamLogEventDetailsDeviceApprovalsChangeMobilePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_change_overage_action_details") {
                    return .deviceApprovalsChangeOverageActionDetails(try Dropbox.TeamLogEventDetailsDeviceApprovalsChangeOverageActionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_change_unlink_action_details") {
                    return .deviceApprovalsChangeUnlinkActionDetails(try Dropbox.TeamLogEventDetailsDeviceApprovalsChangeUnlinkActionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("device_approvals_remove_exception_details") {
                    return .deviceApprovalsRemoveExceptionDetails(try Dropbox.TeamLogEventDetailsDeviceApprovalsRemoveExceptionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("directory_restrictions_add_members_details") {
                    return .directoryRestrictionsAddMembersDetails(try Dropbox.TeamLogEventDetailsDirectoryRestrictionsAddMembersDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("directory_restrictions_remove_members_details") {
                    return .directoryRestrictionsRemoveMembersDetails(try Dropbox.TeamLogEventDetailsDirectoryRestrictionsRemoveMembersDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_add_exception_details") {
                    return .emmAddExceptionDetails(try Dropbox.TeamLogEventDetailsEmmAddExceptionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("emm_remove_exception_details") {
                    return .emmRemoveExceptionDetails(try Dropbox.TeamLogEventDetailsEmmRemoveExceptionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_requests_emails_enabled_details") {
                    return .fileRequestsEmailsEnabledDetails(try Dropbox.TeamLogEventDetailsFileRequestsEmailsEnabledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("file_requests_emails_restricted_to_team_only_details") {
                    return .fileRequestsEmailsRestrictedToTeamOnlyDetails(try Dropbox.TeamLogEventDetailsFileRequestsEmailsRestrictedToTeamOnlyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_add_exception_details") {
                    return .memberSpaceLimitsAddExceptionDetails(try Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddExceptionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_change_policy_details") {
                    return .memberSpaceLimitsChangePolicyDetails(try Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_space_limits_remove_exception_details") {
                    return .memberSpaceLimitsRemoveExceptionDetails(try Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveExceptionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_enabled_users_group_addition_details") {
                    return .paperEnabledUsersGroupAdditionDetails(try Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupAdditionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("paper_enabled_users_group_removal_details") {
                    return .paperEnabledUsersGroupRemovalDetails(try Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupRemovalDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("smart_sync_change_policy_details") {
                    return .smartSyncChangePolicyDetails(try Dropbox.TeamLogEventDetailsSmartSyncChangePolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_external_sharing_controls_recipient_lists_changed_details") {
                    return .teamExternalSharingControlsRecipientListsChangedDetails(try Dropbox.TeamLogEventDetailsTeamExternalSharingControlsRecipientListsChangedDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("tfa_add_exception_details") {
                    return .tfaAddExceptionDetails(try Dropbox.TeamLogEventDetailsTfaAddExceptionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("tfa_remove_exception_details") {
                    return .tfaRemoveExceptionDetails(try Dropbox.TeamLogEventDetailsTfaRemoveExceptionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("web_sessions_change_fixed_length_policy_details") {
                    return .webSessionsChangeFixedLengthPolicyDetails(try Dropbox.TeamLogEventDetailsWebSessionsChangeFixedLengthPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("web_sessions_change_idle_length_policy_details") {
                    return .webSessionsChangeIdleLengthPolicyDetails(try Dropbox.TeamLogEventDetailsWebSessionsChangeIdleLengthPolicyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("data_residency_migration_request_successful_details") {
                    return .dataResidencyMigrationRequestSuccessfulDetails(try Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestSuccessfulDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("data_residency_migration_request_unsuccessful_details") {
                    return .dataResidencyMigrationRequestUnsuccessfulDetails(try Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestUnsuccessfulDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_add_background_details") {
                    return .teamProfileAddBackgroundDetails(try Dropbox.TeamLogEventDetailsTeamProfileAddBackgroundDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_add_logo_details") {
                    return .teamProfileAddLogoDetails(try Dropbox.TeamLogEventDetailsTeamProfileAddLogoDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_change_background_details") {
                    return .teamProfileChangeBackgroundDetails(try Dropbox.TeamLogEventDetailsTeamProfileChangeBackgroundDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_change_logo_details") {
                    return .teamProfileChangeLogoDetails(try Dropbox.TeamLogEventDetailsTeamProfileChangeLogoDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_remove_background_details") {
                    return .teamProfileRemoveBackgroundDetails(try Dropbox.TeamLogEventDetailsTeamProfileRemoveBackgroundDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_profile_remove_logo_details") {
                    return .teamProfileRemoveLogoDetails(try Dropbox.TeamLogEventDetailsTeamProfileRemoveLogoDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("passkey_add_details") { return .passkeyAddDetails(try Dropbox.TeamLogEventDetailsPasskeyAddDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("passkey_remove_details") { return .passkeyRemoveDetails(try Dropbox.TeamLogEventDetailsPasskeyRemoveDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa_add_backup_phone_details") {
                    return .tfaAddBackupPhoneDetails(try Dropbox.TeamLogEventDetailsTfaAddBackupPhoneDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("tfa_add_security_key_details") {
                    return .tfaAddSecurityKeyDetails(try Dropbox.TeamLogEventDetailsTfaAddSecurityKeyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("tfa_change_backup_phone_details") {
                    return .tfaChangeBackupPhoneDetails(try Dropbox.TeamLogEventDetailsTfaChangeBackupPhoneDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("tfa_remove_backup_phone_details") {
                    return .tfaRemoveBackupPhoneDetails(try Dropbox.TeamLogEventDetailsTfaRemoveBackupPhoneDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("tfa_remove_security_key_details") {
                    return .tfaRemoveSecurityKeyDetails(try Dropbox.TeamLogEventDetailsTfaRemoveSecurityKeyDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("tfa_reset_details") { return .tfaResetDetails(try Dropbox.TeamLogEventDetailsTfaResetDetails.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("ended_enterprise_admin_session_details") {
                    return .endedEnterpriseAdminSessionDetails(try Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_merge_request_auto_canceled_details") {
                    return .teamMergeRequestAutoCanceledDetails(try Dropbox.TeamLogEventDetailsTeamMergeRequestAutoCanceledDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("missing_details") { return .missingDetails(try Dropbox.TeamLogEventDetailsMissingDetails.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                if case .other(let value) = value { return value }
                switch value {
                case .adminAlertingAlertStateChangedDetails(let value): return try Dropbox.TeamLogEventDetailsAdminAlertingAlertStateChangedDetails.coder.json(value)
                case .adminAlertingChangedAlertConfigDetails(let value): return try Dropbox.TeamLogEventDetailsAdminAlertingChangedAlertConfigDetails.coder.json(value)
                case .adminAlertingTriggeredAlertDetails(let value): return try Dropbox.TeamLogEventDetailsAdminAlertingTriggeredAlertDetails.coder.json(value)
                case .ransomwareRestoreProcessCompletedDetails(let value): return try Dropbox.TeamLogEventDetailsRansomwareRestoreProcessCompletedDetails.coder.json(value)
                case .ransomwareRestoreProcessStartedDetails(let value): return try Dropbox.TeamLogEventDetailsRansomwareRestoreProcessStartedDetails.coder.json(value)
                case .appBlockedByPermissionsDetails(let value): return try Dropbox.TeamLogEventDetailsAppBlockedByPermissionsDetails.coder.json(value)
                case .appLinkTeamDetails(let value): return try Dropbox.TeamLogEventDetailsAppLinkTeamDetails.coder.json(value)
                case .appLinkUserDetails(let value): return try Dropbox.TeamLogEventDetailsAppLinkUserDetails.coder.json(value)
                case .appUnlinkTeamDetails(let value): return try Dropbox.TeamLogEventDetailsAppUnlinkTeamDetails.coder.json(value)
                case .appUnlinkUserDetails(let value): return try Dropbox.TeamLogEventDetailsAppUnlinkUserDetails.coder.json(value)
                case .integrationConnectedDetails(let value): return try Dropbox.TeamLogEventDetailsIntegrationConnectedDetails.coder.json(value)
                case .integrationDisconnectedDetails(let value): return try Dropbox.TeamLogEventDetailsIntegrationDisconnectedDetails.coder.json(value)
                case .fileAddCommentDetails(let value): return try Dropbox.TeamLogEventDetailsFileAddCommentDetails.coder.json(value)
                case .fileChangeCommentSubscriptionDetails(let value): return try Dropbox.TeamLogEventDetailsFileChangeCommentSubscriptionDetails.coder.json(value)
                case .fileDeleteCommentDetails(let value): return try Dropbox.TeamLogEventDetailsFileDeleteCommentDetails.coder.json(value)
                case .fileEditCommentDetails(let value): return try Dropbox.TeamLogEventDetailsFileEditCommentDetails.coder.json(value)
                case .fileLikeCommentDetails(let value): return try Dropbox.TeamLogEventDetailsFileLikeCommentDetails.coder.json(value)
                case .fileResolveCommentDetails(let value): return try Dropbox.TeamLogEventDetailsFileResolveCommentDetails.coder.json(value)
                case .fileUnlikeCommentDetails(let value): return try Dropbox.TeamLogEventDetailsFileUnlikeCommentDetails.coder.json(value)
                case .fileUnresolveCommentDetails(let value): return try Dropbox.TeamLogEventDetailsFileUnresolveCommentDetails.coder.json(value)
                case .dashAddedCommentToStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashAddedCommentToStackDetails.coder.json(value)
                case .dashAddedConnectorDetails(let value): return try Dropbox.TeamLogEventDetailsDashAddedConnectorDetails.coder.json(value)
                case .dashAddedLinkToStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashAddedLinkToStackDetails.coder.json(value)
                case .dashAddedTeamEmailDomainAllowlistDetails(let value): return try Dropbox.TeamLogEventDetailsDashAddedTeamEmailDomainAllowlistDetails.coder.json(value)
                case .dashAdminAddedOrgWideConnectorDetails(let value): return try Dropbox.TeamLogEventDetailsDashAdminAddedOrgWideConnectorDetails.coder.json(value)
                case .dashAdminDisabledConnectorDetails(let value): return try Dropbox.TeamLogEventDetailsDashAdminDisabledConnectorDetails.coder.json(value)
                case .dashAdminEnabledConnectorDetails(let value): return try Dropbox.TeamLogEventDetailsDashAdminEnabledConnectorDetails.coder.json(value)
                case .dashAdminRemovedOrgWideConnectorDetails(let value): return try Dropbox.TeamLogEventDetailsDashAdminRemovedOrgWideConnectorDetails.coder.json(value)
                case .dashArchivedStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashArchivedStackDetails.coder.json(value)
                case .dashChangedAudienceOfSharedLinkToStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashChangedAudienceOfSharedLinkToStackDetails.coder.json(value)
                case .dashClonedStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashClonedStackDetails.coder.json(value)
                case .dashConnectorToolsCallDetails(let value): return try Dropbox.TeamLogEventDetailsDashConnectorToolsCallDetails.coder.json(value)
                case .dashCreatedStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashCreatedStackDetails.coder.json(value)
                case .dashDeletedCommentFromStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashDeletedCommentFromStackDetails.coder.json(value)
                case .dashDeletedStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashDeletedStackDetails.coder.json(value)
                case .dashEditedCommentInStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashEditedCommentInStackDetails.coder.json(value)
                case .dashExternalUserOpenedStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashExternalUserOpenedStackDetails.coder.json(value)
                case .dashFirstLaunchedDesktopDetails(let value): return try Dropbox.TeamLogEventDetailsDashFirstLaunchedDesktopDetails.coder.json(value)
                case .dashFirstLaunchedExtensionDetails(let value): return try Dropbox.TeamLogEventDetailsDashFirstLaunchedExtensionDetails.coder.json(value)
                case .dashFirstLaunchedWebStartPageDetails(let value): return try Dropbox.TeamLogEventDetailsDashFirstLaunchedWebStartPageDetails.coder.json(value)
                case .dashOpenedSharedLinkToStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashOpenedSharedLinkToStackDetails.coder.json(value)
                case .dashOpenedStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashOpenedStackDetails.coder.json(value)
                case .dashPreviewOptOutStatusChangedDetails(let value): return try Dropbox.TeamLogEventDetailsDashPreviewOptOutStatusChangedDetails.coder.json(value)
                case .dashRemovedConnectorDetails(let value): return try Dropbox.TeamLogEventDetailsDashRemovedConnectorDetails.coder.json(value)
                case .dashRemovedLinkFromStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashRemovedLinkFromStackDetails.coder.json(value)
                case .dashRemovedSharedLinkToStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashRemovedSharedLinkToStackDetails.coder.json(value)
                case .dashRemovedTeamEmailDomainAllowlistDetails(let value): return try Dropbox.TeamLogEventDetailsDashRemovedTeamEmailDomainAllowlistDetails.coder.json(value)
                case .dashRenamedStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashRenamedStackDetails.coder.json(value)
                case .dashSharedLinkToStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashSharedLinkToStackDetails.coder.json(value)
                case .dashUnarchivedStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashUnarchivedStackDetails.coder.json(value)
                case .dashViewedCompanyStackDetails(let value): return try Dropbox.TeamLogEventDetailsDashViewedCompanyStackDetails.coder.json(value)
                case .dashViewedExternalAiActivityReportDetails(let value): return try Dropbox.TeamLogEventDetailsDashViewedExternalAiActivityReportDetails.coder.json(value)
                case .governancePolicyAddFoldersDetails(let value): return try Dropbox.TeamLogEventDetailsGovernancePolicyAddFoldersDetails.coder.json(value)
                case .governancePolicyAddFolderFailedDetails(let value): return try Dropbox.TeamLogEventDetailsGovernancePolicyAddFolderFailedDetails.coder.json(value)
                case .governancePolicyContentDisposedDetails(let value): return try Dropbox.TeamLogEventDetailsGovernancePolicyContentDisposedDetails.coder.json(value)
                case .governancePolicyCreateDetails(let value): return try Dropbox.TeamLogEventDetailsGovernancePolicyCreateDetails.coder.json(value)
                case .governancePolicyDeleteDetails(let value): return try Dropbox.TeamLogEventDetailsGovernancePolicyDeleteDetails.coder.json(value)
                case .governancePolicyEditDetailsDetails(let value): return try Dropbox.TeamLogEventDetailsGovernancePolicyEditDetailsDetails.coder.json(value)
                case .governancePolicyEditDurationDetails(let value): return try Dropbox.TeamLogEventDetailsGovernancePolicyEditDurationDetails.coder.json(value)
                case .governancePolicyExportCreatedDetails(let value): return try Dropbox.TeamLogEventDetailsGovernancePolicyExportCreatedDetails.coder.json(value)
                case .governancePolicyExportRemovedDetails(let value): return try Dropbox.TeamLogEventDetailsGovernancePolicyExportRemovedDetails.coder.json(value)
                case .governancePolicyRemoveFoldersDetails(let value): return try Dropbox.TeamLogEventDetailsGovernancePolicyRemoveFoldersDetails.coder.json(value)
                case .governancePolicyReportCreatedDetails(let value): return try Dropbox.TeamLogEventDetailsGovernancePolicyReportCreatedDetails.coder.json(value)
                case .governancePolicyZipPartDownloadedDetails(let value): return try Dropbox.TeamLogEventDetailsGovernancePolicyZipPartDownloadedDetails.coder.json(value)
                case .legalHoldsActivateAHoldDetails(let value): return try Dropbox.TeamLogEventDetailsLegalHoldsActivateAHoldDetails.coder.json(value)
                case .legalHoldsAddMembersDetails(let value): return try Dropbox.TeamLogEventDetailsLegalHoldsAddMembersDetails.coder.json(value)
                case .legalHoldsChangeHoldDetailsDetails(let value): return try Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldDetailsDetails.coder.json(value)
                case .legalHoldsChangeHoldNameDetails(let value): return try Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldNameDetails.coder.json(value)
                case .legalHoldsExportAHoldDetails(let value): return try Dropbox.TeamLogEventDetailsLegalHoldsExportAHoldDetails.coder.json(value)
                case .legalHoldsExportCancelledDetails(let value): return try Dropbox.TeamLogEventDetailsLegalHoldsExportCancelledDetails.coder.json(value)
                case .legalHoldsExportDownloadedDetails(let value): return try Dropbox.TeamLogEventDetailsLegalHoldsExportDownloadedDetails.coder.json(value)
                case .legalHoldsExportRemovedDetails(let value): return try Dropbox.TeamLogEventDetailsLegalHoldsExportRemovedDetails.coder.json(value)
                case .legalHoldsReleaseAHoldDetails(let value): return try Dropbox.TeamLogEventDetailsLegalHoldsReleaseAHoldDetails.coder.json(value)
                case .legalHoldsRemoveMembersDetails(let value): return try Dropbox.TeamLogEventDetailsLegalHoldsRemoveMembersDetails.coder.json(value)
                case .legalHoldsReportAHoldDetails(let value): return try Dropbox.TeamLogEventDetailsLegalHoldsReportAHoldDetails.coder.json(value)
                case .deviceChangeIpDesktopDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceChangeIpDesktopDetails.coder.json(value)
                case .deviceChangeIpMobileDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceChangeIpMobileDetails.coder.json(value)
                case .deviceChangeIpWebDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceChangeIpWebDetails.coder.json(value)
                case .deviceDeleteOnUnlinkFailDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkFailDetails.coder.json(value)
                case .deviceDeleteOnUnlinkSuccessDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkSuccessDetails.coder.json(value)
                case .deviceLinkFailDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceLinkFailDetails.coder.json(value)
                case .deviceLinkSuccessDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceLinkSuccessDetails.coder.json(value)
                case .deviceManagementDisabledDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceManagementDisabledDetails.coder.json(value)
                case .deviceManagementEnabledDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceManagementEnabledDetails.coder.json(value)
                case .deviceSyncBackupStatusChangedDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceSyncBackupStatusChangedDetails.coder.json(value)
                case .deviceUnlinkDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceUnlinkDetails.coder.json(value)
                case .dropboxPasswordsExportedDetails(let value): return try Dropbox.TeamLogEventDetailsDropboxPasswordsExportedDetails.coder.json(value)
                case .dropboxPasswordsNewDeviceEnrolledDetails(let value): return try Dropbox.TeamLogEventDetailsDropboxPasswordsNewDeviceEnrolledDetails.coder.json(value)
                case .emmRefreshAuthTokenDetails(let value): return try Dropbox.TeamLogEventDetailsEmmRefreshAuthTokenDetails.coder.json(value)
                case .externalDriveBackupEligibilityStatusCheckedDetails(let value): return try Dropbox.TeamLogEventDetailsExternalDriveBackupEligibilityStatusCheckedDetails.coder.json(value)
                case .externalDriveBackupStatusChangedDetails(let value): return try Dropbox.TeamLogEventDetailsExternalDriveBackupStatusChangedDetails.coder.json(value)
                case .accountCaptureChangeAvailabilityDetails(let value): return try Dropbox.TeamLogEventDetailsAccountCaptureChangeAvailabilityDetails.coder.json(value)
                case .accountCaptureMigrateAccountDetails(let value): return try Dropbox.TeamLogEventDetailsAccountCaptureMigrateAccountDetails.coder.json(value)
                case .accountCaptureNotificationEmailsSentDetails(let value): return try Dropbox.TeamLogEventDetailsAccountCaptureNotificationEmailsSentDetails.coder.json(value)
                case .accountCaptureRelinquishAccountDetails(let value): return try Dropbox.TeamLogEventDetailsAccountCaptureRelinquishAccountDetails.coder.json(value)
                case .disabledDomainInvitesDetails(let value): return try Dropbox.TeamLogEventDetailsDisabledDomainInvitesDetails.coder.json(value)
                case .domainInvitesApproveRequestToJoinTeamDetails(let value): return try Dropbox.TeamLogEventDetailsDomainInvitesApproveRequestToJoinTeamDetails.coder.json(value)
                case .domainInvitesDeclineRequestToJoinTeamDetails(let value): return try Dropbox.TeamLogEventDetailsDomainInvitesDeclineRequestToJoinTeamDetails.coder.json(value)
                case .domainInvitesEmailExistingUsersDetails(let value): return try Dropbox.TeamLogEventDetailsDomainInvitesEmailExistingUsersDetails.coder.json(value)
                case .domainInvitesRequestToJoinTeamDetails(let value): return try Dropbox.TeamLogEventDetailsDomainInvitesRequestToJoinTeamDetails.coder.json(value)
                default: break
                }
                switch value {
                case .domainInvitesSetInviteNewUserPrefToNoDetails(let value): return try Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToNoDetails.coder.json(value)
                case .domainInvitesSetInviteNewUserPrefToYesDetails(let value): return try Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToYesDetails.coder.json(value)
                case .domainVerificationAddDomainFailDetails(let value): return try Dropbox.TeamLogEventDetailsDomainVerificationAddDomainFailDetails.coder.json(value)
                case .domainVerificationAddDomainSuccessDetails(let value): return try Dropbox.TeamLogEventDetailsDomainVerificationAddDomainSuccessDetails.coder.json(value)
                case .domainVerificationRemoveDomainDetails(let value): return try Dropbox.TeamLogEventDetailsDomainVerificationRemoveDomainDetails.coder.json(value)
                case .enabledDomainInvitesDetails(let value): return try Dropbox.TeamLogEventDetailsEnabledDomainInvitesDetails.coder.json(value)
                case .encryptedFolderCancelTeamKeyRotationDetails(let value): return try Dropbox.TeamLogEventDetailsEncryptedFolderCancelTeamKeyRotationDetails.coder.json(value)
                case .encryptedFolderEnrollBackupKeyDetails(let value): return try Dropbox.TeamLogEventDetailsEncryptedFolderEnrollBackupKeyDetails.coder.json(value)
                case .encryptedFolderEnrollClientDetails(let value): return try Dropbox.TeamLogEventDetailsEncryptedFolderEnrollClientDetails.coder.json(value)
                case .encryptedFolderEnrollTeamDetails(let value): return try Dropbox.TeamLogEventDetailsEncryptedFolderEnrollTeamDetails.coder.json(value)
                case .encryptedFolderFinishTeamUnenrollmentDetails(let value): return try Dropbox.TeamLogEventDetailsEncryptedFolderFinishTeamUnenrollmentDetails.coder.json(value)
                case .encryptedFolderInitTeamKeyRotationDetails(let value): return try Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamKeyRotationDetails.coder.json(value)
                case .encryptedFolderInitTeamUnenrollmentDetails(let value): return try Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamUnenrollmentDetails.coder.json(value)
                case .encryptedFolderRemoveBackupKeyDetails(let value): return try Dropbox.TeamLogEventDetailsEncryptedFolderRemoveBackupKeyDetails.coder.json(value)
                case .encryptedFolderRotateTeamKeyDetails(let value): return try Dropbox.TeamLogEventDetailsEncryptedFolderRotateTeamKeyDetails.coder.json(value)
                case .encryptedFolderUnenrollClientDetails(let value): return try Dropbox.TeamLogEventDetailsEncryptedFolderUnenrollClientDetails.coder.json(value)
                case .teamEncryptionKeyActivateKeyDetails(let value): return try Dropbox.TeamLogEventDetailsTeamEncryptionKeyActivateKeyDetails.coder.json(value)
                case .teamEncryptionKeyCancelKeyDeletionDetails(let value): return try Dropbox.TeamLogEventDetailsTeamEncryptionKeyCancelKeyDeletionDetails.coder.json(value)
                case .teamEncryptionKeyCreateKeyDetails(let value): return try Dropbox.TeamLogEventDetailsTeamEncryptionKeyCreateKeyDetails.coder.json(value)
                case .teamEncryptionKeyDeactivateKeyDetails(let value): return try Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeactivateKeyDetails.coder.json(value)
                case .teamEncryptionKeyDeleteKeyDetails(let value): return try Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeleteKeyDetails.coder.json(value)
                case .teamEncryptionKeyDisableKeyDetails(let value): return try Dropbox.TeamLogEventDetailsTeamEncryptionKeyDisableKeyDetails.coder.json(value)
                case .teamEncryptionKeyEnableKeyDetails(let value): return try Dropbox.TeamLogEventDetailsTeamEncryptionKeyEnableKeyDetails.coder.json(value)
                case .teamEncryptionKeyRotateKeyDetails(let value): return try Dropbox.TeamLogEventDetailsTeamEncryptionKeyRotateKeyDetails.coder.json(value)
                case .teamEncryptionKeyScheduleKeyDeletionDetails(let value): return try Dropbox.TeamLogEventDetailsTeamEncryptionKeyScheduleKeyDeletionDetails.coder.json(value)
                case .applyNamingConventionDetails(let value): return try Dropbox.TeamLogEventDetailsApplyNamingConventionDetails.coder.json(value)
                case .createFolderDetails(let value): return try Dropbox.TeamLogEventDetailsCreateFolderDetails.coder.json(value)
                case .fileAddDetails(let value): return try Dropbox.TeamLogEventDetailsFileAddDetails.coder.json(value)
                case .fileAddFromAutomationDetails(let value): return try Dropbox.TeamLogEventDetailsFileAddFromAutomationDetails.coder.json(value)
                case .fileCopyDetails(let value): return try Dropbox.TeamLogEventDetailsFileCopyDetails.coder.json(value)
                case .fileDeleteDetails(let value): return try Dropbox.TeamLogEventDetailsFileDeleteDetails.coder.json(value)
                case .fileDownloadDetails(let value): return try Dropbox.TeamLogEventDetailsFileDownloadDetails.coder.json(value)
                case .fileEditDetails(let value): return try Dropbox.TeamLogEventDetailsFileEditDetails.coder.json(value)
                case .fileGetCopyReferenceDetails(let value): return try Dropbox.TeamLogEventDetailsFileGetCopyReferenceDetails.coder.json(value)
                case .fileLockingLockStatusChangedDetails(let value): return try Dropbox.TeamLogEventDetailsFileLockingLockStatusChangedDetails.coder.json(value)
                case .fileMoveDetails(let value): return try Dropbox.TeamLogEventDetailsFileMoveDetails.coder.json(value)
                case .filePermanentlyDeleteDetails(let value): return try Dropbox.TeamLogEventDetailsFilePermanentlyDeleteDetails.coder.json(value)
                case .filePreviewDetails(let value): return try Dropbox.TeamLogEventDetailsFilePreviewDetails.coder.json(value)
                case .fileRenameDetails(let value): return try Dropbox.TeamLogEventDetailsFileRenameDetails.coder.json(value)
                case .fileRestoreDetails(let value): return try Dropbox.TeamLogEventDetailsFileRestoreDetails.coder.json(value)
                case .fileRevertDetails(let value): return try Dropbox.TeamLogEventDetailsFileRevertDetails.coder.json(value)
                case .fileRollbackChangesDetails(let value): return try Dropbox.TeamLogEventDetailsFileRollbackChangesDetails.coder.json(value)
                case .fileSaveCopyReferenceDetails(let value): return try Dropbox.TeamLogEventDetailsFileSaveCopyReferenceDetails.coder.json(value)
                case .folderOverviewDescriptionChangedDetails(let value): return try Dropbox.TeamLogEventDetailsFolderOverviewDescriptionChangedDetails.coder.json(value)
                case .folderOverviewItemPinnedDetails(let value): return try Dropbox.TeamLogEventDetailsFolderOverviewItemPinnedDetails.coder.json(value)
                case .folderOverviewItemUnpinnedDetails(let value): return try Dropbox.TeamLogEventDetailsFolderOverviewItemUnpinnedDetails.coder.json(value)
                case .mediaHubFileDownloadedDetails(let value): return try Dropbox.TeamLogEventDetailsMediaHubFileDownloadedDetails.coder.json(value)
                case .objectLabelAddedDetails(let value): return try Dropbox.TeamLogEventDetailsObjectLabelAddedDetails.coder.json(value)
                case .objectLabelRemovedDetails(let value): return try Dropbox.TeamLogEventDetailsObjectLabelRemovedDetails.coder.json(value)
                case .objectLabelUpdatedValueDetails(let value): return try Dropbox.TeamLogEventDetailsObjectLabelUpdatedValueDetails.coder.json(value)
                case .organizeFolderWithTidyDetails(let value): return try Dropbox.TeamLogEventDetailsOrganizeFolderWithTidyDetails.coder.json(value)
                case .replayFileDeleteDetails(let value): return try Dropbox.TeamLogEventDetailsReplayFileDeleteDetails.coder.json(value)
                case .replayFileDownloadedDetails(let value): return try Dropbox.TeamLogEventDetailsReplayFileDownloadedDetails.coder.json(value)
                case .replayTeamProjectCreatedDetails(let value): return try Dropbox.TeamLogEventDetailsReplayTeamProjectCreatedDetails.coder.json(value)
                case .rewindFolderDetails(let value): return try Dropbox.TeamLogEventDetailsRewindFolderDetails.coder.json(value)
                case .undoNamingConventionDetails(let value): return try Dropbox.TeamLogEventDetailsUndoNamingConventionDetails.coder.json(value)
                case .undoOrganizeFolderWithTidyDetails(let value): return try Dropbox.TeamLogEventDetailsUndoOrganizeFolderWithTidyDetails.coder.json(value)
                case .userTagsAddedDetails(let value): return try Dropbox.TeamLogEventDetailsUserTagsAddedDetails.coder.json(value)
                case .userTagsRemovedDetails(let value): return try Dropbox.TeamLogEventDetailsUserTagsRemovedDetails.coder.json(value)
                case .emailIngestReceiveFileDetails(let value): return try Dropbox.TeamLogEventDetailsEmailIngestReceiveFileDetails.coder.json(value)
                case .fileRequestAutoCloseDetails(let value): return try Dropbox.TeamLogEventDetailsFileRequestAutoCloseDetails.coder.json(value)
                case .fileRequestChangeDetails(let value): return try Dropbox.TeamLogEventDetailsFileRequestChangeDetails.coder.json(value)
                case .fileRequestCloseDetails(let value): return try Dropbox.TeamLogEventDetailsFileRequestCloseDetails.coder.json(value)
                case .fileRequestCreateDetails(let value): return try Dropbox.TeamLogEventDetailsFileRequestCreateDetails.coder.json(value)
                case .fileRequestDeleteDetails(let value): return try Dropbox.TeamLogEventDetailsFileRequestDeleteDetails.coder.json(value)
                case .fileRequestReceiveFileDetails(let value): return try Dropbox.TeamLogEventDetailsFileRequestReceiveFileDetails.coder.json(value)
                case .groupAddExternalIdDetails(let value): return try Dropbox.TeamLogEventDetailsGroupAddExternalIdDetails.coder.json(value)
                case .groupAddMemberDetails(let value): return try Dropbox.TeamLogEventDetailsGroupAddMemberDetails.coder.json(value)
                case .groupChangeExternalIdDetails(let value): return try Dropbox.TeamLogEventDetailsGroupChangeExternalIdDetails.coder.json(value)
                case .groupChangeManagementTypeDetails(let value): return try Dropbox.TeamLogEventDetailsGroupChangeManagementTypeDetails.coder.json(value)
                case .groupChangeMemberRoleDetails(let value): return try Dropbox.TeamLogEventDetailsGroupChangeMemberRoleDetails.coder.json(value)
                case .groupCreateDetails(let value): return try Dropbox.TeamLogEventDetailsGroupCreateDetails.coder.json(value)
                case .groupDeleteDetails(let value): return try Dropbox.TeamLogEventDetailsGroupDeleteDetails.coder.json(value)
                case .groupDescriptionUpdatedDetails(let value): return try Dropbox.TeamLogEventDetailsGroupDescriptionUpdatedDetails.coder.json(value)
                case .groupExternalSharingSettingOverrideChangedDetails(let value): return try Dropbox.TeamLogEventDetailsGroupExternalSharingSettingOverrideChangedDetails.coder.json(value)
                case .groupJoinPolicyUpdatedDetails(let value): return try Dropbox.TeamLogEventDetailsGroupJoinPolicyUpdatedDetails.coder.json(value)
                case .groupMovedDetails(let value): return try Dropbox.TeamLogEventDetailsGroupMovedDetails.coder.json(value)
                case .groupRemoveExternalIdDetails(let value): return try Dropbox.TeamLogEventDetailsGroupRemoveExternalIdDetails.coder.json(value)
                case .groupRemoveMemberDetails(let value): return try Dropbox.TeamLogEventDetailsGroupRemoveMemberDetails.coder.json(value)
                case .groupRenameDetails(let value): return try Dropbox.TeamLogEventDetailsGroupRenameDetails.coder.json(value)
                case .accountLockOrUnlockedDetails(let value): return try Dropbox.TeamLogEventDetailsAccountLockOrUnlockedDetails.coder.json(value)
                case .emmErrorDetails(let value): return try Dropbox.TeamLogEventDetailsEmmErrorDetails.coder.json(value)
                case .guestAdminSignedInViaTrustedTeamsDetails(let value): return try Dropbox.TeamLogEventDetailsGuestAdminSignedInViaTrustedTeamsDetails.coder.json(value)
                case .guestAdminSignedOutViaTrustedTeamsDetails(let value): return try Dropbox.TeamLogEventDetailsGuestAdminSignedOutViaTrustedTeamsDetails.coder.json(value)
                case .loginFailDetails(let value): return try Dropbox.TeamLogEventDetailsLoginFailDetails.coder.json(value)
                case .loginSuccessDetails(let value): return try Dropbox.TeamLogEventDetailsLoginSuccessDetails.coder.json(value)
                case .logoutDetails(let value): return try Dropbox.TeamLogEventDetailsLogoutDetails.coder.json(value)
                case .resellerSupportSessionEndDetails(let value): return try Dropbox.TeamLogEventDetailsResellerSupportSessionEndDetails.coder.json(value)
                case .resellerSupportSessionStartDetails(let value): return try Dropbox.TeamLogEventDetailsResellerSupportSessionStartDetails.coder.json(value)
                case .signInAsSessionEndDetails(let value): return try Dropbox.TeamLogEventDetailsSignInAsSessionEndDetails.coder.json(value)
                case .signInAsSessionStartDetails(let value): return try Dropbox.TeamLogEventDetailsSignInAsSessionStartDetails.coder.json(value)
                case .ssoErrorDetails(let value): return try Dropbox.TeamLogEventDetailsSsoErrorDetails.coder.json(value)
                case .addonAssignedDetails(let value): return try Dropbox.TeamLogEventDetailsAddonAssignedDetails.coder.json(value)
                case .addonRemovedDetails(let value): return try Dropbox.TeamLogEventDetailsAddonRemovedDetails.coder.json(value)
                case .backupAdminInvitationSentDetails(let value): return try Dropbox.TeamLogEventDetailsBackupAdminInvitationSentDetails.coder.json(value)
                case .backupInvitationOpenedDetails(let value): return try Dropbox.TeamLogEventDetailsBackupInvitationOpenedDetails.coder.json(value)
                case .createTeamInviteLinkDetails(let value): return try Dropbox.TeamLogEventDetailsCreateTeamInviteLinkDetails.coder.json(value)
                case .deleteTeamInviteLinkDetails(let value): return try Dropbox.TeamLogEventDetailsDeleteTeamInviteLinkDetails.coder.json(value)
                case .memberAddExternalIdDetails(let value): return try Dropbox.TeamLogEventDetailsMemberAddExternalIdDetails.coder.json(value)
                case .memberAddNameDetails(let value): return try Dropbox.TeamLogEventDetailsMemberAddNameDetails.coder.json(value)
                default: break
                }
                switch value {
                case .memberChangeAdminRoleDetails(let value): return try Dropbox.TeamLogEventDetailsMemberChangeAdminRoleDetails.coder.json(value)
                case .memberChangeEmailDetails(let value): return try Dropbox.TeamLogEventDetailsMemberChangeEmailDetails.coder.json(value)
                case .memberChangeExternalIdDetails(let value): return try Dropbox.TeamLogEventDetailsMemberChangeExternalIdDetails.coder.json(value)
                case .memberChangeMembershipTypeDetails(let value): return try Dropbox.TeamLogEventDetailsMemberChangeMembershipTypeDetails.coder.json(value)
                case .memberChangeNameDetails(let value): return try Dropbox.TeamLogEventDetailsMemberChangeNameDetails.coder.json(value)
                case .memberChangeResellerRoleDetails(let value): return try Dropbox.TeamLogEventDetailsMemberChangeResellerRoleDetails.coder.json(value)
                case .memberChangeStatusDetails(let value): return try Dropbox.TeamLogEventDetailsMemberChangeStatusDetails.coder.json(value)
                case .memberDeleteManualContactsDetails(let value): return try Dropbox.TeamLogEventDetailsMemberDeleteManualContactsDetails.coder.json(value)
                case .memberDeleteProfilePhotoDetails(let value): return try Dropbox.TeamLogEventDetailsMemberDeleteProfilePhotoDetails.coder.json(value)
                case .memberFolderContentsAccessedDetails(let value): return try Dropbox.TeamLogEventDetailsMemberFolderContentsAccessedDetails.coder.json(value)
                case .memberPermanentlyDeleteAccountContentsDetails(let value): return try Dropbox.TeamLogEventDetailsMemberPermanentlyDeleteAccountContentsDetails.coder.json(value)
                case .memberRemoveExternalIdDetails(let value): return try Dropbox.TeamLogEventDetailsMemberRemoveExternalIdDetails.coder.json(value)
                case .memberSetProfilePhotoDetails(let value): return try Dropbox.TeamLogEventDetailsMemberSetProfilePhotoDetails.coder.json(value)
                case .memberSpaceLimitsAddCustomQuotaDetails(let value): return try Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddCustomQuotaDetails.coder.json(value)
                case .memberSpaceLimitsChangeCustomQuotaDetails(let value): return try Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCustomQuotaDetails.coder.json(value)
                case .memberSpaceLimitsChangeStatusDetails(let value): return try Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeStatusDetails.coder.json(value)
                case .memberSpaceLimitsRemoveCustomQuotaDetails(let value): return try Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveCustomQuotaDetails.coder.json(value)
                case .memberSuggestDetails(let value): return try Dropbox.TeamLogEventDetailsMemberSuggestDetails.coder.json(value)
                case .memberTransferAccountContentsDetails(let value): return try Dropbox.TeamLogEventDetailsMemberTransferAccountContentsDetails.coder.json(value)
                case .pendingSecondaryEmailAddedDetails(let value): return try Dropbox.TeamLogEventDetailsPendingSecondaryEmailAddedDetails.coder.json(value)
                case .productAssignedToMemberDetails(let value): return try Dropbox.TeamLogEventDetailsProductAssignedToMemberDetails.coder.json(value)
                case .productRemovedFromMemberDetails(let value): return try Dropbox.TeamLogEventDetailsProductRemovedFromMemberDetails.coder.json(value)
                case .secondaryEmailDeletedDetails(let value): return try Dropbox.TeamLogEventDetailsSecondaryEmailDeletedDetails.coder.json(value)
                case .secondaryEmailVerifiedDetails(let value): return try Dropbox.TeamLogEventDetailsSecondaryEmailVerifiedDetails.coder.json(value)
                case .secondaryMailsPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsSecondaryMailsPolicyChangedDetails.coder.json(value)
                case .binderAddPageDetails(let value): return try Dropbox.TeamLogEventDetailsBinderAddPageDetails.coder.json(value)
                case .binderAddSectionDetails(let value): return try Dropbox.TeamLogEventDetailsBinderAddSectionDetails.coder.json(value)
                case .binderRemovePageDetails(let value): return try Dropbox.TeamLogEventDetailsBinderRemovePageDetails.coder.json(value)
                case .binderRemoveSectionDetails(let value): return try Dropbox.TeamLogEventDetailsBinderRemoveSectionDetails.coder.json(value)
                case .binderRenamePageDetails(let value): return try Dropbox.TeamLogEventDetailsBinderRenamePageDetails.coder.json(value)
                case .binderRenameSectionDetails(let value): return try Dropbox.TeamLogEventDetailsBinderRenameSectionDetails.coder.json(value)
                case .binderReorderPageDetails(let value): return try Dropbox.TeamLogEventDetailsBinderReorderPageDetails.coder.json(value)
                case .binderReorderSectionDetails(let value): return try Dropbox.TeamLogEventDetailsBinderReorderSectionDetails.coder.json(value)
                case .paperContentAddMemberDetails(let value): return try Dropbox.TeamLogEventDetailsPaperContentAddMemberDetails.coder.json(value)
                case .paperContentAddToFolderDetails(let value): return try Dropbox.TeamLogEventDetailsPaperContentAddToFolderDetails.coder.json(value)
                case .paperContentArchiveDetails(let value): return try Dropbox.TeamLogEventDetailsPaperContentArchiveDetails.coder.json(value)
                case .paperContentCreateDetails(let value): return try Dropbox.TeamLogEventDetailsPaperContentCreateDetails.coder.json(value)
                case .paperContentPermanentlyDeleteDetails(let value): return try Dropbox.TeamLogEventDetailsPaperContentPermanentlyDeleteDetails.coder.json(value)
                case .paperContentRemoveFromFolderDetails(let value): return try Dropbox.TeamLogEventDetailsPaperContentRemoveFromFolderDetails.coder.json(value)
                case .paperContentRemoveMemberDetails(let value): return try Dropbox.TeamLogEventDetailsPaperContentRemoveMemberDetails.coder.json(value)
                case .paperContentRenameDetails(let value): return try Dropbox.TeamLogEventDetailsPaperContentRenameDetails.coder.json(value)
                case .paperContentRestoreDetails(let value): return try Dropbox.TeamLogEventDetailsPaperContentRestoreDetails.coder.json(value)
                case .paperDocAddCommentDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocAddCommentDetails.coder.json(value)
                case .paperDocChangeMemberRoleDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocChangeMemberRoleDetails.coder.json(value)
                case .paperDocChangeSharingPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocChangeSharingPolicyDetails.coder.json(value)
                case .paperDocChangeSubscriptionDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocChangeSubscriptionDetails.coder.json(value)
                case .paperDocDeletedDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocDeletedDetails.coder.json(value)
                case .paperDocDeleteCommentDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocDeleteCommentDetails.coder.json(value)
                case .paperDocDownloadDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocDownloadDetails.coder.json(value)
                case .paperDocEditDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocEditDetails.coder.json(value)
                case .paperDocEditCommentDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocEditCommentDetails.coder.json(value)
                case .paperDocFollowedDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocFollowedDetails.coder.json(value)
                case .paperDocMentionDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocMentionDetails.coder.json(value)
                case .paperDocOwnershipChangedDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocOwnershipChangedDetails.coder.json(value)
                case .paperDocRequestAccessDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocRequestAccessDetails.coder.json(value)
                case .paperDocResolveCommentDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocResolveCommentDetails.coder.json(value)
                case .paperDocRevertDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocRevertDetails.coder.json(value)
                case .paperDocSlackShareDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocSlackShareDetails.coder.json(value)
                case .paperDocTeamInviteDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocTeamInviteDetails.coder.json(value)
                case .paperDocTrashedDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocTrashedDetails.coder.json(value)
                case .paperDocUnresolveCommentDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocUnresolveCommentDetails.coder.json(value)
                case .paperDocUntrashedDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocUntrashedDetails.coder.json(value)
                case .paperDocViewDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDocViewDetails.coder.json(value)
                case .paperExternalViewAllowDetails(let value): return try Dropbox.TeamLogEventDetailsPaperExternalViewAllowDetails.coder.json(value)
                case .paperExternalViewDefaultTeamDetails(let value): return try Dropbox.TeamLogEventDetailsPaperExternalViewDefaultTeamDetails.coder.json(value)
                case .paperExternalViewForbidDetails(let value): return try Dropbox.TeamLogEventDetailsPaperExternalViewForbidDetails.coder.json(value)
                case .paperFolderChangeSubscriptionDetails(let value): return try Dropbox.TeamLogEventDetailsPaperFolderChangeSubscriptionDetails.coder.json(value)
                case .paperFolderDeletedDetails(let value): return try Dropbox.TeamLogEventDetailsPaperFolderDeletedDetails.coder.json(value)
                case .paperFolderFollowedDetails(let value): return try Dropbox.TeamLogEventDetailsPaperFolderFollowedDetails.coder.json(value)
                case .paperFolderTeamInviteDetails(let value): return try Dropbox.TeamLogEventDetailsPaperFolderTeamInviteDetails.coder.json(value)
                case .paperPublishedLinkChangePermissionDetails(let value): return try Dropbox.TeamLogEventDetailsPaperPublishedLinkChangePermissionDetails.coder.json(value)
                case .paperPublishedLinkCreateDetails(let value): return try Dropbox.TeamLogEventDetailsPaperPublishedLinkCreateDetails.coder.json(value)
                case .paperPublishedLinkDisabledDetails(let value): return try Dropbox.TeamLogEventDetailsPaperPublishedLinkDisabledDetails.coder.json(value)
                case .paperPublishedLinkViewDetails(let value): return try Dropbox.TeamLogEventDetailsPaperPublishedLinkViewDetails.coder.json(value)
                case .passwordChangeDetails(let value): return try Dropbox.TeamLogEventDetailsPasswordChangeDetails.coder.json(value)
                case .passwordResetDetails(let value): return try Dropbox.TeamLogEventDetailsPasswordResetDetails.coder.json(value)
                case .passwordResetAllDetails(let value): return try Dropbox.TeamLogEventDetailsPasswordResetAllDetails.coder.json(value)
                case .protectActionAddCollaboratorDetails(let value): return try Dropbox.TeamLogEventDetailsProtectActionAddCollaboratorDetails.coder.json(value)
                case .protectActionAddLinkDetails(let value): return try Dropbox.TeamLogEventDetailsProtectActionAddLinkDetails.coder.json(value)
                case .protectActionDeleteDetails(let value): return try Dropbox.TeamLogEventDetailsProtectActionDeleteDetails.coder.json(value)
                case .protectActionExportDetails(let value): return try Dropbox.TeamLogEventDetailsProtectActionExportDetails.coder.json(value)
                case .protectActionRemoveCollaboratorDetails(let value): return try Dropbox.TeamLogEventDetailsProtectActionRemoveCollaboratorDetails.coder.json(value)
                case .protectActionRemoveDomainsDetails(let value): return try Dropbox.TeamLogEventDetailsProtectActionRemoveDomainsDetails.coder.json(value)
                case .protectActionRemoveLinkDetails(let value): return try Dropbox.TeamLogEventDetailsProtectActionRemoveLinkDetails.coder.json(value)
                case .protectActionStopSharingDetails(let value): return try Dropbox.TeamLogEventDetailsProtectActionStopSharingDetails.coder.json(value)
                case .protectCustomDataTypeCreatedDetails(let value): return try Dropbox.TeamLogEventDetailsProtectCustomDataTypeCreatedDetails.coder.json(value)
                case .protectCustomDataTypeDeletedDetails(let value): return try Dropbox.TeamLogEventDetailsProtectCustomDataTypeDeletedDetails.coder.json(value)
                case .protectCustomDataTypeDisabledDetails(let value): return try Dropbox.TeamLogEventDetailsProtectCustomDataTypeDisabledDetails.coder.json(value)
                case .protectCustomDataTypeEnabledDetails(let value): return try Dropbox.TeamLogEventDetailsProtectCustomDataTypeEnabledDetails.coder.json(value)
                case .protectCustomDataTypeModifiedDetails(let value): return try Dropbox.TeamLogEventDetailsProtectCustomDataTypeModifiedDetails.coder.json(value)
                case .protectInternalDomainsChangedDetails(let value): return try Dropbox.TeamLogEventDetailsProtectInternalDomainsChangedDetails.coder.json(value)
                case .protectPolicyActivatedDetails(let value): return try Dropbox.TeamLogEventDetailsProtectPolicyActivatedDetails.coder.json(value)
                case .protectPolicyDeactivatedDetails(let value): return try Dropbox.TeamLogEventDetailsProtectPolicyDeactivatedDetails.coder.json(value)
                case .protectPolicyScheduledDetails(let value): return try Dropbox.TeamLogEventDetailsProtectPolicyScheduledDetails.coder.json(value)
                case .protectPolicyUpdatedDetails(let value): return try Dropbox.TeamLogEventDetailsProtectPolicyUpdatedDetails.coder.json(value)
                case .protectReportViewDetails(let value): return try Dropbox.TeamLogEventDetailsProtectReportViewDetails.coder.json(value)
                case .protectTrustedCollaboratorsListCreatedDetails(let value): return try Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListCreatedDetails.coder.json(value)
                case .protectTrustedCollaboratorsListDeletedDetails(let value): return try Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListDeletedDetails.coder.json(value)
                case .protectTrustedCollaboratorsListModifiedDetails(let value): return try Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListModifiedDetails.coder.json(value)
                case .classificationCreateReportDetails(let value): return try Dropbox.TeamLogEventDetailsClassificationCreateReportDetails.coder.json(value)
                default: break
                }
                switch value {
                case .classificationCreateReportFailDetails(let value): return try Dropbox.TeamLogEventDetailsClassificationCreateReportFailDetails.coder.json(value)
                case .emmCreateExceptionsReportDetails(let value): return try Dropbox.TeamLogEventDetailsEmmCreateExceptionsReportDetails.coder.json(value)
                case .emmCreateUsageReportDetails(let value): return try Dropbox.TeamLogEventDetailsEmmCreateUsageReportDetails.coder.json(value)
                case .exportMembersReportDetails(let value): return try Dropbox.TeamLogEventDetailsExportMembersReportDetails.coder.json(value)
                case .exportMembersReportFailDetails(let value): return try Dropbox.TeamLogEventDetailsExportMembersReportFailDetails.coder.json(value)
                case .externalSharingCreateReportDetails(let value): return try Dropbox.TeamLogEventDetailsExternalSharingCreateReportDetails.coder.json(value)
                case .externalSharingReportFailedDetails(let value): return try Dropbox.TeamLogEventDetailsExternalSharingReportFailedDetails.coder.json(value)
                case .memberAccessDetailsCreateReportDetails(let value): return try Dropbox.TeamLogEventDetailsMemberAccessDetailsCreateReportDetails.coder.json(value)
                case .memberAccessDetailsCreateReportFailedDetails(let value): return try Dropbox.TeamLogEventDetailsMemberAccessDetailsCreateReportFailedDetails.coder.json(value)
                case .noExpirationLinkGenCreateReportDetails(let value): return try Dropbox.TeamLogEventDetailsNoExpirationLinkGenCreateReportDetails.coder.json(value)
                case .noExpirationLinkGenReportFailedDetails(let value): return try Dropbox.TeamLogEventDetailsNoExpirationLinkGenReportFailedDetails.coder.json(value)
                case .noPasswordLinkGenCreateReportDetails(let value): return try Dropbox.TeamLogEventDetailsNoPasswordLinkGenCreateReportDetails.coder.json(value)
                case .noPasswordLinkGenReportFailedDetails(let value): return try Dropbox.TeamLogEventDetailsNoPasswordLinkGenReportFailedDetails.coder.json(value)
                case .noPasswordLinkViewCreateReportDetails(let value): return try Dropbox.TeamLogEventDetailsNoPasswordLinkViewCreateReportDetails.coder.json(value)
                case .noPasswordLinkViewReportFailedDetails(let value): return try Dropbox.TeamLogEventDetailsNoPasswordLinkViewReportFailedDetails.coder.json(value)
                case .outdatedLinkViewCreateReportDetails(let value): return try Dropbox.TeamLogEventDetailsOutdatedLinkViewCreateReportDetails.coder.json(value)
                case .outdatedLinkViewReportFailedDetails(let value): return try Dropbox.TeamLogEventDetailsOutdatedLinkViewReportFailedDetails.coder.json(value)
                case .paperAdminExportStartDetails(let value): return try Dropbox.TeamLogEventDetailsPaperAdminExportStartDetails.coder.json(value)
                case .ransomwareAlertCreateReportDetails(let value): return try Dropbox.TeamLogEventDetailsRansomwareAlertCreateReportDetails.coder.json(value)
                case .ransomwareAlertCreateReportFailedDetails(let value): return try Dropbox.TeamLogEventDetailsRansomwareAlertCreateReportFailedDetails.coder.json(value)
                case .sharedFoldersCreateReportDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFoldersCreateReportDetails.coder.json(value)
                case .sharedFoldersCreateReportFailedDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFoldersCreateReportFailedDetails.coder.json(value)
                case .smartSyncCreateAdminPrivilegeReportDetails(let value): return try Dropbox.TeamLogEventDetailsSmartSyncCreateAdminPrivilegeReportDetails.coder.json(value)
                case .teamActivityCreateReportDetails(let value): return try Dropbox.TeamLogEventDetailsTeamActivityCreateReportDetails.coder.json(value)
                case .teamActivityCreateReportFailDetails(let value): return try Dropbox.TeamLogEventDetailsTeamActivityCreateReportFailDetails.coder.json(value)
                case .teamFoldersCreateReportDetails(let value): return try Dropbox.TeamLogEventDetailsTeamFoldersCreateReportDetails.coder.json(value)
                case .teamFoldersCreateReportFailedDetails(let value): return try Dropbox.TeamLogEventDetailsTeamFoldersCreateReportFailedDetails.coder.json(value)
                case .teamStorageCreateReportDetails(let value): return try Dropbox.TeamLogEventDetailsTeamStorageCreateReportDetails.coder.json(value)
                case .teamStorageCreateReportFailedDetails(let value): return try Dropbox.TeamLogEventDetailsTeamStorageCreateReportFailedDetails.coder.json(value)
                case .collectionShareDetails(let value): return try Dropbox.TeamLogEventDetailsCollectionShareDetails.coder.json(value)
                case .fileTransfersFileAddDetails(let value): return try Dropbox.TeamLogEventDetailsFileTransfersFileAddDetails.coder.json(value)
                case .fileTransfersTransferDeleteDetails(let value): return try Dropbox.TeamLogEventDetailsFileTransfersTransferDeleteDetails.coder.json(value)
                case .fileTransfersTransferDownloadDetails(let value): return try Dropbox.TeamLogEventDetailsFileTransfersTransferDownloadDetails.coder.json(value)
                case .fileTransfersTransferSendDetails(let value): return try Dropbox.TeamLogEventDetailsFileTransfersTransferSendDetails.coder.json(value)
                case .fileTransfersTransferViewDetails(let value): return try Dropbox.TeamLogEventDetailsFileTransfersTransferViewDetails.coder.json(value)
                case .mediaHubProjectTeamAddDetails(let value): return try Dropbox.TeamLogEventDetailsMediaHubProjectTeamAddDetails.coder.json(value)
                case .mediaHubProjectTeamDeleteDetails(let value): return try Dropbox.TeamLogEventDetailsMediaHubProjectTeamDeleteDetails.coder.json(value)
                case .mediaHubProjectTeamRoleChangedDetails(let value): return try Dropbox.TeamLogEventDetailsMediaHubProjectTeamRoleChangedDetails.coder.json(value)
                case .mediaHubSharedLinkAudienceChangedDetails(let value): return try Dropbox.TeamLogEventDetailsMediaHubSharedLinkAudienceChangedDetails.coder.json(value)
                case .mediaHubSharedLinkCreatedDetails(let value): return try Dropbox.TeamLogEventDetailsMediaHubSharedLinkCreatedDetails.coder.json(value)
                case .mediaHubSharedLinkDownloadSettingChangedDetails(let value): return try Dropbox.TeamLogEventDetailsMediaHubSharedLinkDownloadSettingChangedDetails.coder.json(value)
                case .mediaHubSharedLinkRevokedDetails(let value): return try Dropbox.TeamLogEventDetailsMediaHubSharedLinkRevokedDetails.coder.json(value)
                case .noteAclInviteOnlyDetails(let value): return try Dropbox.TeamLogEventDetailsNoteAclInviteOnlyDetails.coder.json(value)
                case .noteAclLinkDetails(let value): return try Dropbox.TeamLogEventDetailsNoteAclLinkDetails.coder.json(value)
                case .noteAclTeamLinkDetails(let value): return try Dropbox.TeamLogEventDetailsNoteAclTeamLinkDetails.coder.json(value)
                case .noteSharedDetails(let value): return try Dropbox.TeamLogEventDetailsNoteSharedDetails.coder.json(value)
                case .noteShareReceiveDetails(let value): return try Dropbox.TeamLogEventDetailsNoteShareReceiveDetails.coder.json(value)
                case .openNoteSharedDetails(let value): return try Dropbox.TeamLogEventDetailsOpenNoteSharedDetails.coder.json(value)
                case .replayFileSharedLinkCreatedDetails(let value): return try Dropbox.TeamLogEventDetailsReplayFileSharedLinkCreatedDetails.coder.json(value)
                case .replayFileSharedLinkModifiedDetails(let value): return try Dropbox.TeamLogEventDetailsReplayFileSharedLinkModifiedDetails.coder.json(value)
                case .replayProjectTeamAddDetails(let value): return try Dropbox.TeamLogEventDetailsReplayProjectTeamAddDetails.coder.json(value)
                case .replayProjectTeamDeleteDetails(let value): return try Dropbox.TeamLogEventDetailsReplayProjectTeamDeleteDetails.coder.json(value)
                case .sendAndTrackFileAddedDetails(let value): return try Dropbox.TeamLogEventDetailsSendAndTrackFileAddedDetails.coder.json(value)
                case .sendAndTrackFileRenamedDetails(let value): return try Dropbox.TeamLogEventDetailsSendAndTrackFileRenamedDetails.coder.json(value)
                case .sendAndTrackFileUpdatedDetails(let value): return try Dropbox.TeamLogEventDetailsSendAndTrackFileUpdatedDetails.coder.json(value)
                case .sendAndTrackLinkCreatedDetails(let value): return try Dropbox.TeamLogEventDetailsSendAndTrackLinkCreatedDetails.coder.json(value)
                case .sendAndTrackLinkDeletedDetails(let value): return try Dropbox.TeamLogEventDetailsSendAndTrackLinkDeletedDetails.coder.json(value)
                case .sendAndTrackLinkUpdatedDetails(let value): return try Dropbox.TeamLogEventDetailsSendAndTrackLinkUpdatedDetails.coder.json(value)
                case .sendAndTrackLinkViewedDetails(let value): return try Dropbox.TeamLogEventDetailsSendAndTrackLinkViewedDetails.coder.json(value)
                case .sendAndTrackRemovedFileAndAssociatedLinksDetails(let value): return try Dropbox.TeamLogEventDetailsSendAndTrackRemovedFileAndAssociatedLinksDetails.coder.json(value)
                case .sfAddGroupDetails(let value): return try Dropbox.TeamLogEventDetailsSfAddGroupDetails.coder.json(value)
                case .sfAllowNonMembersToViewSharedLinksDetails(let value): return try Dropbox.TeamLogEventDetailsSfAllowNonMembersToViewSharedLinksDetails.coder.json(value)
                case .sfExternalInviteWarnDetails(let value): return try Dropbox.TeamLogEventDetailsSfExternalInviteWarnDetails.coder.json(value)
                case .sfFbInviteDetails(let value): return try Dropbox.TeamLogEventDetailsSfFbInviteDetails.coder.json(value)
                case .sfFbInviteChangeRoleDetails(let value): return try Dropbox.TeamLogEventDetailsSfFbInviteChangeRoleDetails.coder.json(value)
                case .sfFbUninviteDetails(let value): return try Dropbox.TeamLogEventDetailsSfFbUninviteDetails.coder.json(value)
                case .sfInviteGroupDetails(let value): return try Dropbox.TeamLogEventDetailsSfInviteGroupDetails.coder.json(value)
                case .sfTeamGrantAccessDetails(let value): return try Dropbox.TeamLogEventDetailsSfTeamGrantAccessDetails.coder.json(value)
                case .sfTeamInviteDetails(let value): return try Dropbox.TeamLogEventDetailsSfTeamInviteDetails.coder.json(value)
                case .sfTeamInviteChangeRoleDetails(let value): return try Dropbox.TeamLogEventDetailsSfTeamInviteChangeRoleDetails.coder.json(value)
                case .sfTeamJoinDetails(let value): return try Dropbox.TeamLogEventDetailsSfTeamJoinDetails.coder.json(value)
                case .sfTeamJoinFromOobLinkDetails(let value): return try Dropbox.TeamLogEventDetailsSfTeamJoinFromOobLinkDetails.coder.json(value)
                case .sfTeamUninviteDetails(let value): return try Dropbox.TeamLogEventDetailsSfTeamUninviteDetails.coder.json(value)
                case .sharedContentAddInviteesDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentAddInviteesDetails.coder.json(value)
                case .sharedContentAddLinkExpiryDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentAddLinkExpiryDetails.coder.json(value)
                case .sharedContentAddLinkPasswordDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentAddLinkPasswordDetails.coder.json(value)
                case .sharedContentAddMemberDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentAddMemberDetails.coder.json(value)
                case .sharedContentChangeDownloadsPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentChangeDownloadsPolicyDetails.coder.json(value)
                case .sharedContentChangeInviteeRoleDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentChangeInviteeRoleDetails.coder.json(value)
                case .sharedContentChangeLinkAudienceDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentChangeLinkAudienceDetails.coder.json(value)
                case .sharedContentChangeLinkExpiryDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentChangeLinkExpiryDetails.coder.json(value)
                case .sharedContentChangeLinkPasswordDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentChangeLinkPasswordDetails.coder.json(value)
                case .sharedContentChangeMemberRoleDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentChangeMemberRoleDetails.coder.json(value)
                case .sharedContentChangeViewerInfoPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentChangeViewerInfoPolicyDetails.coder.json(value)
                case .sharedContentClaimInvitationDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentClaimInvitationDetails.coder.json(value)
                case .sharedContentCopyDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentCopyDetails.coder.json(value)
                case .sharedContentDownloadDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentDownloadDetails.coder.json(value)
                case .sharedContentRelinquishMembershipDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentRelinquishMembershipDetails.coder.json(value)
                case .sharedContentRemoveInviteesDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentRemoveInviteesDetails.coder.json(value)
                case .sharedContentRemoveLinkExpiryDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentRemoveLinkExpiryDetails.coder.json(value)
                case .sharedContentRemoveLinkPasswordDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentRemoveLinkPasswordDetails.coder.json(value)
                case .sharedContentRemoveMemberDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentRemoveMemberDetails.coder.json(value)
                case .sharedContentRequestAccessDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentRequestAccessDetails.coder.json(value)
                case .sharedContentRestoreInviteesDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentRestoreInviteesDetails.coder.json(value)
                case .sharedContentRestoreMemberDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentRestoreMemberDetails.coder.json(value)
                case .sharedContentUnshareDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentUnshareDetails.coder.json(value)
                case .sharedContentViewDetails(let value): return try Dropbox.TeamLogEventDetailsSharedContentViewDetails.coder.json(value)
                case .sharedFolderChangeLinkPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFolderChangeLinkPolicyDetails.coder.json(value)
                case .sharedFolderChangeMembersInheritancePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFolderChangeMembersInheritancePolicyDetails.coder.json(value)
                case .sharedFolderChangeMembersManagementPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFolderChangeMembersManagementPolicyDetails.coder.json(value)
                default: break
                }
                switch value {
                case .sharedFolderChangeMembersPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFolderChangeMembersPolicyDetails.coder.json(value)
                case .sharedFolderCreateDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFolderCreateDetails.coder.json(value)
                case .sharedFolderDeclineInvitationDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFolderDeclineInvitationDetails.coder.json(value)
                case .sharedFolderMountDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFolderMountDetails.coder.json(value)
                case .sharedFolderNestDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFolderNestDetails.coder.json(value)
                case .sharedFolderTransferMembershipDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFolderTransferMembershipDetails.coder.json(value)
                case .sharedFolderTransferOwnershipDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFolderTransferOwnershipDetails.coder.json(value)
                case .sharedFolderUnmountDetails(let value): return try Dropbox.TeamLogEventDetailsSharedFolderUnmountDetails.coder.json(value)
                case .sharedLinkAddExpiryDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkAddExpiryDetails.coder.json(value)
                case .sharedLinkChangeExpiryDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkChangeExpiryDetails.coder.json(value)
                case .sharedLinkChangeVisibilityDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkChangeVisibilityDetails.coder.json(value)
                case .sharedLinkCopyDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkCopyDetails.coder.json(value)
                case .sharedLinkCreateDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkCreateDetails.coder.json(value)
                case .sharedLinkDisableDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkDisableDetails.coder.json(value)
                case .sharedLinkDownloadDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkDownloadDetails.coder.json(value)
                case .sharedLinkRemoveExpiryDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkRemoveExpiryDetails.coder.json(value)
                case .sharedLinkRemoveVisitorDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkRemoveVisitorDetails.coder.json(value)
                case .sharedLinkSettingsAddExpirationDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkSettingsAddExpirationDetails.coder.json(value)
                case .sharedLinkSettingsAddPasswordDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkSettingsAddPasswordDetails.coder.json(value)
                case .sharedLinkSettingsAllowDownloadDisabledDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkSettingsAllowDownloadDisabledDetails.coder.json(value)
                case .sharedLinkSettingsAllowDownloadEnabledDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkSettingsAllowDownloadEnabledDetails.coder.json(value)
                case .sharedLinkSettingsChangeAudienceDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeAudienceDetails.coder.json(value)
                case .sharedLinkSettingsChangeExpirationDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeExpirationDetails.coder.json(value)
                case .sharedLinkSettingsChangePasswordDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkSettingsChangePasswordDetails.coder.json(value)
                case .sharedLinkSettingsRemoveExpirationDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkSettingsRemoveExpirationDetails.coder.json(value)
                case .sharedLinkSettingsRemovePasswordDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkSettingsRemovePasswordDetails.coder.json(value)
                case .sharedLinkShareDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkShareDetails.coder.json(value)
                case .sharedLinkViewDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkViewDetails.coder.json(value)
                case .sharedNoteOpenedDetails(let value): return try Dropbox.TeamLogEventDetailsSharedNoteOpenedDetails.coder.json(value)
                case .shmodelDisableDownloadsDetails(let value): return try Dropbox.TeamLogEventDetailsShmodelDisableDownloadsDetails.coder.json(value)
                case .shmodelEnableDownloadsDetails(let value): return try Dropbox.TeamLogEventDetailsShmodelEnableDownloadsDetails.coder.json(value)
                case .shmodelGroupShareDetails(let value): return try Dropbox.TeamLogEventDetailsShmodelGroupShareDetails.coder.json(value)
                case .showcaseAccessGrantedDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseAccessGrantedDetails.coder.json(value)
                case .showcaseAddMemberDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseAddMemberDetails.coder.json(value)
                case .showcaseArchivedDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseArchivedDetails.coder.json(value)
                case .showcaseCreatedDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseCreatedDetails.coder.json(value)
                case .showcaseDeleteCommentDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseDeleteCommentDetails.coder.json(value)
                case .showcaseEditedDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseEditedDetails.coder.json(value)
                case .showcaseEditCommentDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseEditCommentDetails.coder.json(value)
                case .showcaseFileAddedDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseFileAddedDetails.coder.json(value)
                case .showcaseFileDownloadDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseFileDownloadDetails.coder.json(value)
                case .showcaseFileRemovedDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseFileRemovedDetails.coder.json(value)
                case .showcaseFileViewDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseFileViewDetails.coder.json(value)
                case .showcasePermanentlyDeletedDetails(let value): return try Dropbox.TeamLogEventDetailsShowcasePermanentlyDeletedDetails.coder.json(value)
                case .showcasePostCommentDetails(let value): return try Dropbox.TeamLogEventDetailsShowcasePostCommentDetails.coder.json(value)
                case .showcaseRemoveMemberDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseRemoveMemberDetails.coder.json(value)
                case .showcaseRenamedDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseRenamedDetails.coder.json(value)
                case .showcaseRequestAccessDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseRequestAccessDetails.coder.json(value)
                case .showcaseResolveCommentDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseResolveCommentDetails.coder.json(value)
                case .showcaseRestoredDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseRestoredDetails.coder.json(value)
                case .showcaseTrashedDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseTrashedDetails.coder.json(value)
                case .showcaseTrashedDeprecatedDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseTrashedDeprecatedDetails.coder.json(value)
                case .showcaseUnresolveCommentDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseUnresolveCommentDetails.coder.json(value)
                case .showcaseUntrashedDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseUntrashedDetails.coder.json(value)
                case .showcaseUntrashedDeprecatedDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseUntrashedDeprecatedDetails.coder.json(value)
                case .showcaseViewDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseViewDetails.coder.json(value)
                case .signSignatureRequestCanceledDetails(let value): return try Dropbox.TeamLogEventDetailsSignSignatureRequestCanceledDetails.coder.json(value)
                case .signSignatureRequestCompletedDetails(let value): return try Dropbox.TeamLogEventDetailsSignSignatureRequestCompletedDetails.coder.json(value)
                case .signSignatureRequestDeclinedDetails(let value): return try Dropbox.TeamLogEventDetailsSignSignatureRequestDeclinedDetails.coder.json(value)
                case .signSignatureRequestOpenedDetails(let value): return try Dropbox.TeamLogEventDetailsSignSignatureRequestOpenedDetails.coder.json(value)
                case .signSignatureRequestReminderSentDetails(let value): return try Dropbox.TeamLogEventDetailsSignSignatureRequestReminderSentDetails.coder.json(value)
                case .signSignatureRequestSentDetails(let value): return try Dropbox.TeamLogEventDetailsSignSignatureRequestSentDetails.coder.json(value)
                case .signTemplateCreatedDetails(let value): return try Dropbox.TeamLogEventDetailsSignTemplateCreatedDetails.coder.json(value)
                case .signTemplateSharedDetails(let value): return try Dropbox.TeamLogEventDetailsSignTemplateSharedDetails.coder.json(value)
                case .riscSecurityEventDetails(let value): return try Dropbox.TeamLogEventDetailsRiscSecurityEventDetails.coder.json(value)
                case .ssoAddCertDetails(let value): return try Dropbox.TeamLogEventDetailsSsoAddCertDetails.coder.json(value)
                case .ssoAddLoginUrlDetails(let value): return try Dropbox.TeamLogEventDetailsSsoAddLoginUrlDetails.coder.json(value)
                case .ssoAddLogoutUrlDetails(let value): return try Dropbox.TeamLogEventDetailsSsoAddLogoutUrlDetails.coder.json(value)
                case .ssoChangeCertDetails(let value): return try Dropbox.TeamLogEventDetailsSsoChangeCertDetails.coder.json(value)
                case .ssoChangeLoginUrlDetails(let value): return try Dropbox.TeamLogEventDetailsSsoChangeLoginUrlDetails.coder.json(value)
                case .ssoChangeLogoutUrlDetails(let value): return try Dropbox.TeamLogEventDetailsSsoChangeLogoutUrlDetails.coder.json(value)
                case .ssoChangeSamlIdentityModeDetails(let value): return try Dropbox.TeamLogEventDetailsSsoChangeSamlIdentityModeDetails.coder.json(value)
                case .ssoRemoveCertDetails(let value): return try Dropbox.TeamLogEventDetailsSsoRemoveCertDetails.coder.json(value)
                case .ssoRemoveLoginUrlDetails(let value): return try Dropbox.TeamLogEventDetailsSsoRemoveLoginUrlDetails.coder.json(value)
                case .ssoRemoveLogoutUrlDetails(let value): return try Dropbox.TeamLogEventDetailsSsoRemoveLogoutUrlDetails.coder.json(value)
                case .freezeTeamFolderDetails(let value): return try Dropbox.TeamLogEventDetailsFreezeTeamFolderDetails.coder.json(value)
                case .retrieveFrozenFileDetails(let value): return try Dropbox.TeamLogEventDetailsRetrieveFrozenFileDetails.coder.json(value)
                case .teamFolderChangeStatusDetails(let value): return try Dropbox.TeamLogEventDetailsTeamFolderChangeStatusDetails.coder.json(value)
                case .teamFolderCreateDetails(let value): return try Dropbox.TeamLogEventDetailsTeamFolderCreateDetails.coder.json(value)
                case .teamFolderDowngradeDetails(let value): return try Dropbox.TeamLogEventDetailsTeamFolderDowngradeDetails.coder.json(value)
                case .teamFolderPermanentlyDeleteDetails(let value): return try Dropbox.TeamLogEventDetailsTeamFolderPermanentlyDeleteDetails.coder.json(value)
                case .teamFolderRenameDetails(let value): return try Dropbox.TeamLogEventDetailsTeamFolderRenameDetails.coder.json(value)
                case .teamFolderSpaceLimitsChangeCapsTypeDetails(let value): return try Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeCapsTypeDetails.coder.json(value)
                case .teamFolderSpaceLimitsChangeLimitDetails(let value): return try Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeLimitDetails.coder.json(value)
                case .teamFolderSpaceLimitsChangeNotificationTargetDetails(let value): return try Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeNotificationTargetDetails.coder.json(value)
                case .teamSelectiveSyncSettingsChangedDetails(let value): return try Dropbox.TeamLogEventDetailsTeamSelectiveSyncSettingsChangedDetails.coder.json(value)
                case .thawTeamFolderDetails(let value): return try Dropbox.TeamLogEventDetailsThawTeamFolderDetails.coder.json(value)
                case .accountCaptureChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsAccountCaptureChangePolicyDetails.coder.json(value)
                case .adminEmailRemindersChangedDetails(let value): return try Dropbox.TeamLogEventDetailsAdminEmailRemindersChangedDetails.coder.json(value)
                case .aiThirdPartySharingDropboxBasePolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsAiThirdPartySharingDropboxBasePolicyChangedDetails.coder.json(value)
                case .allowDownloadDisabledDetails(let value): return try Dropbox.TeamLogEventDetailsAllowDownloadDisabledDetails.coder.json(value)
                case .allowDownloadEnabledDetails(let value): return try Dropbox.TeamLogEventDetailsAllowDownloadEnabledDetails.coder.json(value)
                case .appleLoginChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsAppleLoginChangePolicyDetails.coder.json(value)
                case .appPermissionsChangedDetails(let value): return try Dropbox.TeamLogEventDetailsAppPermissionsChangedDetails.coder.json(value)
                case .cameraUploadsPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsCameraUploadsPolicyChangedDetails.coder.json(value)
                case .captureTeamSpacePolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsCaptureTeamSpacePolicyChangedDetails.coder.json(value)
                case .captureTranscriptPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsCaptureTranscriptPolicyChangedDetails.coder.json(value)
                case .classificationChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsClassificationChangePolicyDetails.coder.json(value)
                case .computerBackupPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsComputerBackupPolicyChangedDetails.coder.json(value)
                case .contentAdministrationPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsContentAdministrationPolicyChangedDetails.coder.json(value)
                default: break
                }
                switch value {
                case .contentDeletionProtectionChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsContentDeletionProtectionChangePolicyDetails.coder.json(value)
                case .dashExternalSharingPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsDashExternalSharingPolicyChangedDetails.coder.json(value)
                case .dataPlacementRestrictionChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsDataPlacementRestrictionChangePolicyDetails.coder.json(value)
                case .dataPlacementRestrictionSatisfyPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsDataPlacementRestrictionSatisfyPolicyDetails.coder.json(value)
                case .defaultTeamFolderSyncPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsDefaultTeamFolderSyncPolicyChangedDetails.coder.json(value)
                case .deviceApprovalsAddExceptionDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceApprovalsAddExceptionDetails.coder.json(value)
                case .deviceApprovalsChangeDesktopPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceApprovalsChangeDesktopPolicyDetails.coder.json(value)
                case .deviceApprovalsChangeMobilePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceApprovalsChangeMobilePolicyDetails.coder.json(value)
                case .deviceApprovalsChangeOverageActionDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceApprovalsChangeOverageActionDetails.coder.json(value)
                case .deviceApprovalsChangeUnlinkActionDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceApprovalsChangeUnlinkActionDetails.coder.json(value)
                case .deviceApprovalsRemoveExceptionDetails(let value): return try Dropbox.TeamLogEventDetailsDeviceApprovalsRemoveExceptionDetails.coder.json(value)
                case .directoryRestrictionsAddMembersDetails(let value): return try Dropbox.TeamLogEventDetailsDirectoryRestrictionsAddMembersDetails.coder.json(value)
                case .directoryRestrictionsRemoveMembersDetails(let value): return try Dropbox.TeamLogEventDetailsDirectoryRestrictionsRemoveMembersDetails.coder.json(value)
                case .dropboxPasswordsPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsDropboxPasswordsPolicyChangedDetails.coder.json(value)
                case .emailIngestPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsEmailIngestPolicyChangedDetails.coder.json(value)
                case .emmAddExceptionDetails(let value): return try Dropbox.TeamLogEventDetailsEmmAddExceptionDetails.coder.json(value)
                case .emmChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsEmmChangePolicyDetails.coder.json(value)
                case .emmRemoveExceptionDetails(let value): return try Dropbox.TeamLogEventDetailsEmmRemoveExceptionDetails.coder.json(value)
                case .enterpriseManagedAuthPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsEnterpriseManagedAuthPolicyChangedDetails.coder.json(value)
                case .extendedVersionHistoryChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsExtendedVersionHistoryChangePolicyDetails.coder.json(value)
                case .externalDriveBackupPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsExternalDriveBackupPolicyChangedDetails.coder.json(value)
                case .fileCommentsChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsFileCommentsChangePolicyDetails.coder.json(value)
                case .fileLockingPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsFileLockingPolicyChangedDetails.coder.json(value)
                case .fileProviderMigrationPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsFileProviderMigrationPolicyChangedDetails.coder.json(value)
                case .fileRequestsChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsFileRequestsChangePolicyDetails.coder.json(value)
                case .fileRequestsEmailsEnabledDetails(let value): return try Dropbox.TeamLogEventDetailsFileRequestsEmailsEnabledDetails.coder.json(value)
                case .fileRequestsEmailsRestrictedToTeamOnlyDetails(let value): return try Dropbox.TeamLogEventDetailsFileRequestsEmailsRestrictedToTeamOnlyDetails.coder.json(value)
                case .fileTransfersPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsFileTransfersPolicyChangedDetails.coder.json(value)
                case .flexibleFileNamesPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsFlexibleFileNamesPolicyChangedDetails.coder.json(value)
                case .folderLinkRestrictionPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsFolderLinkRestrictionPolicyChangedDetails.coder.json(value)
                case .googleSsoChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsGoogleSsoChangePolicyDetails.coder.json(value)
                case .groupUserManagementChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsGroupUserManagementChangePolicyDetails.coder.json(value)
                case .integrationPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsIntegrationPolicyChangedDetails.coder.json(value)
                case .inviteAcceptanceEmailPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsInviteAcceptanceEmailPolicyChangedDetails.coder.json(value)
                case .mediaHubAddingPeoplePolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsMediaHubAddingPeoplePolicyChangedDetails.coder.json(value)
                case .mediaHubDownloadPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsMediaHubDownloadPolicyChangedDetails.coder.json(value)
                case .mediaHubLinkSharingPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsMediaHubLinkSharingPolicyChangedDetails.coder.json(value)
                case .memberRequestsChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsMemberRequestsChangePolicyDetails.coder.json(value)
                case .memberSendInvitePolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsMemberSendInvitePolicyChangedDetails.coder.json(value)
                case .memberSpaceLimitsAddExceptionDetails(let value): return try Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddExceptionDetails.coder.json(value)
                case .memberSpaceLimitsChangeCapsTypePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCapsTypePolicyDetails.coder.json(value)
                case .memberSpaceLimitsChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangePolicyDetails.coder.json(value)
                case .memberSpaceLimitsRemoveExceptionDetails(let value): return try Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveExceptionDetails.coder.json(value)
                case .memberSuggestionsChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsMemberSuggestionsChangePolicyDetails.coder.json(value)
                case .microsoftLoginChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsMicrosoftLoginChangePolicyDetails.coder.json(value)
                case .microsoftOfficeAddinChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsMicrosoftOfficeAddinChangePolicyDetails.coder.json(value)
                case .multiTeamIdentityPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsMultiTeamIdentityPolicyChangedDetails.coder.json(value)
                case .networkControlChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsNetworkControlChangePolicyDetails.coder.json(value)
                case .paperChangeDeploymentPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsPaperChangeDeploymentPolicyDetails.coder.json(value)
                case .paperChangeMemberLinkPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsPaperChangeMemberLinkPolicyDetails.coder.json(value)
                case .paperChangeMemberPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsPaperChangeMemberPolicyDetails.coder.json(value)
                case .paperChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsPaperChangePolicyDetails.coder.json(value)
                case .paperDefaultFolderPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDefaultFolderPolicyChangedDetails.coder.json(value)
                case .paperDesktopPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsPaperDesktopPolicyChangedDetails.coder.json(value)
                case .paperEnabledUsersGroupAdditionDetails(let value): return try Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupAdditionDetails.coder.json(value)
                case .paperEnabledUsersGroupRemovalDetails(let value): return try Dropbox.TeamLogEventDetailsPaperEnabledUsersGroupRemovalDetails.coder.json(value)
                case .paperOfflineModePolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsPaperOfflineModePolicyChangedDetails.coder.json(value)
                case .passkeyLoginPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsPasskeyLoginPolicyChangedDetails.coder.json(value)
                case .passwordStrengthRequirementsChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsPasswordStrengthRequirementsChangePolicyDetails.coder.json(value)
                case .permanentDeleteChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsPermanentDeleteChangePolicyDetails.coder.json(value)
                case .previewsAiPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsPreviewsAiPolicyChangedDetails.coder.json(value)
                case .replayAddingPeoplePolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsReplayAddingPeoplePolicyChangedDetails.coder.json(value)
                case .replaySharingPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsReplaySharingPolicyChangedDetails.coder.json(value)
                case .resellerSupportChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsResellerSupportChangePolicyDetails.coder.json(value)
                case .rewindPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsRewindPolicyChangedDetails.coder.json(value)
                case .sendAndTrackPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsSendAndTrackPolicyChangedDetails.coder.json(value)
                case .sendExternalSharingPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsSendExternalSharingPolicyChangedDetails.coder.json(value)
                case .sendForSignaturePolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsSendForSignaturePolicyChangedDetails.coder.json(value)
                case .sharedLinkDefaultPermissionsPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsSharedLinkDefaultPermissionsPolicyChangedDetails.coder.json(value)
                case .sharingChangeFolderJoinPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSharingChangeFolderJoinPolicyDetails.coder.json(value)
                case .sharingChangeLinkAllowChangeExpirationPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSharingChangeLinkAllowChangeExpirationPolicyDetails.coder.json(value)
                case .sharingChangeLinkDefaultExpirationPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSharingChangeLinkDefaultExpirationPolicyDetails.coder.json(value)
                case .sharingChangeLinkEnforcePasswordPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSharingChangeLinkEnforcePasswordPolicyDetails.coder.json(value)
                case .sharingChangeLinkPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSharingChangeLinkPolicyDetails.coder.json(value)
                case .sharingChangeMemberPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSharingChangeMemberPolicyDetails.coder.json(value)
                case .showcaseChangeDownloadPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseChangeDownloadPolicyDetails.coder.json(value)
                case .showcaseChangeEnabledPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseChangeEnabledPolicyDetails.coder.json(value)
                case .showcaseChangeExternalSharingPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsShowcaseChangeExternalSharingPolicyDetails.coder.json(value)
                case .signExternalSharingPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsSignExternalSharingPolicyChangedDetails.coder.json(value)
                case .signTemplateCreationPermissionChangedDetails(let value): return try Dropbox.TeamLogEventDetailsSignTemplateCreationPermissionChangedDetails.coder.json(value)
                case .smarterSmartSyncPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsSmarterSmartSyncPolicyChangedDetails.coder.json(value)
                case .smartSyncChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSmartSyncChangePolicyDetails.coder.json(value)
                case .smartSyncNotOptOutDetails(let value): return try Dropbox.TeamLogEventDetailsSmartSyncNotOptOutDetails.coder.json(value)
                case .smartSyncOptOutDetails(let value): return try Dropbox.TeamLogEventDetailsSmartSyncOptOutDetails.coder.json(value)
                case .ssoChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsSsoChangePolicyDetails.coder.json(value)
                case .stackCrossTeamAccessPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsStackCrossTeamAccessPolicyChangedDetails.coder.json(value)
                case .teamBrandingPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsTeamBrandingPolicyChangedDetails.coder.json(value)
                case .teamExtensionsPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsTeamExtensionsPolicyChangedDetails.coder.json(value)

                case .teamExternalSharingControlsActivationStateChangedDetails(let value):
                    return try Dropbox.TeamLogEventDetailsTeamExternalSharingControlsActivationStateChangedDetails.coder.json(value)

                case .teamExternalSharingControlsRecipientListsChangedDetails(let value):
                    return try Dropbox.TeamLogEventDetailsTeamExternalSharingControlsRecipientListsChangedDetails.coder.json(value)

                case .teamMemberStorageRequestPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMemberStorageRequestPolicyChangedDetails.coder.json(value)
                case .teamSelectiveSyncPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsTeamSelectiveSyncPolicyChangedDetails.coder.json(value)
                case .teamSharingWhitelistSubjectsChangedDetails(let value): return try Dropbox.TeamLogEventDetailsTeamSharingWhitelistSubjectsChangedDetails.coder.json(value)
                case .tfaAddExceptionDetails(let value): return try Dropbox.TeamLogEventDetailsTfaAddExceptionDetails.coder.json(value)
                case .tfaChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsTfaChangePolicyDetails.coder.json(value)
                case .tfaRemoveExceptionDetails(let value): return try Dropbox.TeamLogEventDetailsTfaRemoveExceptionDetails.coder.json(value)
                case .topLevelContentPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsTopLevelContentPolicyChangedDetails.coder.json(value)
                case .twoAccountChangePolicyDetails(let value): return try Dropbox.TeamLogEventDetailsTwoAccountChangePolicyDetails.coder.json(value)
                case .viewerInfoPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsViewerInfoPolicyChangedDetails.coder.json(value)
                case .watermarkingPolicyChangedDetails(let value): return try Dropbox.TeamLogEventDetailsWatermarkingPolicyChangedDetails.coder.json(value)
                default: break
                }
                switch value {
                case .webSessionsChangeActiveSessionLimitDetails(let value): return try Dropbox.TeamLogEventDetailsWebSessionsChangeActiveSessionLimitDetails.coder.json(value)
                case .webSessionsChangeFixedLengthPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsWebSessionsChangeFixedLengthPolicyDetails.coder.json(value)
                case .webSessionsChangeIdleLengthPolicyDetails(let value): return try Dropbox.TeamLogEventDetailsWebSessionsChangeIdleLengthPolicyDetails.coder.json(value)
                case .dataResidencyMigrationRequestSuccessfulDetails(let value): return try Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestSuccessfulDetails.coder.json(value)
                case .dataResidencyMigrationRequestUnsuccessfulDetails(let value): return try Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestUnsuccessfulDetails.coder.json(value)
                case .teamMergeFromDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeFromDetails.coder.json(value)
                case .teamMergeToDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeToDetails.coder.json(value)
                case .teamProfileAddBackgroundDetails(let value): return try Dropbox.TeamLogEventDetailsTeamProfileAddBackgroundDetails.coder.json(value)
                case .teamProfileAddLogoDetails(let value): return try Dropbox.TeamLogEventDetailsTeamProfileAddLogoDetails.coder.json(value)
                case .teamProfileChangeBackgroundDetails(let value): return try Dropbox.TeamLogEventDetailsTeamProfileChangeBackgroundDetails.coder.json(value)
                case .teamProfileChangeDefaultLanguageDetails(let value): return try Dropbox.TeamLogEventDetailsTeamProfileChangeDefaultLanguageDetails.coder.json(value)
                case .teamProfileChangeLogoDetails(let value): return try Dropbox.TeamLogEventDetailsTeamProfileChangeLogoDetails.coder.json(value)
                case .teamProfileChangeNameDetails(let value): return try Dropbox.TeamLogEventDetailsTeamProfileChangeNameDetails.coder.json(value)
                case .teamProfileRemoveBackgroundDetails(let value): return try Dropbox.TeamLogEventDetailsTeamProfileRemoveBackgroundDetails.coder.json(value)
                case .teamProfileRemoveLogoDetails(let value): return try Dropbox.TeamLogEventDetailsTeamProfileRemoveLogoDetails.coder.json(value)
                case .passkeyAddDetails(let value): return try Dropbox.TeamLogEventDetailsPasskeyAddDetails.coder.json(value)
                case .passkeyRemoveDetails(let value): return try Dropbox.TeamLogEventDetailsPasskeyRemoveDetails.coder.json(value)
                case .tfaAddBackupPhoneDetails(let value): return try Dropbox.TeamLogEventDetailsTfaAddBackupPhoneDetails.coder.json(value)
                case .tfaAddSecurityKeyDetails(let value): return try Dropbox.TeamLogEventDetailsTfaAddSecurityKeyDetails.coder.json(value)
                case .tfaChangeBackupPhoneDetails(let value): return try Dropbox.TeamLogEventDetailsTfaChangeBackupPhoneDetails.coder.json(value)
                case .tfaChangeStatusDetails(let value): return try Dropbox.TeamLogEventDetailsTfaChangeStatusDetails.coder.json(value)
                case .tfaRemoveBackupPhoneDetails(let value): return try Dropbox.TeamLogEventDetailsTfaRemoveBackupPhoneDetails.coder.json(value)
                case .tfaRemoveSecurityKeyDetails(let value): return try Dropbox.TeamLogEventDetailsTfaRemoveSecurityKeyDetails.coder.json(value)
                case .tfaResetDetails(let value): return try Dropbox.TeamLogEventDetailsTfaResetDetails.coder.json(value)
                case .changedEnterpriseAdminRoleDetails(let value): return try Dropbox.TeamLogEventDetailsChangedEnterpriseAdminRoleDetails.coder.json(value)
                case .changedEnterpriseConnectedTeamStatusDetails(let value): return try Dropbox.TeamLogEventDetailsChangedEnterpriseConnectedTeamStatusDetails.coder.json(value)
                case .endedEnterpriseAdminSessionDetails(let value): return try Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDetails.coder.json(value)
                case .endedEnterpriseAdminSessionDeprecatedDetails(let value): return try Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDeprecatedDetails.coder.json(value)
                case .enterpriseSettingsLockingDetails(let value): return try Dropbox.TeamLogEventDetailsEnterpriseSettingsLockingDetails.coder.json(value)
                case .guestAdminChangeStatusDetails(let value): return try Dropbox.TeamLogEventDetailsGuestAdminChangeStatusDetails.coder.json(value)
                case .startedEnterpriseAdminSessionDetails(let value): return try Dropbox.TeamLogEventDetailsStartedEnterpriseAdminSessionDetails.coder.json(value)
                case .teamMergeRequestAcceptedDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedDetails.coder.json(value)
                case .teamMergeRequestAcceptedShownToPrimaryTeamDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToPrimaryTeamDetails.coder.json(value)
                case .teamMergeRequestAcceptedShownToSecondaryTeamDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToSecondaryTeamDetails.coder.json(value)
                case .teamMergeRequestAutoCanceledDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestAutoCanceledDetails.coder.json(value)
                case .teamMergeRequestCanceledDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledDetails.coder.json(value)
                case .teamMergeRequestCanceledShownToPrimaryTeamDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToPrimaryTeamDetails.coder.json(value)
                case .teamMergeRequestCanceledShownToSecondaryTeamDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToSecondaryTeamDetails.coder.json(value)
                case .teamMergeRequestExpiredDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredDetails.coder.json(value)
                case .teamMergeRequestExpiredShownToPrimaryTeamDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredShownToPrimaryTeamDetails.coder.json(value)
                case .teamMergeRequestExpiredShownToSecondaryTeamDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredShownToSecondaryTeamDetails.coder.json(value)
                case .teamMergeRequestRejectedShownToPrimaryTeamDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToPrimaryTeamDetails.coder.json(value)
                case .teamMergeRequestRejectedShownToSecondaryTeamDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToSecondaryTeamDetails.coder.json(value)
                case .teamMergeRequestReminderDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestReminderDetails.coder.json(value)
                case .teamMergeRequestReminderShownToPrimaryTeamDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToPrimaryTeamDetails.coder.json(value)
                case .teamMergeRequestReminderShownToSecondaryTeamDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToSecondaryTeamDetails.coder.json(value)
                case .teamMergeRequestRevokedDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestRevokedDetails.coder.json(value)
                case .teamMergeRequestSentShownToPrimaryTeamDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToPrimaryTeamDetails.coder.json(value)
                case .teamMergeRequestSentShownToSecondaryTeamDetails(let value): return try Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToSecondaryTeamDetails.coder.json(value)
                case .missingDetails(let value): return try Dropbox.TeamLogEventDetailsMissingDetails.coder.json(value)
                default: break
                }
                throw .unknown
            }
        )
    }
}
