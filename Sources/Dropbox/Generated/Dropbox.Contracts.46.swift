public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team {
    public struct Token: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var token: Dropbox.Path.Team.Token { .init(contract: contract) }
}

extension Dropbox.Path.Team.Token {
    public func getAuthenticatedAdmin() async throws(Dropbox.Failure) -> Dropbox.TeamTokenGetAuthenticatedAdminResult { try await self.contract.team.token.getAuthenticatedAdmin().body }

    public func getAuthenticatedAdminReply() async throws(Dropbox.Failure)
        -> HTTP.Reply.Message<DropboxContracts2.Team.Token.Reply.GetAuthenticatedAdminHeaders, Dropbox.TeamTokenGetAuthenticatedAdminResult>
    {
        try await self.contract.team.token.getAuthenticatedAdmin()
    }
}
