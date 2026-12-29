public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Dropbox.Path {
    public struct Openid: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var openid: Dropbox.Path.Openid { .init(contract: contract) }
}

extension Dropbox.Path.Openid {
    public func userinfo(_ request: JSON) async throws(Dropbox.Failure) -> Dropbox.OpenidUserInfoResult { try await self.contract.openid.userinfo(request).body }

    public func userinfoReply(_ request: JSON) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Openid.Reply.UserinfoHeaders, Dropbox.OpenidUserInfoResult> {
        try await self.contract.openid.userinfo(request)
    }
}
