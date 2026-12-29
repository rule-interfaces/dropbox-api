public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team {
    public struct Members: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var members: Dropbox.Path.Team.Members { .init(contract: contract) }
}

extension Dropbox.Path.Team.Members {
    public func add(newMembers: [Dropbox.TeamMemberAddArg], forceAsync: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.TeamMembersAddLaunch {
        try await self.contract.team.members.add(DropboxContracts2.Team.Members.Request.Add(newMembers: newMembers, forceAsync: forceAsync)).body
    }

    public func addJobStatusGet(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.TeamMembersAddJobStatus {
        try await self.contract.team.members.addJobStatusGet(DropboxContracts2.Team.Members.Request.AddJobStatusGet(asyncJobId: asyncJobId)).body
    }

    public func addJobStatusGetV2(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.TeamMembersAddJobStatusV2Result {
        try await self.contract.team.members.addJobStatusGetV2(DropboxContracts2.Team.Members.Request.AddJobStatusGetV2(asyncJobId: asyncJobId)).body
    }

    public func addV2(newMembers: [Dropbox.TeamMemberAddV2Arg], forceAsync: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.TeamMembersAddLaunchV2Result {
        try await self.contract.team.members.addV2(DropboxContracts2.Team.Members.Request.AddV2(newMembers: newMembers, forceAsync: forceAsync)).body
    }

    public func deleteFormerMemberFiles(user: Dropbox.TeamUserSelectorArg) async throws(Dropbox.Failure) {
        _ = try await self.contract.team.members.deleteFormerMemberFiles(DropboxContracts2.Team.Members.Request.DeleteFormerMemberFiles(user: user))
    }

    public func deleteProfilePhoto(user: Dropbox.TeamUserSelectorArg) async throws(Dropbox.Failure) -> Dropbox.TeamTeamMemberInfo {
        try await self.contract.team.members.deleteProfilePhoto(DropboxContracts2.Team.Members.Request.DeleteProfilePhoto(user: user)).body
    }

    public func deleteProfilePhotoV2(user: Dropbox.TeamUserSelectorArg) async throws(Dropbox.Failure) -> Dropbox.TeamTeamMemberInfoV2Result {
        try await self.contract.team.members.deleteProfilePhotoV2(DropboxContracts2.Team.Members.Request.DeleteProfilePhotoV2(user: user)).body
    }

    public func getAvailableTeamMemberRoles() async throws(Dropbox.Failure) -> Dropbox.TeamMembersGetAvailableTeamMemberRolesResult {
        try await self.contract.team.members.getAvailableTeamMemberRoles().body
    }

    public func getInfo(members: [Dropbox.TeamUserSelectorArg]) async throws(Dropbox.Failure) -> [Dropbox.TeamMembersGetInfoItem] {
        try await self.contract.team.members.getInfo(DropboxContracts2.Team.Members.Request.GetInfo(members: members)).body
    }

    public func getInfoV2(members: [Dropbox.TeamUserSelectorArg]) async throws(Dropbox.Failure) -> Dropbox.TeamMembersGetInfoV2Result {
        try await self.contract.team.members.getInfoV2(DropboxContracts2.Team.Members.Request.GetInfoV2(members: members)).body
    }

    public func list(_ request: Dropbox.TeamMembersListArg) async throws(Dropbox.Failure) -> Dropbox.TeamMembersListResult { try await self.contract.team.members.list(request).body }

    public func listContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.TeamMembersListResult {
        try await self.contract.team.members.listContinue(DropboxContracts2.Team.Members.Request.ListContinue(cursor: cursor)).body
    }

    public func listContinueV2(cursor: String) async throws(Dropbox.Failure) -> Dropbox.TeamMembersListV2Result {
        try await self.contract.team.members.listContinueV2(DropboxContracts2.Team.Members.Request.ListContinueV2(cursor: cursor)).body
    }

    public func listV2(_ request: Dropbox.TeamMembersListArg) async throws(Dropbox.Failure) -> Dropbox.TeamMembersListV2Result { try await self.contract.team.members.listV2(request).body }

    public func moveFormerMemberFiles(
        user: Dropbox.TeamUserSelectorArg,
        transferAdminId: Dropbox.TeamUserSelectorArg,
        transferDestId: Dropbox.TeamUserSelectorArg
    ) async throws(Dropbox.Failure) -> Dropbox.AsyncCommonLaunchEmptyResult {
        try await self.contract.team.members.moveFormerMemberFiles(
            DropboxContracts2.Team.Members.Request.MoveFormerMemberFiles(user: user, transferAdminId: transferAdminId, transferDestId: transferDestId)
        ).body
    }

    public func moveFormerMemberFilesJobStatusCheck(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.AsyncCommonPollEmptyResult {
        try await self.contract.team.members.moveFormerMemberFilesJobStatusCheck(DropboxContracts2.Team.Members.Request.MoveFormerMemberFilesJobStatusCheck(asyncJobId: asyncJobId)).body
    }

    public func recover(user: Dropbox.TeamUserSelectorArg) async throws(Dropbox.Failure) {
        _ = try await self.contract.team.members.recover(DropboxContracts2.Team.Members.Request.Recover(user: user))
    }

    public func remove(
        user: Dropbox.TeamUserSelectorArg,
        wipeData: Bool? = nil,
        keepAccount: Bool? = nil,
        permanentlyDeleteFiles: Bool? = nil,
        retainTeamShares: Bool? = nil,
        transferAdminId: Dropbox.TeamUserSelectorArg? = nil,
        transferDestId: Dropbox.TeamUserSelectorArg? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.AsyncCommonLaunchEmptyResult {
        try await self.contract.team.members.remove(
            DropboxContracts2.Team.Members.Request.Remove(
                user: user,
                wipeData: wipeData,
                keepAccount: keepAccount,
                permanentlyDeleteFiles: permanentlyDeleteFiles,
                retainTeamShares: retainTeamShares,
                transferAdminId: transferAdminId,
                transferDestId: transferDestId
            )
        ).body
    }

    public func removeJobStatusGet(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.AsyncCommonPollEmptyResult {
        try await self.contract.team.members.removeJobStatusGet(DropboxContracts2.Team.Members.Request.RemoveJobStatusGet(asyncJobId: asyncJobId)).body
    }

    public func sendWelcomeEmail(_ request: Dropbox.TeamUserSelectorArg) async throws(Dropbox.Failure) { _ = try await self.contract.team.members.sendWelcomeEmail(request) }

    public func setAdminPermissions(newRole: Dropbox.TeamAdminTier, user: Dropbox.TeamUserSelectorArg) async throws(Dropbox.Failure) -> Dropbox.TeamMembersSetPermissionsResult {
        try await self.contract.team.members.setAdminPermissions(DropboxContracts2.Team.Members.Request.SetAdminPermissions(newRole: newRole, user: user)).body
    }

    public func setAdminPermissionsV2(user: Dropbox.TeamUserSelectorArg, newRoles: [String]? = nil) async throws(Dropbox.Failure) -> Dropbox.TeamMembersSetPermissions2Result {
        try await self.contract.team.members.setAdminPermissionsV2(DropboxContracts2.Team.Members.Request.SetAdminPermissionsV2(user: user, newRoles: newRoles)).body
    }

    public func setProfile(
        user: Dropbox.TeamUserSelectorArg,
        newEmail: String? = nil,
        newExternalId: String? = nil,
        newGivenName: String? = nil,
        newIsDirectoryRestricted: Bool? = nil,
        newPersistentId: String? = nil,
        newSurname: String? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.TeamTeamMemberInfo {
        try await self.contract.team.members.setProfile(
            DropboxContracts2.Team.Members.Request.SetProfile(
                user: user,
                newEmail: newEmail,
                newExternalId: newExternalId,
                newGivenName: newGivenName,
                newIsDirectoryRestricted: newIsDirectoryRestricted,
                newPersistentId: newPersistentId,
                newSurname: newSurname
            )
        ).body
    }

    public func setProfilePhoto(photo: Dropbox.AccountPhotoSourceArgBase64Data, user: Dropbox.TeamUserSelectorArg) async throws(Dropbox.Failure) -> Dropbox.TeamTeamMemberInfo {
        try await self.contract.team.members.setProfilePhoto(DropboxContracts2.Team.Members.Request.SetProfilePhoto(photo: photo, user: user)).body
    }

    public func setProfilePhotoV2(photo: Dropbox.AccountPhotoSourceArgBase64Data, user: Dropbox.TeamUserSelectorArg) async throws(Dropbox.Failure) -> Dropbox.TeamTeamMemberInfoV2Result {
        try await self.contract.team.members.setProfilePhotoV2(DropboxContracts2.Team.Members.Request.SetProfilePhotoV2(photo: photo, user: user)).body
    }

    public func setProfileV2(
        user: Dropbox.TeamUserSelectorArg,
        newEmail: String? = nil,
        newExternalId: String? = nil,
        newGivenName: String? = nil,
        newIsDirectoryRestricted: Bool? = nil,
        newPersistentId: String? = nil,
        newSurname: String? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.TeamTeamMemberInfoV2Result {
        try await self.contract.team.members.setProfileV2(
            DropboxContracts2.Team.Members.Request.SetProfileV2(
                user: user,
                newEmail: newEmail,
                newExternalId: newExternalId,
                newGivenName: newGivenName,
                newIsDirectoryRestricted: newIsDirectoryRestricted,
                newPersistentId: newPersistentId,
                newSurname: newSurname
            )
        ).body
    }

    public func suspend(user: Dropbox.TeamUserSelectorArg, wipeData: Bool? = nil) async throws(Dropbox.Failure) {
        _ = try await self.contract.team.members.suspend(DropboxContracts2.Team.Members.Request.Suspend(user: user, wipeData: wipeData))
    }

    public func suspendBatch(members: [Dropbox.MembersPageMembersSuspendBatchTarget]) async throws(Dropbox.Failure) -> Dropbox.AsyncCommonLaunchResultBaseAsyncJobId {
        try await self.contract.team.members.suspendBatch(DropboxContracts2.Team.Members.Request.SuspendBatch(members: members)).body
    }

    public func suspendBatchJobStatusCheck(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.MembersPageMembersSuspendBatchJobStatus {
        try await self.contract.team.members.suspendBatchJobStatusCheck(DropboxContracts2.Team.Members.Request.SuspendBatchJobStatusCheck(asyncJobId: asyncJobId)).body
    }

    public func unsuspend(user: Dropbox.TeamUserSelectorArg) async throws(Dropbox.Failure) {
        _ = try await self.contract.team.members.unsuspend(DropboxContracts2.Team.Members.Request.Unsuspend(user: user))
    }

    public func addReply(
        newMembers: [Dropbox.TeamMemberAddArg],
        forceAsync: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.AddHeaders, Dropbox.TeamMembersAddLaunch> {
        try await self.contract.team.members.add(DropboxContracts2.Team.Members.Request.Add(newMembers: newMembers, forceAsync: forceAsync))
    }

    public func addJobStatusGetReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.AddJobStatusGetHeaders, Dropbox.TeamMembersAddJobStatus> {
        try await self.contract.team.members.addJobStatusGet(DropboxContracts2.Team.Members.Request.AddJobStatusGet(asyncJobId: asyncJobId))
    }

    public func addJobStatusGetV2Reply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.AddJobStatusGetV2Headers, Dropbox.TeamMembersAddJobStatusV2Result> {
        try await self.contract.team.members.addJobStatusGetV2(DropboxContracts2.Team.Members.Request.AddJobStatusGetV2(asyncJobId: asyncJobId))
    }

    public func addV2Reply(
        newMembers: [Dropbox.TeamMemberAddV2Arg],
        forceAsync: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.AddV2Headers, Dropbox.TeamMembersAddLaunchV2Result> {
        try await self.contract.team.members.addV2(DropboxContracts2.Team.Members.Request.AddV2(newMembers: newMembers, forceAsync: forceAsync))
    }

    public func deleteFormerMemberFilesReply(
        user: Dropbox.TeamUserSelectorArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.DeleteFormerMemberFilesHeaders, HTTP.Reply.Nothing> {
        try await self.contract.team.members.deleteFormerMemberFiles(DropboxContracts2.Team.Members.Request.DeleteFormerMemberFiles(user: user))
    }

    public func deleteProfilePhotoReply(
        user: Dropbox.TeamUserSelectorArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.DeleteProfilePhotoHeaders, Dropbox.TeamTeamMemberInfo> {
        try await self.contract.team.members.deleteProfilePhoto(DropboxContracts2.Team.Members.Request.DeleteProfilePhoto(user: user))
    }

    public func deleteProfilePhotoV2Reply(
        user: Dropbox.TeamUserSelectorArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.DeleteProfilePhotoV2Headers, Dropbox.TeamTeamMemberInfoV2Result> {
        try await self.contract.team.members.deleteProfilePhotoV2(DropboxContracts2.Team.Members.Request.DeleteProfilePhotoV2(user: user))
    }

    public func getAvailableTeamMemberRolesReply() async throws(Dropbox.Failure)
        -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.GetAvailableTeamMemberRolesHeaders, Dropbox.TeamMembersGetAvailableTeamMemberRolesResult>
    {
        try await self.contract.team.members.getAvailableTeamMemberRoles()
    }

    public func getInfoReply(
        members: [Dropbox.TeamUserSelectorArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.GetInfoHeaders, [Dropbox.TeamMembersGetInfoItem]> {
        try await self.contract.team.members.getInfo(DropboxContracts2.Team.Members.Request.GetInfo(members: members))
    }

    public func getInfoV2Reply(
        members: [Dropbox.TeamUserSelectorArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.GetInfoV2Headers, Dropbox.TeamMembersGetInfoV2Result> {
        try await self.contract.team.members.getInfoV2(DropboxContracts2.Team.Members.Request.GetInfoV2(members: members))
    }

    public func listReply(_ request: Dropbox.TeamMembersListArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.ListHeaders, Dropbox.TeamMembersListResult> {
        try await self.contract.team.members.list(request)
    }

    public func listContinueReply(cursor: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.ListContinueHeaders, Dropbox.TeamMembersListResult> {
        try await self.contract.team.members.listContinue(DropboxContracts2.Team.Members.Request.ListContinue(cursor: cursor))
    }

    public func listContinueV2Reply(cursor: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.ListContinueV2Headers, Dropbox.TeamMembersListV2Result> {
        try await self.contract.team.members.listContinueV2(DropboxContracts2.Team.Members.Request.ListContinueV2(cursor: cursor))
    }

    public func listV2Reply(
        _ request: Dropbox.TeamMembersListArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.ListV2Headers, Dropbox.TeamMembersListV2Result> {
        try await self.contract.team.members.listV2(request)
    }

    public func moveFormerMemberFilesReply(
        user: Dropbox.TeamUserSelectorArg,
        transferAdminId: Dropbox.TeamUserSelectorArg,
        transferDestId: Dropbox.TeamUserSelectorArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.MoveFormerMemberFilesHeaders, Dropbox.AsyncCommonLaunchEmptyResult> {
        try await self.contract.team.members.moveFormerMemberFiles(
            DropboxContracts2.Team.Members.Request.MoveFormerMemberFiles(user: user, transferAdminId: transferAdminId, transferDestId: transferDestId)
        )
    }

    public func moveFormerMemberFilesJobStatusCheckReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.MoveFormerMemberFilesJobStatusCheckHeaders, Dropbox.AsyncCommonPollEmptyResult> {
        try await self.contract.team.members.moveFormerMemberFilesJobStatusCheck(DropboxContracts2.Team.Members.Request.MoveFormerMemberFilesJobStatusCheck(asyncJobId: asyncJobId))
    }

    public func recoverReply(user: Dropbox.TeamUserSelectorArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.RecoverHeaders, HTTP.Reply.Nothing> {
        try await self.contract.team.members.recover(DropboxContracts2.Team.Members.Request.Recover(user: user))
    }

    public func removeReply(
        user: Dropbox.TeamUserSelectorArg,
        wipeData: Bool? = nil,
        keepAccount: Bool? = nil,
        permanentlyDeleteFiles: Bool? = nil,
        retainTeamShares: Bool? = nil,
        transferAdminId: Dropbox.TeamUserSelectorArg? = nil,
        transferDestId: Dropbox.TeamUserSelectorArg? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.RemoveHeaders, Dropbox.AsyncCommonLaunchEmptyResult> {
        try await self.contract.team.members.remove(
            DropboxContracts2.Team.Members.Request.Remove(
                user: user,
                wipeData: wipeData,
                keepAccount: keepAccount,
                permanentlyDeleteFiles: permanentlyDeleteFiles,
                retainTeamShares: retainTeamShares,
                transferAdminId: transferAdminId,
                transferDestId: transferDestId
            )
        )
    }

    public func removeJobStatusGetReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.RemoveJobStatusGetHeaders, Dropbox.AsyncCommonPollEmptyResult> {
        try await self.contract.team.members.removeJobStatusGet(DropboxContracts2.Team.Members.Request.RemoveJobStatusGet(asyncJobId: asyncJobId))
    }

    public func sendWelcomeEmailReply(
        _ request: Dropbox.TeamUserSelectorArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SendWelcomeEmailHeaders, HTTP.Reply.Nothing> {
        try await self.contract.team.members.sendWelcomeEmail(request)
    }

    public func setAdminPermissionsReply(
        newRole: Dropbox.TeamAdminTier,
        user: Dropbox.TeamUserSelectorArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SetAdminPermissionsHeaders, Dropbox.TeamMembersSetPermissionsResult> {
        try await self.contract.team.members.setAdminPermissions(DropboxContracts2.Team.Members.Request.SetAdminPermissions(newRole: newRole, user: user))
    }

    public func setAdminPermissionsV2Reply(
        user: Dropbox.TeamUserSelectorArg,
        newRoles: [String]? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SetAdminPermissionsV2Headers, Dropbox.TeamMembersSetPermissions2Result> {
        try await self.contract.team.members.setAdminPermissionsV2(DropboxContracts2.Team.Members.Request.SetAdminPermissionsV2(user: user, newRoles: newRoles))
    }

    public func setProfileReply(
        user: Dropbox.TeamUserSelectorArg,
        newEmail: String? = nil,
        newExternalId: String? = nil,
        newGivenName: String? = nil,
        newIsDirectoryRestricted: Bool? = nil,
        newPersistentId: String? = nil,
        newSurname: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SetProfileHeaders, Dropbox.TeamTeamMemberInfo> {
        try await self.contract.team.members.setProfile(
            DropboxContracts2.Team.Members.Request.SetProfile(
                user: user,
                newEmail: newEmail,
                newExternalId: newExternalId,
                newGivenName: newGivenName,
                newIsDirectoryRestricted: newIsDirectoryRestricted,
                newPersistentId: newPersistentId,
                newSurname: newSurname
            )
        )
    }

    public func setProfilePhotoReply(
        photo: Dropbox.AccountPhotoSourceArgBase64Data,
        user: Dropbox.TeamUserSelectorArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SetProfilePhotoHeaders, Dropbox.TeamTeamMemberInfo> {
        try await self.contract.team.members.setProfilePhoto(DropboxContracts2.Team.Members.Request.SetProfilePhoto(photo: photo, user: user))
    }

    public func setProfilePhotoV2Reply(
        photo: Dropbox.AccountPhotoSourceArgBase64Data,
        user: Dropbox.TeamUserSelectorArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SetProfilePhotoV2Headers, Dropbox.TeamTeamMemberInfoV2Result> {
        try await self.contract.team.members.setProfilePhotoV2(DropboxContracts2.Team.Members.Request.SetProfilePhotoV2(photo: photo, user: user))
    }

    public func setProfileV2Reply(
        user: Dropbox.TeamUserSelectorArg,
        newEmail: String? = nil,
        newExternalId: String? = nil,
        newGivenName: String? = nil,
        newIsDirectoryRestricted: Bool? = nil,
        newPersistentId: String? = nil,
        newSurname: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SetProfileV2Headers, Dropbox.TeamTeamMemberInfoV2Result> {
        try await self.contract.team.members.setProfileV2(
            DropboxContracts2.Team.Members.Request.SetProfileV2(
                user: user,
                newEmail: newEmail,
                newExternalId: newExternalId,
                newGivenName: newGivenName,
                newIsDirectoryRestricted: newIsDirectoryRestricted,
                newPersistentId: newPersistentId,
                newSurname: newSurname
            )
        )
    }

    public func suspendReply(
        user: Dropbox.TeamUserSelectorArg,
        wipeData: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SuspendHeaders, HTTP.Reply.Nothing> {
        try await self.contract.team.members.suspend(DropboxContracts2.Team.Members.Request.Suspend(user: user, wipeData: wipeData))
    }

    public func suspendBatchReply(
        members: [Dropbox.MembersPageMembersSuspendBatchTarget]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SuspendBatchHeaders, Dropbox.AsyncCommonLaunchResultBaseAsyncJobId> {
        try await self.contract.team.members.suspendBatch(DropboxContracts2.Team.Members.Request.SuspendBatch(members: members))
    }

    public func suspendBatchJobStatusCheckReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SuspendBatchJobStatusCheckHeaders, Dropbox.MembersPageMembersSuspendBatchJobStatus> {
        try await self.contract.team.members.suspendBatchJobStatusCheck(DropboxContracts2.Team.Members.Request.SuspendBatchJobStatusCheck(asyncJobId: asyncJobId))
    }

    public func unsuspendReply(user: Dropbox.TeamUserSelectorArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.UnsuspendHeaders, HTTP.Reply.Nothing> {
        try await self.contract.team.members.unsuspend(DropboxContracts2.Team.Members.Request.Unsuspend(user: user))
    }
}
