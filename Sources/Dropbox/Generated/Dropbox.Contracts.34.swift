public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team {
    public struct LinkedApps: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var linkedApps: Dropbox.Path.Team.LinkedApps { .init(contract: contract) }
}

extension Dropbox.Path.Team.LinkedApps {
    public func listMemberLinkedApps(teamMemberId: String) async throws(Dropbox.Failure) -> Dropbox.TeamListMemberAppsResult {
        try await self.contract.team.linkedApps.listMemberLinkedApps(DropboxContracts2.Team.LinkedApps.Request.ListMemberLinkedApps(teamMemberId: teamMemberId)).body
    }

    public func listMembersLinkedApps(_ request: Dropbox.TeamListMembersAppsArg) async throws(Dropbox.Failure) -> Dropbox.TeamListMembersAppsResult {
        try await self.contract.team.linkedApps.listMembersLinkedApps(request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listTeamLinkedApps(_ request: Dropbox.TeamListTeamAppsArg) async throws(Dropbox.Failure) -> Dropbox.TeamListTeamAppsResult {
        try await self.contract.team.linkedApps.listTeamLinkedApps(request).body
    }

    public func revokeLinkedApp(appId: String, teamMemberId: String, keepAppFolder: Bool? = nil) async throws(Dropbox.Failure) {
        _ = try await self.contract.team.linkedApps.revokeLinkedApp(DropboxContracts2.Team.LinkedApps.Request.RevokeLinkedApp(appId: appId, teamMemberId: teamMemberId, keepAppFolder: keepAppFolder))
    }

    public func revokeLinkedAppBatch(revokeLinkedApp: [Dropbox.TeamRevokeLinkedApiAppArg]) async throws(Dropbox.Failure) -> Dropbox.TeamRevokeLinkedAppBatchResult {
        try await self.contract.team.linkedApps.revokeLinkedAppBatch(DropboxContracts2.Team.LinkedApps.Request.RevokeLinkedAppBatch(revokeLinkedApp: revokeLinkedApp)).body
    }

    public func listMemberLinkedAppsReply(
        teamMemberId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LinkedApps.Reply.ListMemberLinkedAppsHeaders, Dropbox.TeamListMemberAppsResult> {
        try await self.contract.team.linkedApps.listMemberLinkedApps(DropboxContracts2.Team.LinkedApps.Request.ListMemberLinkedApps(teamMemberId: teamMemberId))
    }

    public func listMembersLinkedAppsReply(
        _ request: Dropbox.TeamListMembersAppsArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LinkedApps.Reply.ListMembersLinkedAppsHeaders, Dropbox.TeamListMembersAppsResult> {
        try await self.contract.team.linkedApps.listMembersLinkedApps(request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listTeamLinkedAppsReply(
        _ request: Dropbox.TeamListTeamAppsArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LinkedApps.Reply.ListTeamLinkedAppsHeaders, Dropbox.TeamListTeamAppsResult> {
        try await self.contract.team.linkedApps.listTeamLinkedApps(request)
    }

    public func revokeLinkedAppReply(
        appId: String,
        teamMemberId: String,
        keepAppFolder: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LinkedApps.Reply.RevokeLinkedAppHeaders, HTTP.Reply.Nothing> {
        try await self.contract.team.linkedApps.revokeLinkedApp(DropboxContracts2.Team.LinkedApps.Request.RevokeLinkedApp(appId: appId, teamMemberId: teamMemberId, keepAppFolder: keepAppFolder))
    }

    public func revokeLinkedAppBatchReply(
        revokeLinkedApp: [Dropbox.TeamRevokeLinkedApiAppArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LinkedApps.Reply.RevokeLinkedAppBatchHeaders, Dropbox.TeamRevokeLinkedAppBatchResult> {
        try await self.contract.team.linkedApps.revokeLinkedAppBatch(DropboxContracts2.Team.LinkedApps.Request.RevokeLinkedAppBatch(revokeLinkedApp: revokeLinkedApp))
    }
}
