public import Byte
public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Files {
    public struct UploadSession: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Files {
    public var uploadSession: Dropbox.Path.Files.UploadSession { .init(contract: contract) }
}

extension Dropbox.Path.Files.UploadSession {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func append(_ headers: DropboxContracts1.Files.UploadSession.Request.AppendHeaders, _ request: [Byte]) async throws(Dropbox.Failure) {
        _ = try await self.contract.files.uploadSession.append(headers, request)
    }

    public func appendBatch(
        _ headers: DropboxContracts1.Files.UploadSession.Request.AppendBatchHeaders,
        _ request: [Byte]
    ) async throws(Dropbox.Failure) -> Dropbox.FilesUploadSessionAppendBatchResult {
        try await self.contract.files.uploadSession.appendBatch(headers, request).body
    }

    public func appendV2(_ headers: DropboxContracts1.Files.UploadSession.Request.AppendV2Headers, _ request: [Byte]) async throws(Dropbox.Failure) {
        _ = try await self.contract.files.uploadSession.appendV2(headers, request)
    }

    public func finish(_ headers: DropboxContracts1.Files.UploadSession.Request.FinishHeaders, _ request: [Byte]) async throws(Dropbox.Failure) -> Dropbox.FilesFileMetadata {
        try await self.contract.files.uploadSession.finish(headers, request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func finishBatch(entries: [Dropbox.FilesUploadSessionFinishArg]) async throws(Dropbox.Failure) -> Dropbox.FilesUploadSessionFinishBatchLaunch {
        try await self.contract.files.uploadSession.finishBatch(DropboxContracts1.Files.UploadSession.Request.FinishBatch(entries: entries)).body
    }

    public func finishBatchCheck(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.FilesUploadSessionFinishBatchJobStatus {
        try await self.contract.files.uploadSession.finishBatchCheck(DropboxContracts1.Files.UploadSession.Request.FinishBatchCheck(asyncJobId: asyncJobId)).body
    }

    public func finishBatchV2(entries: [Dropbox.FilesUploadSessionFinishArg]) async throws(Dropbox.Failure) -> Dropbox.FilesUploadSessionFinishBatchResult {
        try await self.contract.files.uploadSession.finishBatchV2(DropboxContracts1.Files.UploadSession.Request.FinishBatchV2(entries: entries)).body
    }

    public func start(_ headers: DropboxContracts1.Files.UploadSession.Request.StartHeaders, _ request: [Byte]) async throws(Dropbox.Failure) -> Dropbox.FilesUploadSessionStartResult {
        try await self.contract.files.uploadSession.start(headers, request).body
    }

    public func startBatch(numSessions: UInt64, sessionType: Dropbox.FilesUploadSessionType? = nil) async throws(Dropbox.Failure) -> Dropbox.FilesUploadSessionStartBatchResult {
        try await self.contract.files.uploadSession.startBatch(DropboxContracts1.Files.UploadSession.Request.StartBatch(numSessions: numSessions, sessionType: sessionType)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func appendReply(
        _ headers: DropboxContracts1.Files.UploadSession.Request.AppendHeaders,
        _ request: [Byte]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.AppendHeaders, HTTP.Reply.Nothing> {
        try await self.contract.files.uploadSession.append(headers, request)
    }

    public func appendBatchReply(
        _ headers: DropboxContracts1.Files.UploadSession.Request.AppendBatchHeaders,
        _ request: [Byte]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.AppendBatchHeaders, Dropbox.FilesUploadSessionAppendBatchResult> {
        try await self.contract.files.uploadSession.appendBatch(headers, request)
    }

    public func appendV2Reply(
        _ headers: DropboxContracts1.Files.UploadSession.Request.AppendV2Headers,
        _ request: [Byte]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.AppendV2Headers, HTTP.Reply.Nothing> {
        try await self.contract.files.uploadSession.appendV2(headers, request)
    }

    public func finishReply(
        _ headers: DropboxContracts1.Files.UploadSession.Request.FinishHeaders,
        _ request: [Byte]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.FinishHeaders, Dropbox.FilesFileMetadata> {
        try await self.contract.files.uploadSession.finish(headers, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func finishBatchReply(
        entries: [Dropbox.FilesUploadSessionFinishArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.FinishBatchHeaders, Dropbox.FilesUploadSessionFinishBatchLaunch> {
        try await self.contract.files.uploadSession.finishBatch(DropboxContracts1.Files.UploadSession.Request.FinishBatch(entries: entries))
    }

    public func finishBatchCheckReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.FinishBatchCheckHeaders, Dropbox.FilesUploadSessionFinishBatchJobStatus> {
        try await self.contract.files.uploadSession.finishBatchCheck(DropboxContracts1.Files.UploadSession.Request.FinishBatchCheck(asyncJobId: asyncJobId))
    }

    public func finishBatchV2Reply(
        entries: [Dropbox.FilesUploadSessionFinishArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.FinishBatchV2Headers, Dropbox.FilesUploadSessionFinishBatchResult> {
        try await self.contract.files.uploadSession.finishBatchV2(DropboxContracts1.Files.UploadSession.Request.FinishBatchV2(entries: entries))
    }

    public func startReply(
        _ headers: DropboxContracts1.Files.UploadSession.Request.StartHeaders,
        _ request: [Byte]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.StartHeaders, Dropbox.FilesUploadSessionStartResult> {
        try await self.contract.files.uploadSession.start(headers, request)
    }

    public func startBatchReply(
        numSessions: UInt64,
        sessionType: Dropbox.FilesUploadSessionType? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.StartBatchHeaders, Dropbox.FilesUploadSessionStartBatchResult> {
        try await self.contract.files.uploadSession.startBatch(DropboxContracts1.Files.UploadSession.Request.StartBatch(numSessions: numSessions, sessionType: sessionType))
    }
}
