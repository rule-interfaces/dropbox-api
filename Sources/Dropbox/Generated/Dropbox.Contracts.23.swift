public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_7
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Paper.Docs {
    public struct SharingPolicy: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Paper.Docs {
    public var sharingPolicy: Dropbox.Path.Paper.Docs.SharingPolicy { .init(contract: contract) }
}

extension Dropbox.Path.Paper.Docs.SharingPolicy {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(docId: String) async throws(Dropbox.Failure) -> Dropbox.PaperSharingPolicy {
        try await self.contract.paper.docs.sharingPolicy.get(DropboxContracts1.Paper.Docs.SharingPolicy.Request.Get(docId: docId)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func set(docId: String, sharingPolicy: Dropbox.PaperSharingPolicy) async throws(Dropbox.Failure) {
        _ = try await self.contract.paper.docs.sharingPolicy.set(DropboxContracts1.Paper.Docs.SharingPolicy.Request.Set(docId: docId, sharingPolicy: sharingPolicy))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getReply(docId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.SharingPolicy.Reply.GetHeaders, Dropbox.PaperSharingPolicy> {
        try await self.contract.paper.docs.sharingPolicy.get(DropboxContracts1.Paper.Docs.SharingPolicy.Request.Get(docId: docId))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func setReply(
        docId: String,
        sharingPolicy: Dropbox.PaperSharingPolicy
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.SharingPolicy.Reply.SetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.paper.docs.sharingPolicy.set(DropboxContracts1.Paper.Docs.SharingPolicy.Request.Set(docId: docId, sharingPolicy: sharingPolicy))
    }
}
