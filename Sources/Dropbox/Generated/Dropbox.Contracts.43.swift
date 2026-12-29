public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_5
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Dropbox.Path.Team {
    public struct SharingAllowlist: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var sharingAllowlist: Dropbox.Path.Team.SharingAllowlist { .init(contract: contract) }
}

extension Dropbox.Path.Team.SharingAllowlist {
    public func add(_ request: Dropbox.TeamSharingAllowlistAddArgs) async throws(Dropbox.Failure) -> JSON { try await self.contract.team.sharingAllowlist.add(request).body }

    public func list(_ request: Dropbox.TeamSharingAllowlistListArg) async throws(Dropbox.Failure) -> Dropbox.TeamSharingAllowlistListResponse {
        try await self.contract.team.sharingAllowlist.list(request).body
    }

    public func listContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.TeamSharingAllowlistListResponse {
        try await self.contract.team.sharingAllowlist.listContinue(DropboxContracts2.Team.SharingAllowlist.Request.ListContinue(cursor: cursor)).body
    }

    public func remove(_ request: Dropbox.TeamSharingAllowlistRemoveArgs) async throws(Dropbox.Failure) -> JSON { try await self.contract.team.sharingAllowlist.remove(request).body }

    public func addReply(_ request: Dropbox.TeamSharingAllowlistAddArgs) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.SharingAllowlist.Reply.AddHeaders, JSON> {
        try await self.contract.team.sharingAllowlist.add(request)
    }

    public func listReply(
        _ request: Dropbox.TeamSharingAllowlistListArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.SharingAllowlist.Reply.ListHeaders, Dropbox.TeamSharingAllowlistListResponse> {
        try await self.contract.team.sharingAllowlist.list(request)
    }

    public func listContinueReply(
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.SharingAllowlist.Reply.ListContinueHeaders, Dropbox.TeamSharingAllowlistListResponse> {
        try await self.contract.team.sharingAllowlist.listContinue(DropboxContracts2.Team.SharingAllowlist.Request.ListContinue(cursor: cursor))
    }

    public func removeReply(_ request: Dropbox.TeamSharingAllowlistRemoveArgs) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.SharingAllowlist.Reply.RemoveHeaders, JSON> {
        try await self.contract.team.sharingAllowlist.remove(request)
    }
}
