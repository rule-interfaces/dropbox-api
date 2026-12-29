public import Byte
public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Paper {
    public struct Docs: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Paper {
    public var docs: Dropbox.Path.Paper.Docs { .init(contract: contract) }
}

extension Dropbox.Path.Paper.Docs {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func archive(docId: String) async throws(Dropbox.Failure) { _ = try await self.contract.paper.docs.archive(DropboxContracts1.Paper.Docs.Request.Archive(docId: docId)) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(_ headers: DropboxContracts1.Paper.Docs.Request.CreateHeaders, _ request: [Byte]) async throws(Dropbox.Failure) -> Dropbox.PaperPaperDocCreateUpdateResult {
        try await self.contract.paper.docs.create(headers, request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func download(argument: Dropbox.PaperPaperDocExport) async throws(Dropbox.Failure) -> [Byte] {
        try await self.contract.paper.docs.download(DropboxContracts1.Paper.Docs.Request.DownloadHeaders(argument: argument)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getFolderInfo(docId: String) async throws(Dropbox.Failure) -> Dropbox.PaperFoldersContainingPaperDoc {
        try await self.contract.paper.docs.getFolderInfo(DropboxContracts1.Paper.Docs.Request.GetFolderInfo(docId: docId)).body
    }

    public func getMetadata(_ request: Dropbox.PaperGetDocMetadataArg) async throws(Dropbox.Failure) -> Dropbox.PaperPaperDocGetMetadataResult {
        try await self.contract.paper.docs.getMetadata(request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(_ request: Dropbox.PaperListPaperDocsArgs) async throws(Dropbox.Failure) -> Dropbox.PaperListPaperDocsResponse { try await self.contract.paper.docs.list(request).body }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.PaperListPaperDocsResponse {
        try await self.contract.paper.docs.listContinue(DropboxContracts1.Paper.Docs.Request.ListContinue(cursor: cursor)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func permanentlyDelete(docId: String) async throws(Dropbox.Failure) {
        _ = try await self.contract.paper.docs.permanentlyDelete(DropboxContracts1.Paper.Docs.Request.PermanentlyDelete(docId: docId))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(_ headers: DropboxContracts1.Paper.Docs.Request.UpdateHeaders, _ request: [Byte]) async throws(Dropbox.Failure) -> Dropbox.PaperPaperDocCreateUpdateResult {
        try await self.contract.paper.docs.update(headers, request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func archiveReply(docId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.ArchiveHeaders, HTTP.Reply.Nothing> {
        try await self.contract.paper.docs.archive(DropboxContracts1.Paper.Docs.Request.Archive(docId: docId))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createReply(
        _ headers: DropboxContracts1.Paper.Docs.Request.CreateHeaders,
        _ request: [Byte]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.CreateHeaders, Dropbox.PaperPaperDocCreateUpdateResult> {
        try await self.contract.paper.docs.create(headers, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func downloadReply(argument: Dropbox.PaperPaperDocExport) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.DownloadHeaders, [Byte]> {
        try await self.contract.paper.docs.download(DropboxContracts1.Paper.Docs.Request.DownloadHeaders(argument: argument))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getFolderInfoReply(docId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.GetFolderInfoHeaders, Dropbox.PaperFoldersContainingPaperDoc> {
        try await self.contract.paper.docs.getFolderInfo(DropboxContracts1.Paper.Docs.Request.GetFolderInfo(docId: docId))
    }

    public func getMetadataReply(
        _ request: Dropbox.PaperGetDocMetadataArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.GetMetadataHeaders, Dropbox.PaperPaperDocGetMetadataResult> {
        try await self.contract.paper.docs.getMetadata(request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listReply(
        _ request: Dropbox.PaperListPaperDocsArgs
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.ListHeaders, Dropbox.PaperListPaperDocsResponse> {
        try await self.contract.paper.docs.list(request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listContinueReply(cursor: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.ListContinueHeaders, Dropbox.PaperListPaperDocsResponse> {
        try await self.contract.paper.docs.listContinue(DropboxContracts1.Paper.Docs.Request.ListContinue(cursor: cursor))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func permanentlyDeleteReply(docId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.PermanentlyDeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.paper.docs.permanentlyDelete(DropboxContracts1.Paper.Docs.Request.PermanentlyDelete(docId: docId))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func updateReply(
        _ headers: DropboxContracts1.Paper.Docs.Request.UpdateHeaders,
        _ request: [Byte]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.UpdateHeaders, Dropbox.PaperPaperDocCreateUpdateResult> {
        try await self.contract.paper.docs.update(headers, request)
    }
}
