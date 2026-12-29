public import Byte
public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Dropbox.Path {
    public struct Sharing: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var sharing: Dropbox.Path.Sharing { .init(contract: contract) }
}

extension Dropbox.Path.Sharing {
    public func addFileMember(
        file: String,
        members: [Dropbox.SharingMemberSelectorRequest],
        accessLevel: Dropbox.SharingAccessLevelRequest? = nil,
        addMessageAsComment: Bool? = nil,
        customMessage: String? = nil,
        quiet: Bool? = nil
    ) async throws(Dropbox.Failure) -> [Dropbox.SharingFileMemberActionResult] {
        try await self.contract.sharing.addFileMember(
            DropboxContracts2.Sharing.Request.AddFileMember(
                file: file,
                members: members,
                accessLevel: accessLevel,
                addMessageAsComment: addMessageAsComment,
                customMessage: customMessage,
                quiet: quiet
            )
        ).body
    }

    public func addFolderMember(members: [Dropbox.SharingAddMember], sharedFolderId: String, customMessage: String? = nil, quiet: Bool? = nil) async throws(Dropbox.Failure) {
        _ = try await self.contract.sharing.addFolderMember(
            DropboxContracts2.Sharing.Request.AddFolderMember(members: members, sharedFolderId: sharedFolderId, customMessage: customMessage, quiet: quiet)
        )
    }

    public func checkJobStatus(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.SharingJobStatus {
        try await self.contract.sharing.checkJobStatus(DropboxContracts2.Sharing.Request.CheckJobStatus(asyncJobId: asyncJobId)).body
    }

    public func checkRemoveMemberJobStatus(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.SharingRemoveMemberJobStatus {
        try await self.contract.sharing.checkRemoveMemberJobStatus(DropboxContracts2.Sharing.Request.CheckRemoveMemberJobStatus(asyncJobId: asyncJobId)).body
    }

    public func checkShareJobStatus(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.SharingShareFolderJobStatus {
        try await self.contract.sharing.checkShareJobStatus(DropboxContracts2.Sharing.Request.CheckShareJobStatus(asyncJobId: asyncJobId)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createSharedLink(path: String, pendingUpload: Dropbox.SharingPendingUploadMode? = nil, shortUrl: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.SharingPathLinkMetadata {
        try await self.contract.sharing.createSharedLink(DropboxContracts2.Sharing.Request.CreateSharedLink(path: path, pendingUpload: pendingUpload, shortUrl: shortUrl)).body
    }

    public func createSharedLinkWithSettings(path: String, settings: Dropbox.SharingSharedLinkSettings? = nil) async throws(Dropbox.Failure) -> Dropbox.SharingSharedLinkMetadata {
        try await self.contract.sharing.createSharedLinkWithSettings(DropboxContracts2.Sharing.Request.CreateSharedLinkWithSettings(path: path, settings: settings)).body
    }

    public func getFileMetadata(file: String, actions: [Dropbox.SharingFileActionRequest]? = nil) async throws(Dropbox.Failure) -> Dropbox.SharingSharedFileMetadata {
        try await self.contract.sharing.getFileMetadata(DropboxContracts2.Sharing.Request.GetFileMetadata(file: file, actions: actions)).body
    }

    public func getFileMetadataBatch(files: [String], actions: [Dropbox.SharingFileActionRequest]? = nil) async throws(Dropbox.Failure) -> [Dropbox.SharingGetFileMetadataBatchResult] {
        try await self.contract.sharing.getFileMetadataBatch(DropboxContracts2.Sharing.Request.GetFileMetadataBatch(files: files, actions: actions)).body
    }

    public func getFolderMetadata(sharedFolderId: String, actions: [Dropbox.SharingFolderActionRequest]? = nil) async throws(Dropbox.Failure) -> Dropbox.SharingSharedFolderMetadata {
        try await self.contract.sharing.getFolderMetadata(DropboxContracts2.Sharing.Request.GetFolderMetadata(sharedFolderId: sharedFolderId, actions: actions)).body
    }

    public func getSharedLinkFile(argument: Dropbox.SharingGetSharedLinkFileArg) async throws(Dropbox.Failure) -> [Byte] {
        try await self.contract.sharing.getSharedLinkFile(DropboxContracts2.Sharing.Request.GetSharedLinkFileHeaders(argument: argument)).body
    }

    public func getSharedLinkMetadata(url: String, linkPassword: String? = nil, path: String? = nil) async throws(Dropbox.Failure) -> Dropbox.SharingSharedLinkMetadata {
        try await self.contract.sharing.getSharedLinkMetadata(DropboxContracts2.Sharing.Request.GetSharedLinkMetadata(url: url, linkPassword: linkPassword, path: path)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getSharedLinks(_ request: Dropbox.SharingGetSharedLinksArg) async throws(Dropbox.Failure) -> Dropbox.SharingGetSharedLinksResult {
        try await self.contract.sharing.getSharedLinks(request).body
    }

    public func listFileMembers(
        file: String,
        actions: [Dropbox.SharingMemberActionRequest]? = nil,
        includeInherited: Bool? = nil,
        limit: UInt32? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.SharingSharedFileMembers {
        try await self.contract.sharing.listFileMembers(DropboxContracts2.Sharing.Request.ListFileMembers(file: file, actions: actions, includeInherited: includeInherited, limit: limit)).body
    }

    public func listFileMembersBatch(files: [String], limit: UInt32? = nil) async throws(Dropbox.Failure) -> [Dropbox.SharingListFileMembersBatchResult] {
        try await self.contract.sharing.listFileMembersBatch(DropboxContracts2.Sharing.Request.ListFileMembersBatch(files: files, limit: limit)).body
    }

    public func listFileMembersContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.SharingSharedFileMembers {
        try await self.contract.sharing.listFileMembersContinue(DropboxContracts2.Sharing.Request.ListFileMembersContinue(cursor: cursor)).body
    }

    public func listFolderMembers(
        sharedFolderId: String,
        actions: [Dropbox.SharingMemberActionRequest]? = nil,
        limit: UInt32? = nil,
        path: String? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.SharingSharedFolderMembers {
        try await self.contract.sharing.listFolderMembers(DropboxContracts2.Sharing.Request.ListFolderMembers(sharedFolderId: sharedFolderId, actions: actions, limit: limit, path: path)).body
    }

    public func listFolderMembersContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.SharingSharedFolderMembers {
        try await self.contract.sharing.listFolderMembersContinue(DropboxContracts2.Sharing.Request.ListFolderMembersContinue(cursor: cursor)).body
    }

    public func listFolders(_ request: Dropbox.SharingListFoldersArgs) async throws(Dropbox.Failure) -> Dropbox.SharingListFoldersResult { try await self.contract.sharing.listFolders(request).body }

    public func listFoldersContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.SharingListFoldersResult {
        try await self.contract.sharing.listFoldersContinue(DropboxContracts2.Sharing.Request.ListFoldersContinue(cursor: cursor)).body
    }

    public func listMountableFolders(_ request: Dropbox.SharingListFoldersArgs) async throws(Dropbox.Failure) -> Dropbox.SharingListFoldersResult {
        try await self.contract.sharing.listMountableFolders(request).body
    }

    public func listMountableFoldersContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.SharingListFoldersResult {
        try await self.contract.sharing.listMountableFoldersContinue(DropboxContracts2.Sharing.Request.ListMountableFoldersContinue(cursor: cursor)).body
    }

    public func listReceivedFiles(_ request: Dropbox.SharingListFilesArg) async throws(Dropbox.Failure) -> Dropbox.SharingListFilesResult {
        try await self.contract.sharing.listReceivedFiles(request).body
    }

    public func listReceivedFilesContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.SharingListFilesResult {
        try await self.contract.sharing.listReceivedFilesContinue(DropboxContracts2.Sharing.Request.ListReceivedFilesContinue(cursor: cursor)).body
    }

    public func listSharedLinks(_ request: Dropbox.SharingListSharedLinksArg) async throws(Dropbox.Failure) -> Dropbox.SharingListSharedLinksResult {
        try await self.contract.sharing.listSharedLinks(request).body
    }

    public func modifySharedLinkSettings(settings: Dropbox.SharingSharedLinkSettings, url: String, removeExpiration: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.SharingSharedLinkMetadata {
        try await self.contract.sharing.modifySharedLinkSettings(DropboxContracts2.Sharing.Request.ModifySharedLinkSettings(settings: settings, url: url, removeExpiration: removeExpiration)).body
    }

    public func mountFolder(sharedFolderId: String) async throws(Dropbox.Failure) -> Dropbox.SharingSharedFolderMetadata {
        try await self.contract.sharing.mountFolder(DropboxContracts2.Sharing.Request.MountFolder(sharedFolderId: sharedFolderId)).body
    }

    public func relinquishAccess(fileId: String) async throws(Dropbox.Failure) -> JSON {
        try await self.contract.sharing.relinquishAccess(DropboxContracts2.Sharing.Request.RelinquishAccess(fileId: fileId)).body
    }

    public func relinquishFileMembership(file: String) async throws(Dropbox.Failure) {
        _ = try await self.contract.sharing.relinquishFileMembership(DropboxContracts2.Sharing.Request.RelinquishFileMembership(file: file))
    }

    public func relinquishFolderMembership(sharedFolderId: String, leaveACopy: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.AsyncCommonLaunchEmptyResult {
        try await self.contract.sharing.relinquishFolderMembership(DropboxContracts2.Sharing.Request.RelinquishFolderMembership(sharedFolderId: sharedFolderId, leaveACopy: leaveACopy)).body
    }

    public func removeFileMember2(file: String, member: Dropbox.SharingMemberSelectorRequest) async throws(Dropbox.Failure) -> Dropbox.SharingFileMemberRemoveActionResult {
        try await self.contract.sharing.removeFileMember2(DropboxContracts2.Sharing.Request.RemoveFileMember2(file: file, member: member)).body
    }

    public func removeFolderMember(
        leaveACopy: Bool,
        member: Dropbox.SharingMemberSelectorRequest,
        sharedFolderId: String
    ) async throws(Dropbox.Failure) -> Dropbox.AsyncCommonLaunchResultBaseAsyncJobId {
        try await self.contract.sharing.removeFolderMember(DropboxContracts2.Sharing.Request.RemoveFolderMember(leaveACopy: leaveACopy, member: member, sharedFolderId: sharedFolderId)).body
    }

    public func revokeSharedLink(url: String) async throws(Dropbox.Failure) { _ = try await self.contract.sharing.revokeSharedLink(DropboxContracts2.Sharing.Request.RevokeSharedLink(url: url)) }

    public func setAccessInheritance(sharedFolderId: String, accessInheritance: Dropbox.SharingAccessInheritanceRequest? = nil) async throws(Dropbox.Failure) -> Dropbox.SharingShareFolderLaunch {
        try await self.contract.sharing.setAccessInheritance(DropboxContracts2.Sharing.Request.SetAccessInheritance(sharedFolderId: sharedFolderId, accessInheritance: accessInheritance)).body
    }

    public func shareFolder(
        path: String,
        accessInheritance: Dropbox.SharingAccessInheritanceRequest? = nil,
        aclUpdatePolicy: Dropbox.SharingAclUpdatePolicyRequest? = nil,
        forceAsync: Bool? = nil,
        memberPolicy: Dropbox.SharingMemberPolicyRequest? = nil,
        sharedLinkPolicy: Dropbox.SharingSharedLinkPolicyRequest? = nil,
        viewerInfoPolicy: Dropbox.SharingViewerInfoPolicyRequest? = nil,
        actions: [Dropbox.SharingFolderActionRequest]? = nil,
        linkSettings: Dropbox.SharingLinkSettings? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.SharingShareFolderLaunch {
        try await self.contract.sharing.shareFolder(
            DropboxContracts2.Sharing.Request.ShareFolder(
                path: path,
                accessInheritance: accessInheritance,
                aclUpdatePolicy: aclUpdatePolicy,
                forceAsync: forceAsync,
                memberPolicy: memberPolicy,
                sharedLinkPolicy: sharedLinkPolicy,
                viewerInfoPolicy: viewerInfoPolicy,
                actions: actions,
                linkSettings: linkSettings
            )
        ).body
    }

    public func transferFolder(sharedFolderId: String, toDropboxId: String) async throws(Dropbox.Failure) {
        _ = try await self.contract.sharing.transferFolder(DropboxContracts2.Sharing.Request.TransferFolder(sharedFolderId: sharedFolderId, toDropboxId: toDropboxId))
    }

    public func unmountFolder(sharedFolderId: String) async throws(Dropbox.Failure) {
        _ = try await self.contract.sharing.unmountFolder(DropboxContracts2.Sharing.Request.UnmountFolder(sharedFolderId: sharedFolderId))
    }

    public func unshareFile(file: String) async throws(Dropbox.Failure) { _ = try await self.contract.sharing.unshareFile(DropboxContracts2.Sharing.Request.UnshareFile(file: file)) }

    public func unshareFolder(sharedFolderId: String, leaveACopy: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.AsyncCommonLaunchEmptyResult {
        try await self.contract.sharing.unshareFolder(DropboxContracts2.Sharing.Request.UnshareFolder(sharedFolderId: sharedFolderId, leaveACopy: leaveACopy)).body
    }

    public func updateFileMember(
        accessLevel: Dropbox.SharingAccessLevelRequest,
        file: String,
        member: Dropbox.SharingMemberSelectorRequest
    ) async throws(Dropbox.Failure) -> Dropbox.SharingMemberAccessLevelResult {
        try await self.contract.sharing.updateFileMember(DropboxContracts2.Sharing.Request.UpdateFileMember(accessLevel: accessLevel, file: file, member: member)).body
    }

    public func updateFilePolicy(
        file: String,
        actions: [Dropbox.SharingFileActionRequest]? = nil,
        linkSettings: Dropbox.SharingLinkSettings? = nil,
        viewerInfoPolicy: Dropbox.SharingViewerInfoPolicyRequest? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.SharingSharedFileMetadata {
        try await self.contract.sharing.updateFilePolicy(
            DropboxContracts2.Sharing.Request.UpdateFilePolicy(file: file, actions: actions, linkSettings: linkSettings, viewerInfoPolicy: viewerInfoPolicy)
        ).body
    }

    public func updateFolderMember(
        accessLevel: Dropbox.SharingAccessLevelRequest,
        member: Dropbox.SharingMemberSelectorRequest,
        sharedFolderId: String
    ) async throws(Dropbox.Failure) -> Dropbox.SharingMemberAccessLevelResult {
        try await self.contract.sharing.updateFolderMember(DropboxContracts2.Sharing.Request.UpdateFolderMember(accessLevel: accessLevel, member: member, sharedFolderId: sharedFolderId)).body
    }

    public func updateFolderPolicy(
        sharedFolderId: String,
        aclUpdatePolicy: Dropbox.SharingAclUpdatePolicyRequest? = nil,
        actions: [Dropbox.SharingFolderActionRequest]? = nil,
        linkSettings: Dropbox.SharingLinkSettings? = nil,
        memberPolicy: Dropbox.SharingMemberPolicyRequest? = nil,
        sharedLinkPolicy: Dropbox.SharingSharedLinkPolicyRequest? = nil,
        viewerInfoPolicy: Dropbox.SharingViewerInfoPolicyRequest? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.SharingSharedFolderMetadata {
        try await self.contract.sharing.updateFolderPolicy(
            DropboxContracts2.Sharing.Request.UpdateFolderPolicy(
                sharedFolderId: sharedFolderId,
                aclUpdatePolicy: aclUpdatePolicy,
                actions: actions,
                linkSettings: linkSettings,
                memberPolicy: memberPolicy,
                sharedLinkPolicy: sharedLinkPolicy,
                viewerInfoPolicy: viewerInfoPolicy
            )
        ).body
    }

    public func addFileMemberReply(
        file: String,
        members: [Dropbox.SharingMemberSelectorRequest],
        accessLevel: Dropbox.SharingAccessLevelRequest? = nil,
        addMessageAsComment: Bool? = nil,
        customMessage: String? = nil,
        quiet: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.AddFileMemberHeaders, [Dropbox.SharingFileMemberActionResult]> {
        try await self.contract.sharing.addFileMember(
            DropboxContracts2.Sharing.Request.AddFileMember(
                file: file,
                members: members,
                accessLevel: accessLevel,
                addMessageAsComment: addMessageAsComment,
                customMessage: customMessage,
                quiet: quiet
            )
        )
    }

    public func addFolderMemberReply(
        members: [Dropbox.SharingAddMember],
        sharedFolderId: String,
        customMessage: String? = nil,
        quiet: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.AddFolderMemberHeaders, HTTP.Reply.Nothing> {
        try await self.contract.sharing.addFolderMember(DropboxContracts2.Sharing.Request.AddFolderMember(members: members, sharedFolderId: sharedFolderId, customMessage: customMessage, quiet: quiet))
    }

    public func checkJobStatusReply(asyncJobId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.CheckJobStatusHeaders, Dropbox.SharingJobStatus> {
        try await self.contract.sharing.checkJobStatus(DropboxContracts2.Sharing.Request.CheckJobStatus(asyncJobId: asyncJobId))
    }

    public func checkRemoveMemberJobStatusReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.CheckRemoveMemberJobStatusHeaders, Dropbox.SharingRemoveMemberJobStatus> {
        try await self.contract.sharing.checkRemoveMemberJobStatus(DropboxContracts2.Sharing.Request.CheckRemoveMemberJobStatus(asyncJobId: asyncJobId))
    }

    public func checkShareJobStatusReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.CheckShareJobStatusHeaders, Dropbox.SharingShareFolderJobStatus> {
        try await self.contract.sharing.checkShareJobStatus(DropboxContracts2.Sharing.Request.CheckShareJobStatus(asyncJobId: asyncJobId))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createSharedLinkReply(
        path: String,
        pendingUpload: Dropbox.SharingPendingUploadMode? = nil,
        shortUrl: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.CreateSharedLinkHeaders, Dropbox.SharingPathLinkMetadata> {
        try await self.contract.sharing.createSharedLink(DropboxContracts2.Sharing.Request.CreateSharedLink(path: path, pendingUpload: pendingUpload, shortUrl: shortUrl))
    }

    public func createSharedLinkWithSettingsReply(
        path: String,
        settings: Dropbox.SharingSharedLinkSettings? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.CreateSharedLinkWithSettingsHeaders, Dropbox.SharingSharedLinkMetadata> {
        try await self.contract.sharing.createSharedLinkWithSettings(DropboxContracts2.Sharing.Request.CreateSharedLinkWithSettings(path: path, settings: settings))
    }

    public func getFileMetadataReply(
        file: String,
        actions: [Dropbox.SharingFileActionRequest]? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.GetFileMetadataHeaders, Dropbox.SharingSharedFileMetadata> {
        try await self.contract.sharing.getFileMetadata(DropboxContracts2.Sharing.Request.GetFileMetadata(file: file, actions: actions))
    }

    public func getFileMetadataBatchReply(
        files: [String],
        actions: [Dropbox.SharingFileActionRequest]? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.GetFileMetadataBatchHeaders, [Dropbox.SharingGetFileMetadataBatchResult]> {
        try await self.contract.sharing.getFileMetadataBatch(DropboxContracts2.Sharing.Request.GetFileMetadataBatch(files: files, actions: actions))
    }

    public func getFolderMetadataReply(
        sharedFolderId: String,
        actions: [Dropbox.SharingFolderActionRequest]? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.GetFolderMetadataHeaders, Dropbox.SharingSharedFolderMetadata> {
        try await self.contract.sharing.getFolderMetadata(DropboxContracts2.Sharing.Request.GetFolderMetadata(sharedFolderId: sharedFolderId, actions: actions))
    }

    public func getSharedLinkFileReply(
        argument: Dropbox.SharingGetSharedLinkFileArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.GetSharedLinkFileHeaders, [Byte]> {
        try await self.contract.sharing.getSharedLinkFile(DropboxContracts2.Sharing.Request.GetSharedLinkFileHeaders(argument: argument))
    }

    public func getSharedLinkMetadataReply(
        url: String,
        linkPassword: String? = nil,
        path: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.GetSharedLinkMetadataHeaders, Dropbox.SharingSharedLinkMetadata> {
        try await self.contract.sharing.getSharedLinkMetadata(DropboxContracts2.Sharing.Request.GetSharedLinkMetadata(url: url, linkPassword: linkPassword, path: path))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getSharedLinksReply(
        _ request: Dropbox.SharingGetSharedLinksArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.GetSharedLinksHeaders, Dropbox.SharingGetSharedLinksResult> {
        try await self.contract.sharing.getSharedLinks(request)
    }

    public func listFileMembersReply(
        file: String,
        actions: [Dropbox.SharingMemberActionRequest]? = nil,
        includeInherited: Bool? = nil,
        limit: UInt32? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFileMembersHeaders, Dropbox.SharingSharedFileMembers> {
        try await self.contract.sharing.listFileMembers(DropboxContracts2.Sharing.Request.ListFileMembers(file: file, actions: actions, includeInherited: includeInherited, limit: limit))
    }

    public func listFileMembersBatchReply(
        files: [String],
        limit: UInt32? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFileMembersBatchHeaders, [Dropbox.SharingListFileMembersBatchResult]> {
        try await self.contract.sharing.listFileMembersBatch(DropboxContracts2.Sharing.Request.ListFileMembersBatch(files: files, limit: limit))
    }

    public func listFileMembersContinueReply(
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFileMembersContinueHeaders, Dropbox.SharingSharedFileMembers> {
        try await self.contract.sharing.listFileMembersContinue(DropboxContracts2.Sharing.Request.ListFileMembersContinue(cursor: cursor))
    }

    public func listFolderMembersReply(
        sharedFolderId: String,
        actions: [Dropbox.SharingMemberActionRequest]? = nil,
        limit: UInt32? = nil,
        path: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFolderMembersHeaders, Dropbox.SharingSharedFolderMembers> {
        try await self.contract.sharing.listFolderMembers(DropboxContracts2.Sharing.Request.ListFolderMembers(sharedFolderId: sharedFolderId, actions: actions, limit: limit, path: path))
    }

    public func listFolderMembersContinueReply(
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFolderMembersContinueHeaders, Dropbox.SharingSharedFolderMembers> {
        try await self.contract.sharing.listFolderMembersContinue(DropboxContracts2.Sharing.Request.ListFolderMembersContinue(cursor: cursor))
    }

    public func listFoldersReply(
        _ request: Dropbox.SharingListFoldersArgs
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFoldersHeaders, Dropbox.SharingListFoldersResult> {
        try await self.contract.sharing.listFolders(request)
    }

    public func listFoldersContinueReply(
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFoldersContinueHeaders, Dropbox.SharingListFoldersResult> {
        try await self.contract.sharing.listFoldersContinue(DropboxContracts2.Sharing.Request.ListFoldersContinue(cursor: cursor))
    }

    public func listMountableFoldersReply(
        _ request: Dropbox.SharingListFoldersArgs
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListMountableFoldersHeaders, Dropbox.SharingListFoldersResult> {
        try await self.contract.sharing.listMountableFolders(request)
    }

    public func listMountableFoldersContinueReply(
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListMountableFoldersContinueHeaders, Dropbox.SharingListFoldersResult> {
        try await self.contract.sharing.listMountableFoldersContinue(DropboxContracts2.Sharing.Request.ListMountableFoldersContinue(cursor: cursor))
    }

    public func listReceivedFilesReply(
        _ request: Dropbox.SharingListFilesArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListReceivedFilesHeaders, Dropbox.SharingListFilesResult> {
        try await self.contract.sharing.listReceivedFiles(request)
    }

    public func listReceivedFilesContinueReply(
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListReceivedFilesContinueHeaders, Dropbox.SharingListFilesResult> {
        try await self.contract.sharing.listReceivedFilesContinue(DropboxContracts2.Sharing.Request.ListReceivedFilesContinue(cursor: cursor))
    }

    public func listSharedLinksReply(
        _ request: Dropbox.SharingListSharedLinksArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListSharedLinksHeaders, Dropbox.SharingListSharedLinksResult> {
        try await self.contract.sharing.listSharedLinks(request)
    }

    public func modifySharedLinkSettingsReply(
        settings: Dropbox.SharingSharedLinkSettings,
        url: String,
        removeExpiration: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ModifySharedLinkSettingsHeaders, Dropbox.SharingSharedLinkMetadata> {
        try await self.contract.sharing.modifySharedLinkSettings(DropboxContracts2.Sharing.Request.ModifySharedLinkSettings(settings: settings, url: url, removeExpiration: removeExpiration))
    }

    public func mountFolderReply(sharedFolderId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.MountFolderHeaders, Dropbox.SharingSharedFolderMetadata> {
        try await self.contract.sharing.mountFolder(DropboxContracts2.Sharing.Request.MountFolder(sharedFolderId: sharedFolderId))
    }

    public func relinquishAccessReply(fileId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.RelinquishAccessHeaders, JSON> {
        try await self.contract.sharing.relinquishAccess(DropboxContracts2.Sharing.Request.RelinquishAccess(fileId: fileId))
    }

    public func relinquishFileMembershipReply(file: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.RelinquishFileMembershipHeaders, HTTP.Reply.Nothing> {
        try await self.contract.sharing.relinquishFileMembership(DropboxContracts2.Sharing.Request.RelinquishFileMembership(file: file))
    }

    public func relinquishFolderMembershipReply(
        sharedFolderId: String,
        leaveACopy: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.RelinquishFolderMembershipHeaders, Dropbox.AsyncCommonLaunchEmptyResult> {
        try await self.contract.sharing.relinquishFolderMembership(DropboxContracts2.Sharing.Request.RelinquishFolderMembership(sharedFolderId: sharedFolderId, leaveACopy: leaveACopy))
    }

    public func removeFileMember2Reply(
        file: String,
        member: Dropbox.SharingMemberSelectorRequest
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.RemoveFileMember2Headers, Dropbox.SharingFileMemberRemoveActionResult> {
        try await self.contract.sharing.removeFileMember2(DropboxContracts2.Sharing.Request.RemoveFileMember2(file: file, member: member))
    }

    public func removeFolderMemberReply(
        leaveACopy: Bool,
        member: Dropbox.SharingMemberSelectorRequest,
        sharedFolderId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.RemoveFolderMemberHeaders, Dropbox.AsyncCommonLaunchResultBaseAsyncJobId> {
        try await self.contract.sharing.removeFolderMember(DropboxContracts2.Sharing.Request.RemoveFolderMember(leaveACopy: leaveACopy, member: member, sharedFolderId: sharedFolderId))
    }

    public func revokeSharedLinkReply(url: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.RevokeSharedLinkHeaders, HTTP.Reply.Nothing> {
        try await self.contract.sharing.revokeSharedLink(DropboxContracts2.Sharing.Request.RevokeSharedLink(url: url))
    }

    public func setAccessInheritanceReply(
        sharedFolderId: String,
        accessInheritance: Dropbox.SharingAccessInheritanceRequest? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.SetAccessInheritanceHeaders, Dropbox.SharingShareFolderLaunch> {
        try await self.contract.sharing.setAccessInheritance(DropboxContracts2.Sharing.Request.SetAccessInheritance(sharedFolderId: sharedFolderId, accessInheritance: accessInheritance))
    }

    public func shareFolderReply(
        path: String,
        accessInheritance: Dropbox.SharingAccessInheritanceRequest? = nil,
        aclUpdatePolicy: Dropbox.SharingAclUpdatePolicyRequest? = nil,
        forceAsync: Bool? = nil,
        memberPolicy: Dropbox.SharingMemberPolicyRequest? = nil,
        sharedLinkPolicy: Dropbox.SharingSharedLinkPolicyRequest? = nil,
        viewerInfoPolicy: Dropbox.SharingViewerInfoPolicyRequest? = nil,
        actions: [Dropbox.SharingFolderActionRequest]? = nil,
        linkSettings: Dropbox.SharingLinkSettings? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ShareFolderHeaders, Dropbox.SharingShareFolderLaunch> {
        try await self.contract.sharing.shareFolder(
            DropboxContracts2.Sharing.Request.ShareFolder(
                path: path,
                accessInheritance: accessInheritance,
                aclUpdatePolicy: aclUpdatePolicy,
                forceAsync: forceAsync,
                memberPolicy: memberPolicy,
                sharedLinkPolicy: sharedLinkPolicy,
                viewerInfoPolicy: viewerInfoPolicy,
                actions: actions,
                linkSettings: linkSettings
            )
        )
    }

    public func transferFolderReply(
        sharedFolderId: String,
        toDropboxId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.TransferFolderHeaders, HTTP.Reply.Nothing> {
        try await self.contract.sharing.transferFolder(DropboxContracts2.Sharing.Request.TransferFolder(sharedFolderId: sharedFolderId, toDropboxId: toDropboxId))
    }

    public func unmountFolderReply(sharedFolderId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UnmountFolderHeaders, HTTP.Reply.Nothing> {
        try await self.contract.sharing.unmountFolder(DropboxContracts2.Sharing.Request.UnmountFolder(sharedFolderId: sharedFolderId))
    }

    public func unshareFileReply(file: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UnshareFileHeaders, HTTP.Reply.Nothing> {
        try await self.contract.sharing.unshareFile(DropboxContracts2.Sharing.Request.UnshareFile(file: file))
    }

    public func unshareFolderReply(
        sharedFolderId: String,
        leaveACopy: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UnshareFolderHeaders, Dropbox.AsyncCommonLaunchEmptyResult> {
        try await self.contract.sharing.unshareFolder(DropboxContracts2.Sharing.Request.UnshareFolder(sharedFolderId: sharedFolderId, leaveACopy: leaveACopy))
    }

    public func updateFileMemberReply(
        accessLevel: Dropbox.SharingAccessLevelRequest,
        file: String,
        member: Dropbox.SharingMemberSelectorRequest
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UpdateFileMemberHeaders, Dropbox.SharingMemberAccessLevelResult> {
        try await self.contract.sharing.updateFileMember(DropboxContracts2.Sharing.Request.UpdateFileMember(accessLevel: accessLevel, file: file, member: member))
    }

    public func updateFilePolicyReply(
        file: String,
        actions: [Dropbox.SharingFileActionRequest]? = nil,
        linkSettings: Dropbox.SharingLinkSettings? = nil,
        viewerInfoPolicy: Dropbox.SharingViewerInfoPolicyRequest? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UpdateFilePolicyHeaders, Dropbox.SharingSharedFileMetadata> {
        try await self.contract.sharing.updateFilePolicy(
            DropboxContracts2.Sharing.Request.UpdateFilePolicy(file: file, actions: actions, linkSettings: linkSettings, viewerInfoPolicy: viewerInfoPolicy)
        )
    }

    public func updateFolderMemberReply(
        accessLevel: Dropbox.SharingAccessLevelRequest,
        member: Dropbox.SharingMemberSelectorRequest,
        sharedFolderId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UpdateFolderMemberHeaders, Dropbox.SharingMemberAccessLevelResult> {
        try await self.contract.sharing.updateFolderMember(DropboxContracts2.Sharing.Request.UpdateFolderMember(accessLevel: accessLevel, member: member, sharedFolderId: sharedFolderId))
    }

    public func updateFolderPolicyReply(
        sharedFolderId: String,
        aclUpdatePolicy: Dropbox.SharingAclUpdatePolicyRequest? = nil,
        actions: [Dropbox.SharingFolderActionRequest]? = nil,
        linkSettings: Dropbox.SharingLinkSettings? = nil,
        memberPolicy: Dropbox.SharingMemberPolicyRequest? = nil,
        sharedLinkPolicy: Dropbox.SharingSharedLinkPolicyRequest? = nil,
        viewerInfoPolicy: Dropbox.SharingViewerInfoPolicyRequest? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UpdateFolderPolicyHeaders, Dropbox.SharingSharedFolderMetadata> {
        try await self.contract.sharing.updateFolderPolicy(
            DropboxContracts2.Sharing.Request.UpdateFolderPolicy(
                sharedFolderId: sharedFolderId,
                aclUpdatePolicy: aclUpdatePolicy,
                actions: actions,
                linkSettings: linkSettings,
                memberPolicy: memberPolicy,
                sharedLinkPolicy: sharedLinkPolicy,
                viewerInfoPolicy: viewerInfoPolicy
            )
        )
    }
}
