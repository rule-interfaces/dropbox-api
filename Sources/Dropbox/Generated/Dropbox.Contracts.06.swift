public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path {
    public struct Check: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var check: Dropbox.Path.Check { .init(contract: contract) }
}

extension Dropbox.Path.Check {
    public func app(_ request: Dropbox.CheckEchoArg) async throws(Dropbox.Failure) -> Dropbox.CheckEchoResult { try await self.contract.check.app(request).body }

    public func user(_ request: Dropbox.CheckEchoArg) async throws(Dropbox.Failure) -> Dropbox.CheckEchoResult { try await self.contract.check.user(request).body }

    public func appReply(_ request: Dropbox.CheckEchoArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Check.Reply.AppHeaders, Dropbox.CheckEchoResult> {
        try await self.contract.check.app(request)
    }

    public func userReply(_ request: Dropbox.CheckEchoArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Check.Reply.UserHeaders, Dropbox.CheckEchoResult> {
        try await self.contract.check.user(request)
    }
}
