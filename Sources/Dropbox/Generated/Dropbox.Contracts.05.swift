public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Auth {
    public struct Token: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Auth {
    public var token: Dropbox.Path.Auth.Token { .init(contract: contract) }
}

extension Dropbox.Path.Auth.Token {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func fromOauth1(oauth1Token: String, oauth1TokenSecret: String) async throws(Dropbox.Failure) -> Dropbox.AuthTokenFromOAuth1Result {
        try await self.contract.auth.token.fromOauth1(DropboxContracts1.Auth.Token.Request.FromOauth1(oauth1Token: oauth1Token, oauth1TokenSecret: oauth1TokenSecret)).body
    }

    public func revoke() async throws(Dropbox.Failure) { _ = try await self.contract.auth.token.revoke() }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func fromOauth1Reply(
        oauth1Token: String,
        oauth1TokenSecret: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Auth.Token.Reply.FromOauth1Headers, Dropbox.AuthTokenFromOAuth1Result> {
        try await self.contract.auth.token.fromOauth1(DropboxContracts1.Auth.Token.Request.FromOauth1(oauth1Token: oauth1Token, oauth1TokenSecret: oauth1TokenSecret))
    }

    public func revokeReply() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Auth.Token.Reply.RevokeHeaders, HTTP.Reply.Nothing> { try await self.contract.auth.token.revoke() }
}
