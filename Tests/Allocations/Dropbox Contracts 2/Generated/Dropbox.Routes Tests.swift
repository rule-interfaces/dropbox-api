#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Dropbox_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DropboxContracts2.Sharing.AddFileMember.route", expected: 2) { Benchmark.consume(DropboxContracts2.Sharing.AddFileMember.route) }
            Self.record("DropboxContracts2.Sharing.AddFolderMember.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.AddFolderMember.route) }
            Self.record("DropboxContracts2.Sharing.CheckJobStatus.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.CheckJobStatus.route) }
            Self.record("DropboxContracts2.Sharing.CheckRemoveMemberJobStatus.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.CheckRemoveMemberJobStatus.route) }
            Self.record("DropboxContracts2.Sharing.CheckShareJobStatus.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.CheckShareJobStatus.route) }
            Self.record("DropboxContracts2.Sharing.CreateSharedLink.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.CreateSharedLink.route) }
            Self.record("DropboxContracts2.Sharing.CreateSharedLinkWithSettings.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.CreateSharedLinkWithSettings.route) }
            Self.record("DropboxContracts2.Sharing.GetFileMetadata.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.GetFileMetadata.route) }
            Self.record("DropboxContracts2.Sharing.GetFileMetadataBatch.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.GetFileMetadataBatch.route) }
            Self.record("DropboxContracts2.Sharing.GetFolderMetadata.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.GetFolderMetadata.route) }
            Self.record("DropboxContracts2.Sharing.GetSharedLinkFile.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.GetSharedLinkFile.route) }
            Self.record("DropboxContracts2.Sharing.GetSharedLinkMetadata.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.GetSharedLinkMetadata.route) }
            Self.record("DropboxContracts2.Sharing.GetSharedLinks.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.GetSharedLinks.route) }
            Self.record("DropboxContracts2.Sharing.ListFileMembers.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.ListFileMembers.route) }
            Self.record("DropboxContracts2.Sharing.ListFileMembersBatch.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.ListFileMembersBatch.route) }
            Self.record("DropboxContracts2.Sharing.ListFileMembersContinue.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.ListFileMembersContinue.route) }
            Self.record("DropboxContracts2.Sharing.ListFolderMembers.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.ListFolderMembers.route) }
            Self.record("DropboxContracts2.Sharing.ListFolderMembersContinue.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.ListFolderMembersContinue.route) }
            Self.record("DropboxContracts2.Sharing.ListFolders.route", expected: 2) { Benchmark.consume(DropboxContracts2.Sharing.ListFolders.route) }
            Self.record("DropboxContracts2.Sharing.ListFoldersContinue.route", expected: 2) { Benchmark.consume(DropboxContracts2.Sharing.ListFoldersContinue.route) }
            Self.record("DropboxContracts2.Sharing.ListMountableFolders.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.ListMountableFolders.route) }
            Self.record("DropboxContracts2.Sharing.ListMountableFoldersContinue.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.ListMountableFoldersContinue.route) }
            Self.record("DropboxContracts2.Sharing.ListReceivedFiles.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.ListReceivedFiles.route) }
            Self.record("DropboxContracts2.Sharing.ListReceivedFilesContinue.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.ListReceivedFilesContinue.route) }
            Self.record("DropboxContracts2.Sharing.ListSharedLinks.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.ListSharedLinks.route) }
            Self.record("DropboxContracts2.Sharing.ModifySharedLinkSettings.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.ModifySharedLinkSettings.route) }
            Self.record("DropboxContracts2.Sharing.MountFolder.route", expected: 2) { Benchmark.consume(DropboxContracts2.Sharing.MountFolder.route) }
            Self.record("DropboxContracts2.Sharing.RelinquishAccess.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.RelinquishAccess.route) }
            Self.record("DropboxContracts2.Sharing.RelinquishFileMembership.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.RelinquishFileMembership.route) }
            Self.record("DropboxContracts2.Sharing.RelinquishFolderMembership.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.RelinquishFolderMembership.route) }
            Self.record("DropboxContracts2.Sharing.RemoveFileMember2.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.RemoveFileMember2.route) }
            Self.record("DropboxContracts2.Sharing.RemoveFolderMember.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.RemoveFolderMember.route) }
            Self.record("DropboxContracts2.Sharing.RevokeSharedLink.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.RevokeSharedLink.route) }
            Self.record("DropboxContracts2.Sharing.SetAccessInheritance.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.SetAccessInheritance.route) }
            Self.record("DropboxContracts2.Sharing.ShareFolder.route", expected: 2) { Benchmark.consume(DropboxContracts2.Sharing.ShareFolder.route) }
            Self.record("DropboxContracts2.Sharing.TransferFolder.route", expected: 2) { Benchmark.consume(DropboxContracts2.Sharing.TransferFolder.route) }
            Self.record("DropboxContracts2.Sharing.UnmountFolder.route", expected: 2) { Benchmark.consume(DropboxContracts2.Sharing.UnmountFolder.route) }
            Self.record("DropboxContracts2.Sharing.UnshareFile.route", expected: 2) { Benchmark.consume(DropboxContracts2.Sharing.UnshareFile.route) }
            Self.record("DropboxContracts2.Sharing.UnshareFolder.route", expected: 2) { Benchmark.consume(DropboxContracts2.Sharing.UnshareFolder.route) }
            Self.record("DropboxContracts2.Sharing.UpdateFileMember.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.UpdateFileMember.route) }
            Self.record("DropboxContracts2.Sharing.UpdateFilePolicy.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.UpdateFilePolicy.route) }
            Self.record("DropboxContracts2.Sharing.UpdateFolderMember.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.UpdateFolderMember.route) }
            Self.record("DropboxContracts2.Sharing.UpdateFolderPolicy.route", expected: 3) { Benchmark.consume(DropboxContracts2.Sharing.UpdateFolderPolicy.route) }
            Self.record("DropboxContracts2.Team.Devices.ListMemberDevices.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Devices.ListMemberDevices.route) }
            Self.record("DropboxContracts2.Team.Devices.ListMembersDevices.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Devices.ListMembersDevices.route) }
            Self.record("DropboxContracts2.Team.Devices.ListTeamDevices.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Devices.ListTeamDevices.route) }
            Self.record("DropboxContracts2.Team.Devices.RevokeDeviceSession.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Devices.RevokeDeviceSession.route) }
            Self.record("DropboxContracts2.Team.Devices.RevokeDeviceSessionBatch.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Devices.RevokeDeviceSessionBatch.route) }
            Self.record("DropboxContracts2.Team.Features.GetValues.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Features.GetValues.route) }
            Self.record("DropboxContracts2.Team.Groups.JobStatus.Get.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Groups.JobStatus.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DropboxContracts2.Team.Groups.Members.Add.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Groups.Members.Add.route) }
            Self.record("DropboxContracts2.Team.Groups.Members.List.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Groups.Members.List.route) }
            Self.record("DropboxContracts2.Team.Groups.Members.ListContinue.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Groups.Members.ListContinue.route) }
            Self.record("DropboxContracts2.Team.Groups.Members.Remove.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Groups.Members.Remove.route) }
            Self.record("DropboxContracts2.Team.Groups.Members.SetAccessType.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Groups.Members.SetAccessType.route) }
            Self.record("DropboxContracts2.Team.Groups.Create.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Groups.Create.route) }
            Self.record("DropboxContracts2.Team.Groups.Delete.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Groups.Delete.route) }
            Self.record("DropboxContracts2.Team.Groups.GetInfo.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Groups.GetInfo.route) }
            Self.record("DropboxContracts2.Team.Groups.List.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Groups.List.route) }
            Self.record("DropboxContracts2.Team.Groups.ListContinue.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Groups.ListContinue.route) }
            Self.record("DropboxContracts2.Team.Groups.Update.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Groups.Update.route) }
            Self.record("DropboxContracts2.Team.LegalHolds.CreatePolicy.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.LegalHolds.CreatePolicy.route) }
            Self.record("DropboxContracts2.Team.LegalHolds.GetPolicy.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.LegalHolds.GetPolicy.route) }
            Self.record("DropboxContracts2.Team.LegalHolds.ListHeldRevisions.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.LegalHolds.ListHeldRevisions.route) }
            Self.record("DropboxContracts2.Team.LegalHolds.ListHeldRevisionsContinue.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.LegalHolds.ListHeldRevisionsContinue.route) }
            Self.record("DropboxContracts2.Team.LegalHolds.ListPolicies.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.LegalHolds.ListPolicies.route) }
            Self.record("DropboxContracts2.Team.LegalHolds.ReleasePolicy.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.LegalHolds.ReleasePolicy.route) }
            Self.record("DropboxContracts2.Team.LegalHolds.UpdatePolicy.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.LegalHolds.UpdatePolicy.route) }
            Self.record("DropboxContracts2.Team.LinkedApps.ListMemberLinkedApps.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.LinkedApps.ListMemberLinkedApps.route) }
            Self.record("DropboxContracts2.Team.LinkedApps.ListMembersLinkedApps.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.LinkedApps.ListMembersLinkedApps.route) }
            Self.record("DropboxContracts2.Team.LinkedApps.ListTeamLinkedApps.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.LinkedApps.ListTeamLinkedApps.route) }
            Self.record("DropboxContracts2.Team.LinkedApps.RevokeLinkedApp.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.LinkedApps.RevokeLinkedApp.route) }
            Self.record("DropboxContracts2.Team.LinkedApps.RevokeLinkedAppBatch.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.LinkedApps.RevokeLinkedAppBatch.route) }
            Self.record("DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Add.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Add.route) }
            Self.record("DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.List.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.List.route) }
            Self.record("DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.ListContinue.route", expected: 3) {
                Benchmark.consume(DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.ListContinue.route)
            }
            Self.record("DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Remove.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Remove.route) }
            Self.record("DropboxContracts2.Team.MemberSpaceLimits.GetCustomQuota.route", expected: 4) { Benchmark.consume(DropboxContracts2.Team.MemberSpaceLimits.GetCustomQuota.route) }
            Self.record("DropboxContracts2.Team.MemberSpaceLimits.RemoveCustomQuota.route", expected: 4) { Benchmark.consume(DropboxContracts2.Team.MemberSpaceLimits.RemoveCustomQuota.route) }
            Self.record("DropboxContracts2.Team.MemberSpaceLimits.SetCustomQuota.route", expected: 4) { Benchmark.consume(DropboxContracts2.Team.MemberSpaceLimits.SetCustomQuota.route) }
            Self.record("DropboxContracts2.Team.Members.SecondaryEmails.Add.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Members.SecondaryEmails.Add.route) }
            Self.record("DropboxContracts2.Team.Members.SecondaryEmails.Delete.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Members.SecondaryEmails.Delete.route) }
            Self.record("DropboxContracts2.Team.Members.SecondaryEmails.ResendVerificationEmails.route", expected: 4) {
                Benchmark.consume(DropboxContracts2.Team.Members.SecondaryEmails.ResendVerificationEmails.route)
            }
            Self.record("DropboxContracts2.Team.Members.Add.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.Add.route) }
            Self.record("DropboxContracts2.Team.Members.AddJobStatusGet.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.AddJobStatusGet.route) }
            Self.record("DropboxContracts2.Team.Members.AddJobStatusGetV2.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.AddJobStatusGetV2.route) }
            Self.record("DropboxContracts2.Team.Members.AddV2.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.AddV2.route) }
            Self.record("DropboxContracts2.Team.Members.DeleteFormerMemberFiles.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Members.DeleteFormerMemberFiles.route) }
            Self.record("DropboxContracts2.Team.Members.DeleteProfilePhoto.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Members.DeleteProfilePhoto.route) }
            Self.record("DropboxContracts2.Team.Members.DeleteProfilePhotoV2.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Members.DeleteProfilePhotoV2.route) }
            Self.record("DropboxContracts2.Team.Members.GetAvailableTeamMemberRoles.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Members.GetAvailableTeamMemberRoles.route) }
            Self.record("DropboxContracts2.Team.Members.GetInfo.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.GetInfo.route) }
            Self.record("DropboxContracts2.Team.Members.GetInfoV2.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.GetInfoV2.route) }
            Self.record("DropboxContracts2.Team.Members.List.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.List.route) }
            Self.record("DropboxContracts2.Team.Members.ListContinue.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.ListContinue.route) }
            Self.record("DropboxContracts2.Team.Members.ListContinueV2.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.ListContinueV2.route) }
            Self.record("DropboxContracts2.Team.Members.ListV2.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.ListV2.route) }
            Self.record("DropboxContracts2.Team.Members.MoveFormerMemberFiles.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Members.MoveFormerMemberFiles.route) }
            Self.record("DropboxContracts2.Team.Members.MoveFormerMemberFilesJobStatusCheck.route", expected: 3) {
                Benchmark.consume(DropboxContracts2.Team.Members.MoveFormerMemberFilesJobStatusCheck.route)
            }
            Self.record("DropboxContracts2.Team.Members.Recover.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.Recover.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DropboxContracts2.Team.Members.Remove.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.Remove.route) }
            Self.record("DropboxContracts2.Team.Members.RemoveJobStatusGet.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.RemoveJobStatusGet.route) }
            Self.record("DropboxContracts2.Team.Members.SendWelcomeEmail.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Members.SendWelcomeEmail.route) }
            Self.record("DropboxContracts2.Team.Members.SetAdminPermissions.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Members.SetAdminPermissions.route) }
            Self.record("DropboxContracts2.Team.Members.SetAdminPermissionsV2.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Members.SetAdminPermissionsV2.route) }
            Self.record("DropboxContracts2.Team.Members.SetProfile.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.SetProfile.route) }
            Self.record("DropboxContracts2.Team.Members.SetProfilePhoto.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Members.SetProfilePhoto.route) }
            Self.record("DropboxContracts2.Team.Members.SetProfilePhotoV2.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Members.SetProfilePhotoV2.route) }
            Self.record("DropboxContracts2.Team.Members.SetProfileV2.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.SetProfileV2.route) }
            Self.record("DropboxContracts2.Team.Members.Suspend.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.Suspend.route) }
            Self.record("DropboxContracts2.Team.Members.SuspendBatch.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.SuspendBatch.route) }
            Self.record("DropboxContracts2.Team.Members.SuspendBatchJobStatusCheck.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.SuspendBatchJobStatusCheck.route) }
            Self.record("DropboxContracts2.Team.Members.Unsuspend.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Members.Unsuspend.route) }
            Self.record("DropboxContracts2.Team.Namespaces.List.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Namespaces.List.route) }
            Self.record("DropboxContracts2.Team.Namespaces.ListContinue.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Namespaces.ListContinue.route) }
            Self.record("DropboxContracts2.Team.Properties.Template.Add.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Properties.Template.Add.route) }
            Self.record("DropboxContracts2.Team.Properties.Template.Get.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Properties.Template.Get.route) }
            Self.record("DropboxContracts2.Team.Reports.GetActivity.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Reports.GetActivity.route) }
            Self.record("DropboxContracts2.Team.Reports.GetDevices.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Reports.GetDevices.route) }
            Self.record("DropboxContracts2.Team.Reports.GetMembership.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Reports.GetMembership.route) }
            Self.record("DropboxContracts2.Team.Reports.GetStorage.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.Reports.GetStorage.route) }
            Self.record("DropboxContracts2.Team.SharingAllowlist.Add.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.SharingAllowlist.Add.route) }
            Self.record("DropboxContracts2.Team.SharingAllowlist.List.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.SharingAllowlist.List.route) }
            Self.record("DropboxContracts2.Team.SharingAllowlist.ListContinue.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.SharingAllowlist.ListContinue.route) }
            Self.record("DropboxContracts2.Team.SharingAllowlist.Remove.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.SharingAllowlist.Remove.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.SpaceLimit.Get.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.SpaceLimit.Get.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.SpaceLimit.Set.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.SpaceLimit.Set.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.Activate.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.Activate.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.Archive.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.Archive.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.ArchiveCheck.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.ArchiveCheck.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.Create.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.Create.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.GetInfo.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.GetInfo.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.List.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.List.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.ListContinue.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.ListContinue.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.PermanentlyDelete.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.PermanentlyDelete.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.Rename.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.Rename.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.Restore.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.Restore.route) }
            Self.record("DropboxContracts2.Team.TeamFolder.UpdateSyncSettings.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.TeamFolder.UpdateSyncSettings.route) }
            Self.record("DropboxContracts2.Team.Token.GetAuthenticatedAdmin.route", expected: 3) { Benchmark.consume(DropboxContracts2.Team.Token.GetAuthenticatedAdmin.route) }
            Self.record("DropboxContracts2.Team.GetInfo.route", expected: 2) { Benchmark.consume(DropboxContracts2.Team.GetInfo.route) }
        }
    }
#endif
