public import Byte
public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Files {
    public struct Paper: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Files {
    public var paper: Dropbox.Path.Files.Paper { .init(contract: contract) }
}

extension Dropbox.Path.Files.Paper {
    public func create(_ headers: DropboxContracts1.Files.Paper.Request.CreateHeaders, _ request: [Byte]) async throws(Dropbox.Failure) -> Dropbox.FilesPaperCreateResult {
        try await self.contract.files.paper.create(headers, request).body
    }

    public func update(_ headers: DropboxContracts1.Files.Paper.Request.UpdateHeaders, _ request: [Byte]) async throws(Dropbox.Failure) -> Dropbox.FilesPaperUpdateResult {
        try await self.contract.files.paper.update(headers, request).body
    }

    public func createReply(
        _ headers: DropboxContracts1.Files.Paper.Request.CreateHeaders,
        _ request: [Byte]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Paper.Reply.CreateHeaders, Dropbox.FilesPaperCreateResult> {
        try await self.contract.files.paper.create(headers, request)
    }

    public func updateReply(
        _ headers: DropboxContracts1.Files.Paper.Request.UpdateHeaders,
        _ request: [Byte]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Paper.Reply.UpdateHeaders, Dropbox.FilesPaperUpdateResult> {
        try await self.contract.files.paper.update(headers, request)
    }
}
