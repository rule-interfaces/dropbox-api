public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team.TeamFolder {
    public struct SpaceLimit: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team.TeamFolder {
    public var spaceLimit: Dropbox.Path.Team.TeamFolder.SpaceLimit { .init(contract: contract) }
}

extension Dropbox.Path.Team.TeamFolder.SpaceLimit {
    public func get(teamFolderId: String) async throws(Dropbox.Failure) -> Dropbox.TeamTeamFolderGetSpaceLimitResponse {
        try await self.contract.team.teamFolder.spaceLimit.get(DropboxContracts2.Team.TeamFolder.SpaceLimit.Request.Get(teamFolderId: teamFolderId)).body
    }

    public func set(
        teamFolderId: String,
        capsType: Dropbox.TeamTeamFolderSpaceLimitCapsTypeRequest,
        notificationTarget: Dropbox.TeamTeamFolderSpaceLimitNotificationTargetRequest,
        spaceLimitBytes: UInt64
    ) async throws(Dropbox.Failure) {
        _ = try await self.contract.team.teamFolder.spaceLimit.set(
            DropboxContracts2.Team.TeamFolder.SpaceLimit.Request.Set(teamFolderId: teamFolderId, capsType: capsType, notificationTarget: notificationTarget, spaceLimitBytes: spaceLimitBytes)
        )
    }

    public func getReply(
        teamFolderId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply.GetHeaders, Dropbox.TeamTeamFolderGetSpaceLimitResponse> {
        try await self.contract.team.teamFolder.spaceLimit.get(DropboxContracts2.Team.TeamFolder.SpaceLimit.Request.Get(teamFolderId: teamFolderId))
    }

    public func setReply(
        teamFolderId: String,
        capsType: Dropbox.TeamTeamFolderSpaceLimitCapsTypeRequest,
        notificationTarget: Dropbox.TeamTeamFolderSpaceLimitNotificationTargetRequest,
        spaceLimitBytes: UInt64
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply.SetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.team.teamFolder.spaceLimit.set(
            DropboxContracts2.Team.TeamFolder.SpaceLimit.Request.Set(teamFolderId: teamFolderId, capsType: capsType, notificationTarget: notificationTarget, spaceLimitBytes: spaceLimitBytes)
        )
    }
}
