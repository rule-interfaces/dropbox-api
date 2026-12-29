public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_5
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team {
    public struct TeamFolder: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var teamFolder: Dropbox.Path.Team.TeamFolder { .init(contract: contract) }
}

extension Dropbox.Path.Team.TeamFolder {
    public func activate(teamFolderId: String) async throws(Dropbox.Failure) -> Dropbox.TeamTeamFolderMetadata {
        try await self.contract.team.teamFolder.activate(DropboxContracts2.Team.TeamFolder.Request.Activate(teamFolderId: teamFolderId)).body
    }

    public func archive(teamFolderId: String, forceAsyncOff: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.TeamTeamFolderArchiveLaunch {
        try await self.contract.team.teamFolder.archive(DropboxContracts2.Team.TeamFolder.Request.Archive(teamFolderId: teamFolderId, forceAsyncOff: forceAsyncOff)).body
    }

    public func archiveCheck(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.TeamTeamFolderArchiveJobStatus {
        try await self.contract.team.teamFolder.archiveCheck(DropboxContracts2.Team.TeamFolder.Request.ArchiveCheck(asyncJobId: asyncJobId)).body
    }

    public func create(name: String, syncSetting: Dropbox.FilesSyncSettingArg? = nil) async throws(Dropbox.Failure) -> Dropbox.TeamTeamFolderMetadata {
        try await self.contract.team.teamFolder.create(DropboxContracts2.Team.TeamFolder.Request.Create(name: name, syncSetting: syncSetting)).body
    }

    public func getInfo(teamFolderIds: [String]) async throws(Dropbox.Failure) -> [Dropbox.TeamTeamFolderGetInfoItem] {
        try await self.contract.team.teamFolder.getInfo(DropboxContracts2.Team.TeamFolder.Request.GetInfo(teamFolderIds: teamFolderIds)).body
    }

    public func list(_ request: Dropbox.TeamTeamFolderListArg) async throws(Dropbox.Failure) -> Dropbox.TeamTeamFolderListResult { try await self.contract.team.teamFolder.list(request).body }

    public func listContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.TeamTeamFolderListResult {
        try await self.contract.team.teamFolder.listContinue(DropboxContracts2.Team.TeamFolder.Request.ListContinue(cursor: cursor)).body
    }

    public func permanentlyDelete(teamFolderId: String) async throws(Dropbox.Failure) {
        _ = try await self.contract.team.teamFolder.permanentlyDelete(DropboxContracts2.Team.TeamFolder.Request.PermanentlyDelete(teamFolderId: teamFolderId))
    }

    public func rename(teamFolderId: String, name: String) async throws(Dropbox.Failure) -> Dropbox.TeamTeamFolderMetadata {
        try await self.contract.team.teamFolder.rename(DropboxContracts2.Team.TeamFolder.Request.Rename(teamFolderId: teamFolderId, name: name)).body
    }

    public func restore(teamFolderId: String) async throws(Dropbox.Failure) -> Dropbox.TeamTeamFolderMetadata {
        try await self.contract.team.teamFolder.restore(DropboxContracts2.Team.TeamFolder.Request.Restore(teamFolderId: teamFolderId)).body
    }

    public func updateSyncSettings(
        teamFolderId: String,
        contentSyncSettings: [Dropbox.FilesContentSyncSettingArg]? = nil,
        syncSetting: Dropbox.FilesSyncSettingArg? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.TeamTeamFolderMetadata {
        try await self.contract.team.teamFolder.updateSyncSettings(
            DropboxContracts2.Team.TeamFolder.Request.UpdateSyncSettings(teamFolderId: teamFolderId, contentSyncSettings: contentSyncSettings, syncSetting: syncSetting)
        ).body
    }

    public func activateReply(teamFolderId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.ActivateHeaders, Dropbox.TeamTeamFolderMetadata> {
        try await self.contract.team.teamFolder.activate(DropboxContracts2.Team.TeamFolder.Request.Activate(teamFolderId: teamFolderId))
    }

    public func archiveReply(
        teamFolderId: String,
        forceAsyncOff: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.ArchiveHeaders, Dropbox.TeamTeamFolderArchiveLaunch> {
        try await self.contract.team.teamFolder.archive(DropboxContracts2.Team.TeamFolder.Request.Archive(teamFolderId: teamFolderId, forceAsyncOff: forceAsyncOff))
    }

    public func archiveCheckReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.ArchiveCheckHeaders, Dropbox.TeamTeamFolderArchiveJobStatus> {
        try await self.contract.team.teamFolder.archiveCheck(DropboxContracts2.Team.TeamFolder.Request.ArchiveCheck(asyncJobId: asyncJobId))
    }

    public func createReply(
        name: String,
        syncSetting: Dropbox.FilesSyncSettingArg? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.CreateHeaders, Dropbox.TeamTeamFolderMetadata> {
        try await self.contract.team.teamFolder.create(DropboxContracts2.Team.TeamFolder.Request.Create(name: name, syncSetting: syncSetting))
    }

    public func getInfoReply(teamFolderIds: [String]) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.GetInfoHeaders, [Dropbox.TeamTeamFolderGetInfoItem]> {
        try await self.contract.team.teamFolder.getInfo(DropboxContracts2.Team.TeamFolder.Request.GetInfo(teamFolderIds: teamFolderIds))
    }

    public func listReply(
        _ request: Dropbox.TeamTeamFolderListArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.ListHeaders, Dropbox.TeamTeamFolderListResult> {
        try await self.contract.team.teamFolder.list(request)
    }

    public func listContinueReply(cursor: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.ListContinueHeaders, Dropbox.TeamTeamFolderListResult> {
        try await self.contract.team.teamFolder.listContinue(DropboxContracts2.Team.TeamFolder.Request.ListContinue(cursor: cursor))
    }

    public func permanentlyDeleteReply(teamFolderId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.PermanentlyDeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.team.teamFolder.permanentlyDelete(DropboxContracts2.Team.TeamFolder.Request.PermanentlyDelete(teamFolderId: teamFolderId))
    }

    public func renameReply(
        teamFolderId: String,
        name: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.RenameHeaders, Dropbox.TeamTeamFolderMetadata> {
        try await self.contract.team.teamFolder.rename(DropboxContracts2.Team.TeamFolder.Request.Rename(teamFolderId: teamFolderId, name: name))
    }

    public func restoreReply(teamFolderId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.RestoreHeaders, Dropbox.TeamTeamFolderMetadata> {
        try await self.contract.team.teamFolder.restore(DropboxContracts2.Team.TeamFolder.Request.Restore(teamFolderId: teamFolderId))
    }

    public func updateSyncSettingsReply(
        teamFolderId: String,
        contentSyncSettings: [Dropbox.FilesContentSyncSettingArg]? = nil,
        syncSetting: Dropbox.FilesSyncSettingArg? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.UpdateSyncSettingsHeaders, Dropbox.TeamTeamFolderMetadata> {
        try await self.contract.team.teamFolder.updateSyncSettings(
            DropboxContracts2.Team.TeamFolder.Request.UpdateSyncSettings(teamFolderId: teamFolderId, contentSyncSettings: contentSyncSettings, syncSetting: syncSetting)
        )
    }
}
