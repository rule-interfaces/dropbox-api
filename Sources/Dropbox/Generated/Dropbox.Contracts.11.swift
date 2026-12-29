public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path {
    public struct FileRequests: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var fileRequests: Dropbox.Path.FileRequests { .init(contract: contract) }
}

extension Dropbox.Path.FileRequests {
    public func count() async throws(Dropbox.Failure) -> Dropbox.FileRequestsCountFileRequestsResult { try await self.contract.fileRequests.count().body }

    public func create(
        destination: String,
        title: String,
        deadline: Dropbox.FileRequestsFileRequestDeadlineRequest? = nil,
        description: String? = nil,
        open: Bool? = nil,
        videoProjectId: String? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FileRequestsFileRequest {
        try await self.contract.fileRequests.create(
            DropboxContracts1.FileRequests.Request.Create(destination: destination, title: title, deadline: deadline, description: description, open: open, videoProjectId: videoProjectId)
        ).body
    }

    public func delete(ids: [String]) async throws(Dropbox.Failure) -> Dropbox.FileRequestsDeleteFileRequestsResult {
        try await self.contract.fileRequests.delete(DropboxContracts1.FileRequests.Request.Delete(ids: ids)).body
    }

    public func deleteAllClosed() async throws(Dropbox.Failure) -> Dropbox.FileRequestsDeleteAllClosedFileRequestsResult { try await self.contract.fileRequests.deleteAllClosed().body }

    public func get(id: String) async throws(Dropbox.Failure) -> Dropbox.FileRequestsFileRequest { try await self.contract.fileRequests.get(DropboxContracts1.FileRequests.Request.Get(id: id)).body }

    public func list() async throws(Dropbox.Failure) -> Dropbox.FileRequestsListFileRequestsResult { try await self.contract.fileRequests.list().body }

    public func listContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.FileRequestsListFileRequestsV2Result {
        try await self.contract.fileRequests.listContinue(DropboxContracts1.FileRequests.Request.ListContinue(cursor: cursor)).body
    }

    public func listV2(_ request: Dropbox.FileRequestsListFileRequestsArg) async throws(Dropbox.Failure) -> Dropbox.FileRequestsListFileRequestsV2Result {
        try await self.contract.fileRequests.listV2(request).body
    }

    public func update(
        id: String,
        deadline: Dropbox.FileRequestsUpdateFileRequestDeadline? = nil,
        description: String? = nil,
        destination: String? = nil,
        open: Bool? = nil,
        title: String? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FileRequestsFileRequest {
        try await self.contract.fileRequests.update(
            DropboxContracts1.FileRequests.Request.Update(id: id, deadline: deadline, description: description, destination: destination, open: open, title: title)
        ).body
    }

    public func countReply() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.CountHeaders, Dropbox.FileRequestsCountFileRequestsResult> {
        try await self.contract.fileRequests.count()
    }

    public func createReply(
        destination: String,
        title: String,
        deadline: Dropbox.FileRequestsFileRequestDeadlineRequest? = nil,
        description: String? = nil,
        open: Bool? = nil,
        videoProjectId: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.CreateHeaders, Dropbox.FileRequestsFileRequest> {
        try await self.contract.fileRequests.create(
            DropboxContracts1.FileRequests.Request.Create(destination: destination, title: title, deadline: deadline, description: description, open: open, videoProjectId: videoProjectId)
        )
    }

    public func deleteReply(ids: [String]) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.DeleteHeaders, Dropbox.FileRequestsDeleteFileRequestsResult> {
        try await self.contract.fileRequests.delete(DropboxContracts1.FileRequests.Request.Delete(ids: ids))
    }

    public func deleteAllClosedReply() async throws(Dropbox.Failure)
        -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.DeleteAllClosedHeaders, Dropbox.FileRequestsDeleteAllClosedFileRequestsResult>
    {
        try await self.contract.fileRequests.deleteAllClosed()
    }

    public func getReply(id: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.GetHeaders, Dropbox.FileRequestsFileRequest> {
        try await self.contract.fileRequests.get(DropboxContracts1.FileRequests.Request.Get(id: id))
    }

    public func listReply() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.ListHeaders, Dropbox.FileRequestsListFileRequestsResult> {
        try await self.contract.fileRequests.list()
    }

    public func listContinueReply(
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.ListContinueHeaders, Dropbox.FileRequestsListFileRequestsV2Result> {
        try await self.contract.fileRequests.listContinue(DropboxContracts1.FileRequests.Request.ListContinue(cursor: cursor))
    }

    public func listV2Reply(
        _ request: Dropbox.FileRequestsListFileRequestsArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.ListV2Headers, Dropbox.FileRequestsListFileRequestsV2Result> {
        try await self.contract.fileRequests.listV2(request)
    }

    public func updateReply(
        id: String,
        deadline: Dropbox.FileRequestsUpdateFileRequestDeadline? = nil,
        description: String? = nil,
        destination: String? = nil,
        open: Bool? = nil,
        title: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.UpdateHeaders, Dropbox.FileRequestsFileRequest> {
        try await self.contract.fileRequests.update(
            DropboxContracts1.FileRequests.Request.Update(id: id, deadline: deadline, description: description, destination: destination, open: open, title: title)
        )
    }
}
