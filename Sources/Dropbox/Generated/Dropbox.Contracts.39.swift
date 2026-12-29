public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_5
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team {
    public struct Namespaces: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var namespaces: Dropbox.Path.Team.Namespaces { .init(contract: contract) }
}

extension Dropbox.Path.Team.Namespaces {
    public func list(_ request: Dropbox.TeamNamespacesTeamNamespacesListArg) async throws(Dropbox.Failure) -> Dropbox.TeamNamespacesTeamNamespacesListResult {
        try await self.contract.team.namespaces.list(request).body
    }

    public func listContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.TeamNamespacesTeamNamespacesListResult {
        try await self.contract.team.namespaces.listContinue(DropboxContracts2.Team.Namespaces.Request.ListContinue(cursor: cursor)).body
    }

    public func listReply(
        _ request: Dropbox.TeamNamespacesTeamNamespacesListArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Namespaces.Reply.ListHeaders, Dropbox.TeamNamespacesTeamNamespacesListResult> {
        try await self.contract.team.namespaces.list(request)
    }

    public func listContinueReply(
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Namespaces.Reply.ListContinueHeaders, Dropbox.TeamNamespacesTeamNamespacesListResult> {
        try await self.contract.team.namespaces.listContinue(DropboxContracts2.Team.Namespaces.Request.ListContinue(cursor: cursor))
    }
}
