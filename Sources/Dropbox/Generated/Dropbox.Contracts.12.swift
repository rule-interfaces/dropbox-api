public import Byte
public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path {
    public struct Files: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var files: Dropbox.Path.Files { .init(contract: contract) }
}

extension Dropbox.Path.Files {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func copy(
        fromPath: String,
        toPath: String,
        allowOwnershipTransfer: Bool? = nil,
        allowSharedFolder: Bool? = nil,
        autorename: Bool? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesMetadata {
        try await self.contract.files.copy(
            DropboxContracts1.Files.Request.Copy(fromPath: fromPath, toPath: toPath, allowOwnershipTransfer: allowOwnershipTransfer, allowSharedFolder: allowSharedFolder, autorename: autorename)
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func copyBatch(
        entries: [Dropbox.FilesRelocationPath],
        autorename: Bool? = nil,
        allowOwnershipTransfer: Bool? = nil,
        allowSharedFolder: Bool? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesRelocationBatchLaunch {
        try await self.contract.files.copyBatch(
            DropboxContracts1.Files.Request.CopyBatch(entries: entries, autorename: autorename, allowOwnershipTransfer: allowOwnershipTransfer, allowSharedFolder: allowSharedFolder)
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func copyBatchCheck(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.FilesRelocationBatchJobStatus {
        try await self.contract.files.copyBatchCheck(DropboxContracts1.Files.Request.CopyBatchCheck(asyncJobId: asyncJobId)).body
    }

    public func copyBatchCheckV2(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.FilesRelocationBatchV2JobStatus {
        try await self.contract.files.copyBatchCheckV2(DropboxContracts1.Files.Request.CopyBatchCheckV2(asyncJobId: asyncJobId)).body
    }

    public func copyBatchV2(entries: [Dropbox.FilesRelocationPath], autorename: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.FilesRelocationBatchV2Launch {
        try await self.contract.files.copyBatchV2(DropboxContracts1.Files.Request.CopyBatchV2(entries: entries, autorename: autorename)).body
    }

    public func copyV2(
        fromPath: String,
        toPath: String,
        allowOwnershipTransfer: Bool? = nil,
        allowSharedFolder: Bool? = nil,
        autorename: Bool? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesRelocationResult {
        try await self.contract.files.copyV2(
            DropboxContracts1.Files.Request.CopyV2(fromPath: fromPath, toPath: toPath, allowOwnershipTransfer: allowOwnershipTransfer, allowSharedFolder: allowSharedFolder, autorename: autorename)
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createFolder(path: String, autorename: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.FilesFolderMetadata {
        try await self.contract.files.createFolder(DropboxContracts1.Files.Request.CreateFolder(path: path, autorename: autorename)).body
    }

    public func createFolderBatch(paths: [String], autorename: Bool? = nil, forceAsync: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.FilesCreateFolderBatchLaunch {
        try await self.contract.files.createFolderBatch(DropboxContracts1.Files.Request.CreateFolderBatch(paths: paths, autorename: autorename, forceAsync: forceAsync)).body
    }

    public func createFolderBatchCheck(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.FilesCreateFolderBatchJobStatus {
        try await self.contract.files.createFolderBatchCheck(DropboxContracts1.Files.Request.CreateFolderBatchCheck(asyncJobId: asyncJobId)).body
    }

    public func createFolderV2(path: String, autorename: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.FilesCreateFolderResult {
        try await self.contract.files.createFolderV2(DropboxContracts1.Files.Request.CreateFolderV2(path: path, autorename: autorename)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(path: String, parentRev: String? = nil) async throws(Dropbox.Failure) -> Dropbox.FilesMetadata {
        try await self.contract.files.delete(DropboxContracts1.Files.Request.Delete(path: path, parentRev: parentRev)).body
    }

    public func deleteBatch(entries: [Dropbox.FilesDeleteArg]) async throws(Dropbox.Failure) -> Dropbox.FilesDeleteBatchLaunch {
        try await self.contract.files.deleteBatch(DropboxContracts1.Files.Request.DeleteBatch(entries: entries)).body
    }

    public func deleteBatchCheck(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.FilesDeleteBatchJobStatus {
        try await self.contract.files.deleteBatchCheck(DropboxContracts1.Files.Request.DeleteBatchCheck(asyncJobId: asyncJobId)).body
    }

    public func deleteV2(path: String, parentRev: String? = nil) async throws(Dropbox.Failure) -> Dropbox.FilesDeleteResult {
        try await self.contract.files.deleteV2(DropboxContracts1.Files.Request.DeleteV2(path: path, parentRev: parentRev)).body
    }

    public func download(argument: Dropbox.FilesDownloadArg) async throws(Dropbox.Failure) -> [Byte] {
        try await self.contract.files.download(DropboxContracts1.Files.Request.DownloadHeaders(argument: argument)).body
    }

    public func downloadZip(argument: Dropbox.FilesDownloadZipArg) async throws(Dropbox.Failure) -> [Byte] {
        try await self.contract.files.downloadZip(DropboxContracts1.Files.Request.DownloadZipHeaders(argument: argument)).body
    }

    public func export(argument: Dropbox.FilesExportArg) async throws(Dropbox.Failure) -> [Byte] {
        try await self.contract.files.export(DropboxContracts1.Files.Request.ExportHeaders(argument: argument)).body
    }

    public func getFileLockBatch(entries: [Dropbox.FilesLockFileArg]) async throws(Dropbox.Failure) -> Dropbox.FilesLockFileBatchResult {
        try await self.contract.files.getFileLockBatch(DropboxContracts1.Files.Request.GetFileLockBatch(entries: entries)).body
    }

    public func getMetadata(
        path: String,
        includeDeleted: Bool? = nil,
        includeHasExplicitSharedMembers: Bool? = nil,
        includeMediaInfo: Bool? = nil,
        includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesMetadata {
        try await self.contract.files.getMetadata(
            DropboxContracts1.Files.Request.GetMetadata(
                path: path,
                includeDeleted: includeDeleted,
                includeHasExplicitSharedMembers: includeHasExplicitSharedMembers,
                includeMediaInfo: includeMediaInfo,
                includePropertyGroups: includePropertyGroups
            )
        ).body
    }

    public func getPreview(argument: Dropbox.FilesPreviewArg) async throws(Dropbox.Failure) -> [Byte] {
        try await self.contract.files.getPreview(DropboxContracts1.Files.Request.GetPreviewHeaders(argument: argument)).body
    }

    public func getTemporaryLink(path: String) async throws(Dropbox.Failure) -> Dropbox.FilesGetTemporaryLinkResult {
        try await self.contract.files.getTemporaryLink(DropboxContracts1.Files.Request.GetTemporaryLink(path: path)).body
    }

    public func getTemporaryUploadLink(commitInfo: Dropbox.FilesCommitInfo, duration: Double? = nil) async throws(Dropbox.Failure) -> Dropbox.FilesGetTemporaryUploadLinkResult {
        try await self.contract.files.getTemporaryUploadLink(DropboxContracts1.Files.Request.GetTemporaryUploadLink(commitInfo: commitInfo, duration: duration)).body
    }

    public func getThumbnail(argument: Dropbox.FilesThumbnailArg) async throws(Dropbox.Failure) -> [Byte] {
        try await self.contract.files.getThumbnail(DropboxContracts1.Files.Request.GetThumbnailHeaders(argument: argument)).body
    }

    public func getThumbnailBatch(entries: [Dropbox.FilesThumbnailArg]) async throws(Dropbox.Failure) -> Dropbox.FilesGetThumbnailBatchResult {
        try await self.contract.files.getThumbnailBatch(DropboxContracts1.Files.Request.GetThumbnailBatch(entries: entries)).body
    }

    public func getThumbnailV2(argument: Dropbox.FilesThumbnailV2Arg) async throws(Dropbox.Failure) -> [Byte] {
        try await self.contract.files.getThumbnailV2(DropboxContracts1.Files.Request.GetThumbnailV2Headers(argument: argument)).body
    }

    public func listFolder(
        path: String,
        includeDeleted: Bool? = nil,
        includeHasExplicitSharedMembers: Bool? = nil,
        includeMediaInfo: Bool? = nil,
        includeMountedFolders: Bool? = nil,
        includeNonDownloadableFiles: Bool? = nil,
        includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome? = nil,
        includeRestorableInfo: Bool? = nil,
        limit: UInt32? = nil,
        recursive: Bool? = nil,
        sharedLink: Dropbox.FilesSharedLink? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesListFolderResult {
        try await self.contract.files.listFolder(
            DropboxContracts1.Files.Request.ListFolder(
                path: path,
                includeDeleted: includeDeleted,
                includeHasExplicitSharedMembers: includeHasExplicitSharedMembers,
                includeMediaInfo: includeMediaInfo,
                includeMountedFolders: includeMountedFolders,
                includeNonDownloadableFiles: includeNonDownloadableFiles,
                includePropertyGroups: includePropertyGroups,
                includeRestorableInfo: includeRestorableInfo,
                limit: limit,
                recursive: recursive,
                sharedLink: sharedLink
            )
        ).body
    }

    public func listFolderContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.FilesListFolderResult {
        try await self.contract.files.listFolderContinue(DropboxContracts1.Files.Request.ListFolderContinue(cursor: cursor)).body
    }

    public func listFolderGetLatestCursor(
        path: String,
        includeDeleted: Bool? = nil,
        includeHasExplicitSharedMembers: Bool? = nil,
        includeMediaInfo: Bool? = nil,
        includeMountedFolders: Bool? = nil,
        includeNonDownloadableFiles: Bool? = nil,
        includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome? = nil,
        includeRestorableInfo: Bool? = nil,
        limit: UInt32? = nil,
        recursive: Bool? = nil,
        sharedLink: Dropbox.FilesSharedLink? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesListFolderGetLatestCursorResult {
        try await self.contract.files.listFolderGetLatestCursor(
            DropboxContracts1.Files.Request.ListFolderGetLatestCursor(
                path: path,
                includeDeleted: includeDeleted,
                includeHasExplicitSharedMembers: includeHasExplicitSharedMembers,
                includeMediaInfo: includeMediaInfo,
                includeMountedFolders: includeMountedFolders,
                includeNonDownloadableFiles: includeNonDownloadableFiles,
                includePropertyGroups: includePropertyGroups,
                includeRestorableInfo: includeRestorableInfo,
                limit: limit,
                recursive: recursive,
                sharedLink: sharedLink
            )
        ).body
    }

    public func listFolderLongpoll(cursor: String, timeout: UInt64? = nil) async throws(Dropbox.Failure) -> Dropbox.FilesListFolderLongpollResult {
        try await self.contract.files.listFolderLongpoll(DropboxContracts1.Files.Request.ListFolderLongpoll(cursor: cursor, timeout: timeout)).body
    }

    public func listRevisions(
        path: String,
        beforeRev: String? = nil,
        includeRestorableInfo: Bool? = nil,
        limit: UInt64? = nil,
        mode: Dropbox.FilesListRevisionsMode? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesListRevisionsResult {
        try await self.contract.files.listRevisions(
            DropboxContracts1.Files.Request.ListRevisions(path: path, beforeRev: beforeRev, includeRestorableInfo: includeRestorableInfo, limit: limit, mode: mode)
        ).body
    }

    public func lockFileBatch(entries: [Dropbox.FilesLockFileArg]) async throws(Dropbox.Failure) -> Dropbox.FilesLockFileBatchResult {
        try await self.contract.files.lockFileBatch(DropboxContracts1.Files.Request.LockFileBatch(entries: entries)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func move(
        fromPath: String,
        toPath: String,
        allowOwnershipTransfer: Bool? = nil,
        allowSharedFolder: Bool? = nil,
        autorename: Bool? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesMetadata {
        try await self.contract.files.move(
            DropboxContracts1.Files.Request.Move(fromPath: fromPath, toPath: toPath, allowOwnershipTransfer: allowOwnershipTransfer, allowSharedFolder: allowSharedFolder, autorename: autorename)
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func moveBatch(
        entries: [Dropbox.FilesRelocationPath],
        autorename: Bool? = nil,
        allowOwnershipTransfer: Bool? = nil,
        allowSharedFolder: Bool? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesRelocationBatchLaunch {
        try await self.contract.files.moveBatch(
            DropboxContracts1.Files.Request.MoveBatch(entries: entries, autorename: autorename, allowOwnershipTransfer: allowOwnershipTransfer, allowSharedFolder: allowSharedFolder)
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func moveBatchCheck(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.FilesRelocationBatchJobStatus {
        try await self.contract.files.moveBatchCheck(DropboxContracts1.Files.Request.MoveBatchCheck(asyncJobId: asyncJobId)).body
    }

    public func moveBatchCheckV2(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.FilesRelocationBatchV2JobStatus {
        try await self.contract.files.moveBatchCheckV2(DropboxContracts1.Files.Request.MoveBatchCheckV2(asyncJobId: asyncJobId)).body
    }

    public func moveBatchV2(
        entries: [Dropbox.FilesRelocationPath],
        autorename: Bool? = nil,
        allowOwnershipTransfer: Bool? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesRelocationBatchV2Launch {
        try await self.contract.files.moveBatchV2(DropboxContracts1.Files.Request.MoveBatchV2(entries: entries, autorename: autorename, allowOwnershipTransfer: allowOwnershipTransfer)).body
    }

    public func moveV2(
        fromPath: String,
        toPath: String,
        allowOwnershipTransfer: Bool? = nil,
        allowSharedFolder: Bool? = nil,
        autorename: Bool? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesRelocationResult {
        try await self.contract.files.moveV2(
            DropboxContracts1.Files.Request.MoveV2(fromPath: fromPath, toPath: toPath, allowOwnershipTransfer: allowOwnershipTransfer, allowSharedFolder: allowSharedFolder, autorename: autorename)
        ).body
    }

    public func permanentlyDelete(path: String, parentRev: String? = nil) async throws(Dropbox.Failure) {
        _ = try await self.contract.files.permanentlyDelete(DropboxContracts1.Files.Request.PermanentlyDelete(path: path, parentRev: parentRev))
    }

    public func restore(path: String, rev: String) async throws(Dropbox.Failure) -> Dropbox.FilesFileMetadata {
        try await self.contract.files.restore(DropboxContracts1.Files.Request.Restore(path: path, rev: rev)).body
    }

    public func saveUrl(path: String, url: String) async throws(Dropbox.Failure) -> Dropbox.FilesSaveUrlResult {
        try await self.contract.files.saveUrl(DropboxContracts1.Files.Request.SaveUrl(path: path, url: url)).body
    }

    public func saveUrlCheckJobStatus(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.FilesSaveUrlJobStatus {
        try await self.contract.files.saveUrlCheckJobStatus(DropboxContracts1.Files.Request.SaveUrlCheckJobStatus(asyncJobId: asyncJobId)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func search(path: String, query: String, maxResults: UInt64? = nil, mode: Dropbox.FilesSearchMode? = nil, start: UInt64? = nil) async throws(Dropbox.Failure) -> Dropbox.FilesSearchResult {
        try await self.contract.files.search(DropboxContracts1.Files.Request.Search(path: path, query: query, maxResults: maxResults, mode: mode, start: start)).body
    }

    public func searchContinueV2(cursor: String) async throws(Dropbox.Failure) -> Dropbox.FilesSearchV2Result {
        try await self.contract.files.searchContinueV2(DropboxContracts1.Files.Request.SearchContinueV2(cursor: cursor)).body
    }

    public func searchV2(
        query: String,
        includeHighlights: Bool? = nil,
        matchFieldOptions: Dropbox.FilesSearchMatchFieldOptions? = nil,
        options: Dropbox.FilesSearchOptions? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesSearchV2Result {
        try await self.contract.files.searchV2(
            DropboxContracts1.Files.Request.SearchV2(query: query, includeHighlights: includeHighlights, matchFieldOptions: matchFieldOptions, options: options)
        ).body
    }

    public func unlockFileBatch(entries: [Dropbox.FilesUnlockFileArg]) async throws(Dropbox.Failure) -> Dropbox.FilesLockFileBatchResult {
        try await self.contract.files.unlockFileBatch(DropboxContracts1.Files.Request.UnlockFileBatch(entries: entries)).body
    }

    public func upload(_ headers: DropboxContracts1.Files.Request.UploadHeaders, _ request: [Byte]) async throws(Dropbox.Failure) -> Dropbox.FilesFileMetadata {
        try await self.contract.files.upload(headers, request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func copyReply(
        fromPath: String,
        toPath: String,
        allowOwnershipTransfer: Bool? = nil,
        allowSharedFolder: Bool? = nil,
        autorename: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CopyHeaders, Dropbox.FilesMetadata> {
        try await self.contract.files.copy(
            DropboxContracts1.Files.Request.Copy(fromPath: fromPath, toPath: toPath, allowOwnershipTransfer: allowOwnershipTransfer, allowSharedFolder: allowSharedFolder, autorename: autorename)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func copyBatchReply(
        entries: [Dropbox.FilesRelocationPath],
        autorename: Bool? = nil,
        allowOwnershipTransfer: Bool? = nil,
        allowSharedFolder: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CopyBatchHeaders, Dropbox.FilesRelocationBatchLaunch> {
        try await self.contract.files.copyBatch(
            DropboxContracts1.Files.Request.CopyBatch(entries: entries, autorename: autorename, allowOwnershipTransfer: allowOwnershipTransfer, allowSharedFolder: allowSharedFolder)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func copyBatchCheckReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CopyBatchCheckHeaders, Dropbox.FilesRelocationBatchJobStatus> {
        try await self.contract.files.copyBatchCheck(DropboxContracts1.Files.Request.CopyBatchCheck(asyncJobId: asyncJobId))
    }

    public func copyBatchCheckV2Reply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CopyBatchCheckV2Headers, Dropbox.FilesRelocationBatchV2JobStatus> {
        try await self.contract.files.copyBatchCheckV2(DropboxContracts1.Files.Request.CopyBatchCheckV2(asyncJobId: asyncJobId))
    }

    public func copyBatchV2Reply(
        entries: [Dropbox.FilesRelocationPath],
        autorename: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CopyBatchV2Headers, Dropbox.FilesRelocationBatchV2Launch> {
        try await self.contract.files.copyBatchV2(DropboxContracts1.Files.Request.CopyBatchV2(entries: entries, autorename: autorename))
    }

    public func copyV2Reply(
        fromPath: String,
        toPath: String,
        allowOwnershipTransfer: Bool? = nil,
        allowSharedFolder: Bool? = nil,
        autorename: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CopyV2Headers, Dropbox.FilesRelocationResult> {
        try await self.contract.files.copyV2(
            DropboxContracts1.Files.Request.CopyV2(fromPath: fromPath, toPath: toPath, allowOwnershipTransfer: allowOwnershipTransfer, allowSharedFolder: allowSharedFolder, autorename: autorename)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createFolderReply(
        path: String,
        autorename: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CreateFolderHeaders, Dropbox.FilesFolderMetadata> {
        try await self.contract.files.createFolder(DropboxContracts1.Files.Request.CreateFolder(path: path, autorename: autorename))
    }

    public func createFolderBatchReply(
        paths: [String],
        autorename: Bool? = nil,
        forceAsync: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CreateFolderBatchHeaders, Dropbox.FilesCreateFolderBatchLaunch> {
        try await self.contract.files.createFolderBatch(DropboxContracts1.Files.Request.CreateFolderBatch(paths: paths, autorename: autorename, forceAsync: forceAsync))
    }

    public func createFolderBatchCheckReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CreateFolderBatchCheckHeaders, Dropbox.FilesCreateFolderBatchJobStatus> {
        try await self.contract.files.createFolderBatchCheck(DropboxContracts1.Files.Request.CreateFolderBatchCheck(asyncJobId: asyncJobId))
    }

    public func createFolderV2Reply(
        path: String,
        autorename: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CreateFolderV2Headers, Dropbox.FilesCreateFolderResult> {
        try await self.contract.files.createFolderV2(DropboxContracts1.Files.Request.CreateFolderV2(path: path, autorename: autorename))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func deleteReply(path: String, parentRev: String? = nil) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.DeleteHeaders, Dropbox.FilesMetadata> {
        try await self.contract.files.delete(DropboxContracts1.Files.Request.Delete(path: path, parentRev: parentRev))
    }

    public func deleteBatchReply(
        entries: [Dropbox.FilesDeleteArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.DeleteBatchHeaders, Dropbox.FilesDeleteBatchLaunch> {
        try await self.contract.files.deleteBatch(DropboxContracts1.Files.Request.DeleteBatch(entries: entries))
    }

    public func deleteBatchCheckReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.DeleteBatchCheckHeaders, Dropbox.FilesDeleteBatchJobStatus> {
        try await self.contract.files.deleteBatchCheck(DropboxContracts1.Files.Request.DeleteBatchCheck(asyncJobId: asyncJobId))
    }

    public func deleteV2Reply(path: String, parentRev: String? = nil) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.DeleteV2Headers, Dropbox.FilesDeleteResult> {
        try await self.contract.files.deleteV2(DropboxContracts1.Files.Request.DeleteV2(path: path, parentRev: parentRev))
    }

    public func downloadReply(argument: Dropbox.FilesDownloadArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.DownloadHeaders, [Byte]> {
        try await self.contract.files.download(DropboxContracts1.Files.Request.DownloadHeaders(argument: argument))
    }

    public func downloadZipReply(argument: Dropbox.FilesDownloadZipArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.DownloadZipHeaders, [Byte]> {
        try await self.contract.files.downloadZip(DropboxContracts1.Files.Request.DownloadZipHeaders(argument: argument))
    }

    public func exportReply(argument: Dropbox.FilesExportArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.ExportHeaders, [Byte]> {
        try await self.contract.files.export(DropboxContracts1.Files.Request.ExportHeaders(argument: argument))
    }

    public func getFileLockBatchReply(
        entries: [Dropbox.FilesLockFileArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetFileLockBatchHeaders, Dropbox.FilesLockFileBatchResult> {
        try await self.contract.files.getFileLockBatch(DropboxContracts1.Files.Request.GetFileLockBatch(entries: entries))
    }

    public func getMetadataReply(
        path: String,
        includeDeleted: Bool? = nil,
        includeHasExplicitSharedMembers: Bool? = nil,
        includeMediaInfo: Bool? = nil,
        includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetMetadataHeaders, Dropbox.FilesMetadata> {
        try await self.contract.files.getMetadata(
            DropboxContracts1.Files.Request.GetMetadata(
                path: path,
                includeDeleted: includeDeleted,
                includeHasExplicitSharedMembers: includeHasExplicitSharedMembers,
                includeMediaInfo: includeMediaInfo,
                includePropertyGroups: includePropertyGroups
            )
        )
    }

    public func getPreviewReply(argument: Dropbox.FilesPreviewArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetPreviewHeaders, [Byte]> {
        try await self.contract.files.getPreview(DropboxContracts1.Files.Request.GetPreviewHeaders(argument: argument))
    }

    public func getTemporaryLinkReply(path: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetTemporaryLinkHeaders, Dropbox.FilesGetTemporaryLinkResult> {
        try await self.contract.files.getTemporaryLink(DropboxContracts1.Files.Request.GetTemporaryLink(path: path))
    }

    public func getTemporaryUploadLinkReply(
        commitInfo: Dropbox.FilesCommitInfo,
        duration: Double? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetTemporaryUploadLinkHeaders, Dropbox.FilesGetTemporaryUploadLinkResult> {
        try await self.contract.files.getTemporaryUploadLink(DropboxContracts1.Files.Request.GetTemporaryUploadLink(commitInfo: commitInfo, duration: duration))
    }

    public func getThumbnailReply(argument: Dropbox.FilesThumbnailArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetThumbnailHeaders, [Byte]> {
        try await self.contract.files.getThumbnail(DropboxContracts1.Files.Request.GetThumbnailHeaders(argument: argument))
    }

    public func getThumbnailBatchReply(
        entries: [Dropbox.FilesThumbnailArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetThumbnailBatchHeaders, Dropbox.FilesGetThumbnailBatchResult> {
        try await self.contract.files.getThumbnailBatch(DropboxContracts1.Files.Request.GetThumbnailBatch(entries: entries))
    }

    public func getThumbnailV2Reply(argument: Dropbox.FilesThumbnailV2Arg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetThumbnailV2Headers, [Byte]> {
        try await self.contract.files.getThumbnailV2(DropboxContracts1.Files.Request.GetThumbnailV2Headers(argument: argument))
    }

    public func listFolderReply(
        path: String,
        includeDeleted: Bool? = nil,
        includeHasExplicitSharedMembers: Bool? = nil,
        includeMediaInfo: Bool? = nil,
        includeMountedFolders: Bool? = nil,
        includeNonDownloadableFiles: Bool? = nil,
        includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome? = nil,
        includeRestorableInfo: Bool? = nil,
        limit: UInt32? = nil,
        recursive: Bool? = nil,
        sharedLink: Dropbox.FilesSharedLink? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.ListFolderHeaders, Dropbox.FilesListFolderResult> {
        try await self.contract.files.listFolder(
            DropboxContracts1.Files.Request.ListFolder(
                path: path,
                includeDeleted: includeDeleted,
                includeHasExplicitSharedMembers: includeHasExplicitSharedMembers,
                includeMediaInfo: includeMediaInfo,
                includeMountedFolders: includeMountedFolders,
                includeNonDownloadableFiles: includeNonDownloadableFiles,
                includePropertyGroups: includePropertyGroups,
                includeRestorableInfo: includeRestorableInfo,
                limit: limit,
                recursive: recursive,
                sharedLink: sharedLink
            )
        )
    }

    public func listFolderContinueReply(cursor: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.ListFolderContinueHeaders, Dropbox.FilesListFolderResult> {
        try await self.contract.files.listFolderContinue(DropboxContracts1.Files.Request.ListFolderContinue(cursor: cursor))
    }

    public func listFolderGetLatestCursorReply(
        path: String,
        includeDeleted: Bool? = nil,
        includeHasExplicitSharedMembers: Bool? = nil,
        includeMediaInfo: Bool? = nil,
        includeMountedFolders: Bool? = nil,
        includeNonDownloadableFiles: Bool? = nil,
        includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome? = nil,
        includeRestorableInfo: Bool? = nil,
        limit: UInt32? = nil,
        recursive: Bool? = nil,
        sharedLink: Dropbox.FilesSharedLink? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.ListFolderGetLatestCursorHeaders, Dropbox.FilesListFolderGetLatestCursorResult> {
        try await self.contract.files.listFolderGetLatestCursor(
            DropboxContracts1.Files.Request.ListFolderGetLatestCursor(
                path: path,
                includeDeleted: includeDeleted,
                includeHasExplicitSharedMembers: includeHasExplicitSharedMembers,
                includeMediaInfo: includeMediaInfo,
                includeMountedFolders: includeMountedFolders,
                includeNonDownloadableFiles: includeNonDownloadableFiles,
                includePropertyGroups: includePropertyGroups,
                includeRestorableInfo: includeRestorableInfo,
                limit: limit,
                recursive: recursive,
                sharedLink: sharedLink
            )
        )
    }

    public func listFolderLongpollReply(
        cursor: String,
        timeout: UInt64? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.ListFolderLongpollHeaders, Dropbox.FilesListFolderLongpollResult> {
        try await self.contract.files.listFolderLongpoll(DropboxContracts1.Files.Request.ListFolderLongpoll(cursor: cursor, timeout: timeout))
    }

    public func listRevisionsReply(
        path: String,
        beforeRev: String? = nil,
        includeRestorableInfo: Bool? = nil,
        limit: UInt64? = nil,
        mode: Dropbox.FilesListRevisionsMode? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.ListRevisionsHeaders, Dropbox.FilesListRevisionsResult> {
        try await self.contract.files.listRevisions(
            DropboxContracts1.Files.Request.ListRevisions(path: path, beforeRev: beforeRev, includeRestorableInfo: includeRestorableInfo, limit: limit, mode: mode)
        )
    }

    public func lockFileBatchReply(
        entries: [Dropbox.FilesLockFileArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.LockFileBatchHeaders, Dropbox.FilesLockFileBatchResult> {
        try await self.contract.files.lockFileBatch(DropboxContracts1.Files.Request.LockFileBatch(entries: entries))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func moveReply(
        fromPath: String,
        toPath: String,
        allowOwnershipTransfer: Bool? = nil,
        allowSharedFolder: Bool? = nil,
        autorename: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.MoveHeaders, Dropbox.FilesMetadata> {
        try await self.contract.files.move(
            DropboxContracts1.Files.Request.Move(fromPath: fromPath, toPath: toPath, allowOwnershipTransfer: allowOwnershipTransfer, allowSharedFolder: allowSharedFolder, autorename: autorename)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func moveBatchReply(
        entries: [Dropbox.FilesRelocationPath],
        autorename: Bool? = nil,
        allowOwnershipTransfer: Bool? = nil,
        allowSharedFolder: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.MoveBatchHeaders, Dropbox.FilesRelocationBatchLaunch> {
        try await self.contract.files.moveBatch(
            DropboxContracts1.Files.Request.MoveBatch(entries: entries, autorename: autorename, allowOwnershipTransfer: allowOwnershipTransfer, allowSharedFolder: allowSharedFolder)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func moveBatchCheckReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.MoveBatchCheckHeaders, Dropbox.FilesRelocationBatchJobStatus> {
        try await self.contract.files.moveBatchCheck(DropboxContracts1.Files.Request.MoveBatchCheck(asyncJobId: asyncJobId))
    }

    public func moveBatchCheckV2Reply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.MoveBatchCheckV2Headers, Dropbox.FilesRelocationBatchV2JobStatus> {
        try await self.contract.files.moveBatchCheckV2(DropboxContracts1.Files.Request.MoveBatchCheckV2(asyncJobId: asyncJobId))
    }

    public func moveBatchV2Reply(
        entries: [Dropbox.FilesRelocationPath],
        autorename: Bool? = nil,
        allowOwnershipTransfer: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.MoveBatchV2Headers, Dropbox.FilesRelocationBatchV2Launch> {
        try await self.contract.files.moveBatchV2(DropboxContracts1.Files.Request.MoveBatchV2(entries: entries, autorename: autorename, allowOwnershipTransfer: allowOwnershipTransfer))
    }

    public func moveV2Reply(
        fromPath: String,
        toPath: String,
        allowOwnershipTransfer: Bool? = nil,
        allowSharedFolder: Bool? = nil,
        autorename: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.MoveV2Headers, Dropbox.FilesRelocationResult> {
        try await self.contract.files.moveV2(
            DropboxContracts1.Files.Request.MoveV2(fromPath: fromPath, toPath: toPath, allowOwnershipTransfer: allowOwnershipTransfer, allowSharedFolder: allowSharedFolder, autorename: autorename)
        )
    }

    public func permanentlyDeleteReply(
        path: String,
        parentRev: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.PermanentlyDeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.files.permanentlyDelete(DropboxContracts1.Files.Request.PermanentlyDelete(path: path, parentRev: parentRev))
    }

    public func restoreReply(path: String, rev: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.RestoreHeaders, Dropbox.FilesFileMetadata> {
        try await self.contract.files.restore(DropboxContracts1.Files.Request.Restore(path: path, rev: rev))
    }

    public func saveUrlReply(path: String, url: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.SaveUrlHeaders, Dropbox.FilesSaveUrlResult> {
        try await self.contract.files.saveUrl(DropboxContracts1.Files.Request.SaveUrl(path: path, url: url))
    }

    public func saveUrlCheckJobStatusReply(
        asyncJobId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.SaveUrlCheckJobStatusHeaders, Dropbox.FilesSaveUrlJobStatus> {
        try await self.contract.files.saveUrlCheckJobStatus(DropboxContracts1.Files.Request.SaveUrlCheckJobStatus(asyncJobId: asyncJobId))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func searchReply(
        path: String,
        query: String,
        maxResults: UInt64? = nil,
        mode: Dropbox.FilesSearchMode? = nil,
        start: UInt64? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.SearchHeaders, Dropbox.FilesSearchResult> {
        try await self.contract.files.search(DropboxContracts1.Files.Request.Search(path: path, query: query, maxResults: maxResults, mode: mode, start: start))
    }

    public func searchContinueV2Reply(cursor: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.SearchContinueV2Headers, Dropbox.FilesSearchV2Result> {
        try await self.contract.files.searchContinueV2(DropboxContracts1.Files.Request.SearchContinueV2(cursor: cursor))
    }

    public func searchV2Reply(
        query: String,
        includeHighlights: Bool? = nil,
        matchFieldOptions: Dropbox.FilesSearchMatchFieldOptions? = nil,
        options: Dropbox.FilesSearchOptions? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.SearchV2Headers, Dropbox.FilesSearchV2Result> {
        try await self.contract.files.searchV2(DropboxContracts1.Files.Request.SearchV2(query: query, includeHighlights: includeHighlights, matchFieldOptions: matchFieldOptions, options: options))
    }

    public func unlockFileBatchReply(
        entries: [Dropbox.FilesUnlockFileArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.UnlockFileBatchHeaders, Dropbox.FilesLockFileBatchResult> {
        try await self.contract.files.unlockFileBatch(DropboxContracts1.Files.Request.UnlockFileBatch(entries: entries))
    }

    public func uploadReply(
        _ headers: DropboxContracts1.Files.Request.UploadHeaders,
        _ request: [Byte]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.UploadHeaders, Dropbox.FilesFileMetadata> {
        try await self.contract.files.upload(headers, request)
    }
}
