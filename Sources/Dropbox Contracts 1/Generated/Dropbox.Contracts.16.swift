public import Byte
import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import Dropbox_Types_8
public import Form
public import Form_JSON
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DropboxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var alpha: DropboxContracts1.Files.Alpha { get }
            var copyReference: DropboxContracts1.Files.CopyReference { get }
            var paper: DropboxContracts1.Files.Paper { get }
            var properties: DropboxContracts1.Files.Properties { get }
            var tags: DropboxContracts1.Files.Tags { get }
            var uploadSession: DropboxContracts1.Files.UploadSession { get }
            func copy(_ request: DropboxContracts1.Files.Request.Copy) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CopyHeaders, Dropbox.FilesMetadata>
            func copyBatch(
                _ request: DropboxContracts1.Files.Request.CopyBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CopyBatchHeaders, Dropbox.FilesRelocationBatchLaunch>
            func copyBatchCheck(
                _ request: DropboxContracts1.Files.Request.CopyBatchCheck
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CopyBatchCheckHeaders, Dropbox.FilesRelocationBatchJobStatus>
            func copyBatchCheckV2(
                _ request: DropboxContracts1.Files.Request.CopyBatchCheckV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CopyBatchCheckV2Headers, Dropbox.FilesRelocationBatchV2JobStatus>
            func copyBatchV2(
                _ request: DropboxContracts1.Files.Request.CopyBatchV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CopyBatchV2Headers, Dropbox.FilesRelocationBatchV2Launch>
            func copyV2(
                _ request: DropboxContracts1.Files.Request.CopyV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CopyV2Headers, Dropbox.FilesRelocationResult>
            func createFolder(
                _ request: DropboxContracts1.Files.Request.CreateFolder
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CreateFolderHeaders, Dropbox.FilesFolderMetadata>
            func createFolderBatch(
                _ request: DropboxContracts1.Files.Request.CreateFolderBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CreateFolderBatchHeaders, Dropbox.FilesCreateFolderBatchLaunch>
            func createFolderBatchCheck(
                _ request: DropboxContracts1.Files.Request.CreateFolderBatchCheck
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CreateFolderBatchCheckHeaders, Dropbox.FilesCreateFolderBatchJobStatus>
            func createFolderV2(
                _ request: DropboxContracts1.Files.Request.CreateFolderV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.CreateFolderV2Headers, Dropbox.FilesCreateFolderResult>
            func delete(_ request: DropboxContracts1.Files.Request.Delete) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.DeleteHeaders, Dropbox.FilesMetadata>
            func deleteBatch(
                _ request: DropboxContracts1.Files.Request.DeleteBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.DeleteBatchHeaders, Dropbox.FilesDeleteBatchLaunch>
            func deleteBatchCheck(
                _ request: DropboxContracts1.Files.Request.DeleteBatchCheck
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.DeleteBatchCheckHeaders, Dropbox.FilesDeleteBatchJobStatus>
            func deleteV2(
                _ request: DropboxContracts1.Files.Request.DeleteV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.DeleteV2Headers, Dropbox.FilesDeleteResult>
            func download(_ headers: DropboxContracts1.Files.Request.DownloadHeaders) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.DownloadHeaders, [Byte]>
            func downloadZip(
                _ headers: DropboxContracts1.Files.Request.DownloadZipHeaders
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.DownloadZipHeaders, [Byte]>
            func export(_ headers: DropboxContracts1.Files.Request.ExportHeaders) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.ExportHeaders, [Byte]>
            func getFileLockBatch(
                _ request: DropboxContracts1.Files.Request.GetFileLockBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetFileLockBatchHeaders, Dropbox.FilesLockFileBatchResult>
            func getMetadata(
                _ request: DropboxContracts1.Files.Request.GetMetadata
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetMetadataHeaders, Dropbox.FilesMetadata>
            func getPreview(_ headers: DropboxContracts1.Files.Request.GetPreviewHeaders) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetPreviewHeaders, [Byte]>
            func getTemporaryLink(
                _ request: DropboxContracts1.Files.Request.GetTemporaryLink
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetTemporaryLinkHeaders, Dropbox.FilesGetTemporaryLinkResult>
            func getTemporaryUploadLink(
                _ request: DropboxContracts1.Files.Request.GetTemporaryUploadLink
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetTemporaryUploadLinkHeaders, Dropbox.FilesGetTemporaryUploadLinkResult>
            func getThumbnail(
                _ headers: DropboxContracts1.Files.Request.GetThumbnailHeaders
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetThumbnailHeaders, [Byte]>
            func getThumbnailBatch(
                _ request: DropboxContracts1.Files.Request.GetThumbnailBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetThumbnailBatchHeaders, Dropbox.FilesGetThumbnailBatchResult>
            func getThumbnailV2(
                _ headers: DropboxContracts1.Files.Request.GetThumbnailV2Headers
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.GetThumbnailV2Headers, [Byte]>
            func listFolder(
                _ request: DropboxContracts1.Files.Request.ListFolder
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.ListFolderHeaders, Dropbox.FilesListFolderResult>
            func listFolderContinue(
                _ request: DropboxContracts1.Files.Request.ListFolderContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.ListFolderContinueHeaders, Dropbox.FilesListFolderResult>
            func listFolderGetLatestCursor(
                _ request: DropboxContracts1.Files.Request.ListFolderGetLatestCursor
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.ListFolderGetLatestCursorHeaders, Dropbox.FilesListFolderGetLatestCursorResult>
            func listFolderLongpoll(
                _ request: DropboxContracts1.Files.Request.ListFolderLongpoll
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.ListFolderLongpollHeaders, Dropbox.FilesListFolderLongpollResult>
            func listRevisions(
                _ request: DropboxContracts1.Files.Request.ListRevisions
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.ListRevisionsHeaders, Dropbox.FilesListRevisionsResult>
            func lockFileBatch(
                _ request: DropboxContracts1.Files.Request.LockFileBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.LockFileBatchHeaders, Dropbox.FilesLockFileBatchResult>
            func move(_ request: DropboxContracts1.Files.Request.Move) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.MoveHeaders, Dropbox.FilesMetadata>
            func moveBatch(
                _ request: DropboxContracts1.Files.Request.MoveBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.MoveBatchHeaders, Dropbox.FilesRelocationBatchLaunch>
            func moveBatchCheck(
                _ request: DropboxContracts1.Files.Request.MoveBatchCheck
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.MoveBatchCheckHeaders, Dropbox.FilesRelocationBatchJobStatus>
            func moveBatchCheckV2(
                _ request: DropboxContracts1.Files.Request.MoveBatchCheckV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.MoveBatchCheckV2Headers, Dropbox.FilesRelocationBatchV2JobStatus>
            func moveBatchV2(
                _ request: DropboxContracts1.Files.Request.MoveBatchV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.MoveBatchV2Headers, Dropbox.FilesRelocationBatchV2Launch>
            func moveV2(
                _ request: DropboxContracts1.Files.Request.MoveV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.MoveV2Headers, Dropbox.FilesRelocationResult>
            func permanentlyDelete(
                _ request: DropboxContracts1.Files.Request.PermanentlyDelete
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.PermanentlyDeleteHeaders, HTTP.Reply.Nothing>
            func restore(
                _ request: DropboxContracts1.Files.Request.Restore
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.RestoreHeaders, Dropbox.FilesFileMetadata>
            func saveUrl(
                _ request: DropboxContracts1.Files.Request.SaveUrl
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.SaveUrlHeaders, Dropbox.FilesSaveUrlResult>
            func saveUrlCheckJobStatus(
                _ request: DropboxContracts1.Files.Request.SaveUrlCheckJobStatus
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.SaveUrlCheckJobStatusHeaders, Dropbox.FilesSaveUrlJobStatus>
            func search(_ request: DropboxContracts1.Files.Request.Search) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.SearchHeaders, Dropbox.FilesSearchResult>
            func searchContinueV2(
                _ request: DropboxContracts1.Files.Request.SearchContinueV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.SearchContinueV2Headers, Dropbox.FilesSearchV2Result>
            func searchV2(
                _ request: DropboxContracts1.Files.Request.SearchV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.SearchV2Headers, Dropbox.FilesSearchV2Result>
            func unlockFileBatch(
                _ request: DropboxContracts1.Files.Request.UnlockFileBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.UnlockFileBatchHeaders, Dropbox.FilesLockFileBatchResult>
            func upload(
                _ headers: DropboxContracts1.Files.Request.UploadHeaders,
                _ request: [Byte]
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Reply.UploadHeaders, Dropbox.FilesFileMetadata>
        }
    }
}

extension DropboxContracts1.Files: HTTP.Interface {}

extension DropboxContracts1.Files.Copy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/copy"
        HTTP.Body.json(DropboxContracts1.Files.Request.Copy.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.CopyHeaders>, HTTP.Reply.JSON<Dropbox.FilesMetadata.Codec>>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.CopyHeaders.self), HTTP.Reply.JSON(Dropbox.FilesMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.CopyBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/copy_batch"
        HTTP.Body.json(DropboxContracts1.Files.Request.CopyBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.CopyBatchHeaders>, HTTP.Reply.JSON<Dropbox.FilesRelocationBatchLaunch.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.CopyBatchHeaders.self), HTTP.Reply.JSON(Dropbox.FilesRelocationBatchLaunch.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.CopyBatchCheck: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/copy_batch/check"
        HTTP.Body.json(DropboxContracts1.Files.Request.CopyBatchCheck.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.CopyBatchCheckHeaders>, HTTP.Reply.JSON<Dropbox.FilesRelocationBatchJobStatus.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.CopyBatchCheckHeaders.self), HTTP.Reply.JSON(Dropbox.FilesRelocationBatchJobStatus.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.CopyBatchCheckV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/copy_batch/check_v2"
        HTTP.Body.json(DropboxContracts1.Files.Request.CopyBatchCheckV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.CopyBatchCheckV2Headers>, HTTP.Reply.JSON<Dropbox.FilesRelocationBatchV2JobStatus.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.CopyBatchCheckV2Headers.self), HTTP.Reply.JSON(Dropbox.FilesRelocationBatchV2JobStatus.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.CopyBatchV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/copy_batch_v2"
        HTTP.Body.json(DropboxContracts1.Files.Request.CopyBatchV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.CopyBatchV2Headers>, HTTP.Reply.JSON<Dropbox.FilesRelocationBatchV2Launch.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.CopyBatchV2Headers.self), HTTP.Reply.JSON(Dropbox.FilesRelocationBatchV2Launch.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.CopyV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/copy_v2"
        HTTP.Body.json(DropboxContracts1.Files.Request.CopyV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.CopyV2Headers>, HTTP.Reply.JSON<Dropbox.FilesRelocationResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.CopyV2Headers.self), HTTP.Reply.JSON(Dropbox.FilesRelocationResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.CreateFolder: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/create_folder"
        HTTP.Body.json(DropboxContracts1.Files.Request.CreateFolder.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.CreateFolderHeaders>, HTTP.Reply.JSON<Dropbox.FilesFolderMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.CreateFolderHeaders.self), HTTP.Reply.JSON(Dropbox.FilesFolderMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.CreateFolderBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/create_folder_batch"
        HTTP.Body.json(DropboxContracts1.Files.Request.CreateFolderBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.CreateFolderBatchHeaders>, HTTP.Reply.JSON<Dropbox.FilesCreateFolderBatchLaunch.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.CreateFolderBatchHeaders.self), HTTP.Reply.JSON(Dropbox.FilesCreateFolderBatchLaunch.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.CreateFolderBatchCheck: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/create_folder_batch/check"
        HTTP.Body.json(DropboxContracts1.Files.Request.CreateFolderBatchCheck.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.CreateFolderBatchCheckHeaders>, HTTP.Reply.JSON<Dropbox.FilesCreateFolderBatchJobStatus.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.CreateFolderBatchCheckHeaders.self), HTTP.Reply.JSON(Dropbox.FilesCreateFolderBatchJobStatus.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.CreateFolderV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/create_folder_v2"
        HTTP.Body.json(DropboxContracts1.Files.Request.CreateFolderV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.CreateFolderV2Headers>, HTTP.Reply.JSON<Dropbox.FilesCreateFolderResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.CreateFolderV2Headers.self), HTTP.Reply.JSON(Dropbox.FilesCreateFolderResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/delete"
        HTTP.Body.json(DropboxContracts1.Files.Request.Delete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.DeleteHeaders>, HTTP.Reply.JSON<Dropbox.FilesMetadata.Codec>>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.DeleteHeaders.self), HTTP.Reply.JSON(Dropbox.FilesMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.DeleteBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/delete_batch"
        HTTP.Body.json(DropboxContracts1.Files.Request.DeleteBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.DeleteBatchHeaders>, HTTP.Reply.JSON<Dropbox.FilesDeleteBatchLaunch.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.DeleteBatchHeaders.self), HTTP.Reply.JSON(Dropbox.FilesDeleteBatchLaunch.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.DeleteBatchCheck: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/delete_batch/check"
        HTTP.Body.json(DropboxContracts1.Files.Request.DeleteBatchCheck.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.DeleteBatchCheckHeaders>, HTTP.Reply.JSON<Dropbox.FilesDeleteBatchJobStatus.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.DeleteBatchCheckHeaders.self), HTTP.Reply.JSON(Dropbox.FilesDeleteBatchJobStatus.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.DeleteV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/delete_v2"
        HTTP.Body.json(DropboxContracts1.Files.Request.DeleteV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.DeleteV2Headers>, HTTP.Reply.JSON<Dropbox.FilesDeleteResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.DeleteV2Headers.self), HTTP.Reply.JSON(Dropbox.FilesDeleteResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Download: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/download"
        HTTP.Header.record(DropboxContracts1.Files.Request.DownloadHeaders.self)
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.DownloadHeaders>, HTTP.Reply.Octets>, Dropbox.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.DownloadHeaders.self), HTTP.Reply.Octets()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.DownloadZip: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/download_zip"
        HTTP.Header.record(DropboxContracts1.Files.Request.DownloadZipHeaders.self)
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.DownloadZipHeaders>, HTTP.Reply.Octets>, Dropbox.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.DownloadZipHeaders.self), HTTP.Reply.Octets()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Export: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/export"
        HTTP.Header.record(DropboxContracts1.Files.Request.ExportHeaders.self)
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.ExportHeaders>, HTTP.Reply.Octets>, Dropbox.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.ExportHeaders.self), HTTP.Reply.Octets()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.GetFileLockBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/get_file_lock_batch"
        HTTP.Body.json(DropboxContracts1.Files.Request.GetFileLockBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.GetFileLockBatchHeaders>, HTTP.Reply.JSON<Dropbox.FilesLockFileBatchResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.GetFileLockBatchHeaders.self), HTTP.Reply.JSON(Dropbox.FilesLockFileBatchResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.GetMetadata: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/get_metadata"
        HTTP.Body.json(DropboxContracts1.Files.Request.GetMetadata.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.GetMetadataHeaders>, HTTP.Reply.JSON<Dropbox.FilesMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.GetMetadataHeaders.self), HTTP.Reply.JSON(Dropbox.FilesMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.GetPreview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/get_preview"
        HTTP.Header.record(DropboxContracts1.Files.Request.GetPreviewHeaders.self)
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.GetPreviewHeaders>, HTTP.Reply.Octets>, Dropbox.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.GetPreviewHeaders.self), HTTP.Reply.Octets()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.GetTemporaryLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/get_temporary_link"
        HTTP.Body.json(DropboxContracts1.Files.Request.GetTemporaryLink.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.GetTemporaryLinkHeaders>, HTTP.Reply.JSON<Dropbox.FilesGetTemporaryLinkResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.GetTemporaryLinkHeaders.self), HTTP.Reply.JSON(Dropbox.FilesGetTemporaryLinkResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.GetTemporaryUploadLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/get_temporary_upload_link"
        HTTP.Body.json(DropboxContracts1.Files.Request.GetTemporaryUploadLink.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.GetTemporaryUploadLinkHeaders>, HTTP.Reply.JSON<Dropbox.FilesGetTemporaryUploadLinkResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.GetTemporaryUploadLinkHeaders.self), HTTP.Reply.JSON(Dropbox.FilesGetTemporaryUploadLinkResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.GetThumbnail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/get_thumbnail"
        HTTP.Header.record(DropboxContracts1.Files.Request.GetThumbnailHeaders.self)
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.GetThumbnailHeaders>, HTTP.Reply.Octets>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.GetThumbnailHeaders.self), HTTP.Reply.Octets()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.GetThumbnailBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/get_thumbnail_batch"
        HTTP.Body.json(DropboxContracts1.Files.Request.GetThumbnailBatch.self)
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.GetThumbnailBatchHeaders>, HTTP.Reply.JSON<Dropbox.FilesGetThumbnailBatchResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.GetThumbnailBatchHeaders.self), HTTP.Reply.JSON(Dropbox.FilesGetThumbnailBatchResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.GetThumbnailV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/get_thumbnail_v2"
        HTTP.Header.record(DropboxContracts1.Files.Request.GetThumbnailV2Headers.self)
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.GetThumbnailV2Headers>, HTTP.Reply.Octets>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.GetThumbnailV2Headers.self), HTTP.Reply.Octets()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.ListFolder: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/list_folder"
        HTTP.Body.json(DropboxContracts1.Files.Request.ListFolder.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.ListFolderHeaders>, HTTP.Reply.JSON<Dropbox.FilesListFolderResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.ListFolderHeaders.self), HTTP.Reply.JSON(Dropbox.FilesListFolderResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.ListFolderContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/list_folder/continue"
        HTTP.Body.json(DropboxContracts1.Files.Request.ListFolderContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.ListFolderContinueHeaders>, HTTP.Reply.JSON<Dropbox.FilesListFolderResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.ListFolderContinueHeaders.self), HTTP.Reply.JSON(Dropbox.FilesListFolderResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.ListFolderGetLatestCursor: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/list_folder/get_latest_cursor"
        HTTP.Body.json(DropboxContracts1.Files.Request.ListFolderGetLatestCursor.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.ListFolderGetLatestCursorHeaders>,
                HTTP.Reply.JSON<Dropbox.FilesListFolderGetLatestCursorResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.ListFolderGetLatestCursorHeaders.self), HTTP.Reply.JSON(Dropbox.FilesListFolderGetLatestCursorResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.ListFolderLongpoll: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/list_folder/longpoll"
        HTTP.Body.json(DropboxContracts1.Files.Request.ListFolderLongpoll.self)
        HTTP.Target.Origin("https://notify.dropboxapi.com")
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.ListFolderLongpollHeaders>, HTTP.Reply.JSON<Dropbox.FilesListFolderLongpollResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.ListFolderLongpollHeaders.self), HTTP.Reply.JSON(Dropbox.FilesListFolderLongpollResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.ListRevisions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/list_revisions"
        HTTP.Body.json(DropboxContracts1.Files.Request.ListRevisions.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.ListRevisionsHeaders>, HTTP.Reply.JSON<Dropbox.FilesListRevisionsResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.ListRevisionsHeaders.self), HTTP.Reply.JSON(Dropbox.FilesListRevisionsResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.LockFileBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/lock_file_batch"
        HTTP.Body.json(DropboxContracts1.Files.Request.LockFileBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.LockFileBatchHeaders>, HTTP.Reply.JSON<Dropbox.FilesLockFileBatchResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.LockFileBatchHeaders.self), HTTP.Reply.JSON(Dropbox.FilesLockFileBatchResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Move: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/move"
        HTTP.Body.json(DropboxContracts1.Files.Request.Move.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.MoveHeaders>, HTTP.Reply.JSON<Dropbox.FilesMetadata.Codec>>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.MoveHeaders.self), HTTP.Reply.JSON(Dropbox.FilesMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.MoveBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/move_batch"
        HTTP.Body.json(DropboxContracts1.Files.Request.MoveBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.MoveBatchHeaders>, HTTP.Reply.JSON<Dropbox.FilesRelocationBatchLaunch.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.MoveBatchHeaders.self), HTTP.Reply.JSON(Dropbox.FilesRelocationBatchLaunch.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.MoveBatchCheck: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/move_batch/check"
        HTTP.Body.json(DropboxContracts1.Files.Request.MoveBatchCheck.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.MoveBatchCheckHeaders>, HTTP.Reply.JSON<Dropbox.FilesRelocationBatchJobStatus.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.MoveBatchCheckHeaders.self), HTTP.Reply.JSON(Dropbox.FilesRelocationBatchJobStatus.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.MoveBatchCheckV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/move_batch/check_v2"
        HTTP.Body.json(DropboxContracts1.Files.Request.MoveBatchCheckV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.MoveBatchCheckV2Headers>, HTTP.Reply.JSON<Dropbox.FilesRelocationBatchV2JobStatus.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.MoveBatchCheckV2Headers.self), HTTP.Reply.JSON(Dropbox.FilesRelocationBatchV2JobStatus.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.MoveBatchV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/move_batch_v2"
        HTTP.Body.json(DropboxContracts1.Files.Request.MoveBatchV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.MoveBatchV2Headers>, HTTP.Reply.JSON<Dropbox.FilesRelocationBatchV2Launch.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.MoveBatchV2Headers.self), HTTP.Reply.JSON(Dropbox.FilesRelocationBatchV2Launch.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.MoveV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/move_v2"
        HTTP.Body.json(DropboxContracts1.Files.Request.MoveV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.MoveV2Headers>, HTTP.Reply.JSON<Dropbox.FilesRelocationResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.MoveV2Headers.self), HTTP.Reply.JSON(Dropbox.FilesRelocationResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.PermanentlyDelete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/permanently_delete"
        HTTP.Body.json(DropboxContracts1.Files.Request.PermanentlyDelete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.PermanentlyDeleteHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.PermanentlyDeleteHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/restore"
        HTTP.Body.json(DropboxContracts1.Files.Request.Restore.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.RestoreHeaders>, HTTP.Reply.JSON<Dropbox.FilesFileMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.RestoreHeaders.self), HTTP.Reply.JSON(Dropbox.FilesFileMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.SaveUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/save_url"
        HTTP.Body.json(DropboxContracts1.Files.Request.SaveUrl.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.SaveUrlHeaders>, HTTP.Reply.JSON<Dropbox.FilesSaveUrlResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.SaveUrlHeaders.self), HTTP.Reply.JSON(Dropbox.FilesSaveUrlResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.SaveUrlCheckJobStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/save_url/check_job_status"
        HTTP.Body.json(DropboxContracts1.Files.Request.SaveUrlCheckJobStatus.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.SaveUrlCheckJobStatusHeaders>, HTTP.Reply.JSON<Dropbox.FilesSaveUrlJobStatus.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.SaveUrlCheckJobStatusHeaders.self), HTTP.Reply.JSON(Dropbox.FilesSaveUrlJobStatus.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/search"
        HTTP.Body.json(DropboxContracts1.Files.Request.Search.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.SearchHeaders>, HTTP.Reply.JSON<Dropbox.FilesSearchResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.SearchHeaders.self), HTTP.Reply.JSON(Dropbox.FilesSearchResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.SearchContinueV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/search/continue_v2"
        HTTP.Body.json(DropboxContracts1.Files.Request.SearchContinueV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.SearchContinueV2Headers>, HTTP.Reply.JSON<Dropbox.FilesSearchV2Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.SearchContinueV2Headers.self), HTTP.Reply.JSON(Dropbox.FilesSearchV2Result.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.SearchV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/search_v2"
        HTTP.Body.json(DropboxContracts1.Files.Request.SearchV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.SearchV2Headers>, HTTP.Reply.JSON<Dropbox.FilesSearchV2Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.SearchV2Headers.self), HTTP.Reply.JSON(Dropbox.FilesSearchV2Result.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.UnlockFileBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/unlock_file_batch"
        HTTP.Body.json(DropboxContracts1.Files.Request.UnlockFileBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.UnlockFileBatchHeaders>, HTTP.Reply.JSON<Dropbox.FilesLockFileBatchResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.UnlockFileBatchHeaders.self), HTTP.Reply.JSON(Dropbox.FilesLockFileBatchResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/upload"
        HTTP.Header.record(DropboxContracts1.Files.Request.UploadHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Reply.UploadHeaders>, HTTP.Reply.JSON<Dropbox.FilesFileMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Reply.UploadHeaders.self), HTTP.Reply.JSON(Dropbox.FilesFileMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files {
    public enum Request {}
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Copy: Hashable, Sendable, JSON.Coded {
        public var fromPath: String
        public var toPath: String
        public var allowOwnershipTransfer: Bool?
        public var allowSharedFolder: Bool?
        public var autorename: Bool?

        public init(fromPath: String, toPath: String, allowOwnershipTransfer: Bool? = nil, allowSharedFolder: Bool? = nil, autorename: Bool? = nil) {
            self.fromPath = fromPath
            self.toPath = toPath
            self.allowOwnershipTransfer = allowOwnershipTransfer
            self.allowSharedFolder = allowSharedFolder
            self.autorename = autorename
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopyBatch: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesRelocationPath]
        public var autorename: Bool?
        public var allowOwnershipTransfer: Bool?
        public var allowSharedFolder: Bool?

        public init(entries: [Dropbox.FilesRelocationPath], autorename: Bool? = nil, allowOwnershipTransfer: Bool? = nil, allowSharedFolder: Bool? = nil) {
            self.entries = entries
            self.autorename = autorename
            self.allowOwnershipTransfer = allowOwnershipTransfer
            self.allowSharedFolder = allowSharedFolder
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopyBatchCheck: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopyBatchCheckV2: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopyBatchV2: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesRelocationPath]
        public var autorename: Bool?

        public init(entries: [Dropbox.FilesRelocationPath], autorename: Bool? = nil) {
            self.entries = entries
            self.autorename = autorename
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopyV2: Hashable, Sendable, JSON.Coded {
        public var fromPath: String
        public var toPath: String
        public var allowOwnershipTransfer: Bool?
        public var allowSharedFolder: Bool?
        public var autorename: Bool?

        public init(fromPath: String, toPath: String, allowOwnershipTransfer: Bool? = nil, allowSharedFolder: Bool? = nil, autorename: Bool? = nil) {
            self.fromPath = fromPath
            self.toPath = toPath
            self.allowOwnershipTransfer = allowOwnershipTransfer
            self.allowSharedFolder = allowSharedFolder
            self.autorename = autorename
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFolder: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var autorename: Bool?

        public init(path: String, autorename: Bool? = nil) {
            self.path = path
            self.autorename = autorename
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFolderBatch: Hashable, Sendable, JSON.Coded {
        public var paths: [String]
        public var autorename: Bool?
        public var forceAsync: Bool?

        public init(paths: [String], autorename: Bool? = nil, forceAsync: Bool? = nil) {
            self.paths = paths
            self.autorename = autorename
            self.forceAsync = forceAsync
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFolderBatchCheck: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFolderV2: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var autorename: Bool?

        public init(path: String, autorename: Bool? = nil) {
            self.path = path
            self.autorename = autorename
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var parentRev: String?

        public init(path: String, parentRev: String? = nil) {
            self.path = path
            self.parentRev = parentRev
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBatch: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesDeleteArg]

        public init(entries: [Dropbox.FilesDeleteArg]) {
            self.entries = entries
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBatchCheck: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteV2: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var parentRev: String?

        public init(path: String, parentRev: String? = nil) {
            self.path = path
            self.parentRev = parentRev
        }
    }
}

extension DropboxContracts1.Files.Request {
    public struct DownloadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesDownloadArg

        public init(argument: Dropbox.FilesDownloadArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Request {
    public struct DownloadZipHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesDownloadZipArg

        public init(argument: Dropbox.FilesDownloadZipArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Request {
    public struct ExportHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesExportArg

        public init(argument: Dropbox.FilesExportArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFileLockBatch: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesLockFileArg]

        public init(entries: [Dropbox.FilesLockFileArg]) {
            self.entries = entries
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMetadata: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var includeDeleted: Bool?
        public var includeHasExplicitSharedMembers: Bool?
        public var includeMediaInfo: Bool?
        public var includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome?

        public init(
            path: String,
            includeDeleted: Bool? = nil,
            includeHasExplicitSharedMembers: Bool? = nil,
            includeMediaInfo: Bool? = nil,
            includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome? = nil
        ) {
            self.path = path
            self.includeDeleted = includeDeleted
            self.includeHasExplicitSharedMembers = includeHasExplicitSharedMembers
            self.includeMediaInfo = includeMediaInfo
            self.includePropertyGroups = includePropertyGroups
        }
    }
}

extension DropboxContracts1.Files.Request {
    public struct GetPreviewHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesPreviewArg

        public init(argument: Dropbox.FilesPreviewArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTemporaryLink: Hashable, Sendable, JSON.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTemporaryUploadLink: Hashable, Sendable, JSON.Coded {
        public var commitInfo: Dropbox.FilesCommitInfo
        public var duration: Double?

        public init(commitInfo: Dropbox.FilesCommitInfo, duration: Double? = nil) {
            self.commitInfo = commitInfo
            self.duration = duration
        }
    }
}

extension DropboxContracts1.Files.Request {
    public struct GetThumbnailHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesThumbnailArg

        public init(argument: Dropbox.FilesThumbnailArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetThumbnailBatch: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesThumbnailArg]

        public init(entries: [Dropbox.FilesThumbnailArg]) {
            self.entries = entries
        }
    }
}

extension DropboxContracts1.Files.Request {
    public struct GetThumbnailV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesThumbnailV2Arg

        public init(argument: Dropbox.FilesThumbnailV2Arg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFolder: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var includeDeleted: Bool?
        public var includeHasExplicitSharedMembers: Bool?
        public var includeMediaInfo: Bool?
        public var includeMountedFolders: Bool?
        public var includeNonDownloadableFiles: Bool?
        public var includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome?
        public var includeRestorableInfo: Bool?
        public var limit: UInt32?
        public var recursive: Bool?
        public var sharedLink: Dropbox.FilesSharedLink?

        public init(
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
        ) {
            self.path = path
            self.includeDeleted = includeDeleted
            self.includeHasExplicitSharedMembers = includeHasExplicitSharedMembers
            self.includeMediaInfo = includeMediaInfo
            self.includeMountedFolders = includeMountedFolders
            self.includeNonDownloadableFiles = includeNonDownloadableFiles
            self.includePropertyGroups = includePropertyGroups
            self.includeRestorableInfo = includeRestorableInfo
            self.limit = limit
            self.recursive = recursive
            self.sharedLink = sharedLink
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFolderContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFolderGetLatestCursor: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var includeDeleted: Bool?
        public var includeHasExplicitSharedMembers: Bool?
        public var includeMediaInfo: Bool?
        public var includeMountedFolders: Bool?
        public var includeNonDownloadableFiles: Bool?
        public var includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome?
        public var includeRestorableInfo: Bool?
        public var limit: UInt32?
        public var recursive: Bool?
        public var sharedLink: Dropbox.FilesSharedLink?

        public init(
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
        ) {
            self.path = path
            self.includeDeleted = includeDeleted
            self.includeHasExplicitSharedMembers = includeHasExplicitSharedMembers
            self.includeMediaInfo = includeMediaInfo
            self.includeMountedFolders = includeMountedFolders
            self.includeNonDownloadableFiles = includeNonDownloadableFiles
            self.includePropertyGroups = includePropertyGroups
            self.includeRestorableInfo = includeRestorableInfo
            self.limit = limit
            self.recursive = recursive
            self.sharedLink = sharedLink
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFolderLongpoll: Hashable, Sendable, JSON.Coded {
        public var cursor: String
        public var timeout: UInt64?

        public init(cursor: String, timeout: UInt64? = nil) {
            self.cursor = cursor
            self.timeout = timeout
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRevisions: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var beforeRev: String?
        public var includeRestorableInfo: Bool?
        public var limit: UInt64?
        public var mode: Dropbox.FilesListRevisionsMode?

        public init(path: String, beforeRev: String? = nil, includeRestorableInfo: Bool? = nil, limit: UInt64? = nil, mode: Dropbox.FilesListRevisionsMode? = nil) {
            self.path = path
            self.beforeRev = beforeRev
            self.includeRestorableInfo = includeRestorableInfo
            self.limit = limit
            self.mode = mode
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockFileBatch: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesLockFileArg]

        public init(entries: [Dropbox.FilesLockFileArg]) {
            self.entries = entries
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        public var fromPath: String
        public var toPath: String
        public var allowOwnershipTransfer: Bool?
        public var allowSharedFolder: Bool?
        public var autorename: Bool?

        public init(fromPath: String, toPath: String, allowOwnershipTransfer: Bool? = nil, allowSharedFolder: Bool? = nil, autorename: Bool? = nil) {
            self.fromPath = fromPath
            self.toPath = toPath
            self.allowOwnershipTransfer = allowOwnershipTransfer
            self.allowSharedFolder = allowSharedFolder
            self.autorename = autorename
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveBatch: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesRelocationPath]
        public var autorename: Bool?
        public var allowOwnershipTransfer: Bool?
        public var allowSharedFolder: Bool?

        public init(entries: [Dropbox.FilesRelocationPath], autorename: Bool? = nil, allowOwnershipTransfer: Bool? = nil, allowSharedFolder: Bool? = nil) {
            self.entries = entries
            self.autorename = autorename
            self.allowOwnershipTransfer = allowOwnershipTransfer
            self.allowSharedFolder = allowSharedFolder
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveBatchCheck: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveBatchCheckV2: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveBatchV2: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesRelocationPath]
        public var autorename: Bool?
        public var allowOwnershipTransfer: Bool?

        public init(entries: [Dropbox.FilesRelocationPath], autorename: Bool? = nil, allowOwnershipTransfer: Bool? = nil) {
            self.entries = entries
            self.autorename = autorename
            self.allowOwnershipTransfer = allowOwnershipTransfer
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveV2: Hashable, Sendable, JSON.Coded {
        public var fromPath: String
        public var toPath: String
        public var allowOwnershipTransfer: Bool?
        public var allowSharedFolder: Bool?
        public var autorename: Bool?

        public init(fromPath: String, toPath: String, allowOwnershipTransfer: Bool? = nil, allowSharedFolder: Bool? = nil, autorename: Bool? = nil) {
            self.fromPath = fromPath
            self.toPath = toPath
            self.allowOwnershipTransfer = allowOwnershipTransfer
            self.allowSharedFolder = allowSharedFolder
            self.autorename = autorename
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermanentlyDelete: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var parentRev: String?

        public init(path: String, parentRev: String? = nil) {
            self.path = path
            self.parentRev = parentRev
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var rev: String

        public init(path: String, rev: String) {
            self.path = path
            self.rev = rev
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaveUrl: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var url: String

        public init(path: String, url: String) {
            self.path = path
            self.url = url
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaveUrlCheckJobStatus: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var query: String
        public var maxResults: UInt64?
        public var mode: Dropbox.FilesSearchMode?
        public var start: UInt64?

        public init(path: String, query: String, maxResults: UInt64? = nil, mode: Dropbox.FilesSearchMode? = nil, start: UInt64? = nil) {
            self.path = path
            self.query = query
            self.maxResults = maxResults
            self.mode = mode
            self.start = start
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchContinueV2: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchV2: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var includeHighlights: Bool?
        public var matchFieldOptions: Dropbox.FilesSearchMatchFieldOptions?
        public var options: Dropbox.FilesSearchOptions?

        public init(query: String, includeHighlights: Bool? = nil, matchFieldOptions: Dropbox.FilesSearchMatchFieldOptions? = nil, options: Dropbox.FilesSearchOptions? = nil) {
            self.query = query
            self.includeHighlights = includeHighlights
            self.matchFieldOptions = matchFieldOptions
            self.options = options
        }
    }
}

extension DropboxContracts1.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlockFileBatch: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesUnlockFileArg]

        public init(entries: [Dropbox.FilesUnlockFileArg]) {
            self.entries = entries
        }
    }
}

extension DropboxContracts1.Files.Request {
    public struct UploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesUploadArg

        public init(argument: Dropbox.FilesUploadArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files {
    public enum Reply {}
}

extension DropboxContracts1.Files.Reply {
    public struct CopyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct CopyBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct CopyBatchCheckHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct CopyBatchCheckV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct CopyBatchV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct CopyV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct CreateFolderHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct CreateFolderBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct CreateFolderBatchCheckHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct CreateFolderV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct DeleteBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct DeleteBatchCheckHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct DeleteV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct DownloadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var result: Dropbox.FilesFileMetadata
        public var requestId: String?

        public init(result: Dropbox.FilesFileMetadata, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct DownloadZipHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var result: Dropbox.FilesDownloadZipResult
        public var requestId: String?

        public init(result: Dropbox.FilesDownloadZipResult, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct ExportHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var result: Dropbox.FilesExportResult
        public var requestId: String?

        public init(result: Dropbox.FilesExportResult, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct GetFileLockBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct GetMetadataHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct GetPreviewHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var result: Dropbox.FilesFileMetadata
        public var requestId: String?

        public init(result: Dropbox.FilesFileMetadata, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct GetTemporaryLinkHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct GetTemporaryUploadLinkHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct GetThumbnailHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var result: Dropbox.FilesFileMetadata
        public var requestId: String?

        public init(result: Dropbox.FilesFileMetadata, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct GetThumbnailBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct GetThumbnailV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var result: Dropbox.FilesPreviewResult
        public var requestId: String?

        public init(result: Dropbox.FilesPreviewResult, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct ListFolderHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct ListFolderContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct ListFolderGetLatestCursorHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct ListFolderLongpollHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct ListRevisionsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct LockFileBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct MoveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct MoveBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct MoveBatchCheckHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct MoveBatchCheckV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct MoveBatchV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct MoveV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct PermanentlyDeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct RestoreHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct SaveUrlHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct SaveUrlCheckJobStatusHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct SearchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct SearchContinueV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct SearchV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct UnlockFileBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply {
    public struct UploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.CopyHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.CopyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.CopyBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.CopyBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.CopyBatchCheckHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.CopyBatchCheckHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.CopyBatchCheckV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.CopyBatchCheckV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.CopyBatchV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.CopyBatchV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.CopyV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.CopyV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.CreateFolderHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.CreateFolderHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.CreateFolderBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.CreateFolderBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.CreateFolderBatchCheckHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.CreateFolderBatchCheckHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.CreateFolderV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.CreateFolderV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.DeleteHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.DeleteBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.DeleteBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.DeleteBatchCheckHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.DeleteBatchCheckHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.DeleteV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.DeleteV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Request.DownloadHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Request.DownloadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesDownloadArg>

        public init(argument: JSON.Text<Dropbox.FilesDownloadArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Reply.DownloadHeaders {
    public static var names: [String] { ["Dropbox-API-Result", "X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(result: values.result.value, requestId: values.requestId)
    }

    public var values: Values { .init(result: .init(result), requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.DownloadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Result")
        public var result: JSON.Text<Dropbox.FilesFileMetadata>
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(result: JSON.Text<Dropbox.FilesFileMetadata>, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Request.DownloadZipHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Request.DownloadZipHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesDownloadZipArg>

        public init(argument: JSON.Text<Dropbox.FilesDownloadZipArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Reply.DownloadZipHeaders {
    public static var names: [String] { ["Dropbox-API-Result", "X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(result: values.result.value, requestId: values.requestId)
    }

    public var values: Values { .init(result: .init(result), requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.DownloadZipHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Result")
        public var result: JSON.Text<Dropbox.FilesDownloadZipResult>
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(result: JSON.Text<Dropbox.FilesDownloadZipResult>, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Request.ExportHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Request.ExportHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesExportArg>

        public init(argument: JSON.Text<Dropbox.FilesExportArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Reply.ExportHeaders {
    public static var names: [String] { ["Dropbox-API-Result", "X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(result: values.result.value, requestId: values.requestId)
    }

    public var values: Values { .init(result: .init(result), requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.ExportHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Result")
        public var result: JSON.Text<Dropbox.FilesExportResult>
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(result: JSON.Text<Dropbox.FilesExportResult>, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.GetFileLockBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.GetFileLockBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.GetMetadataHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.GetMetadataHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Request.GetPreviewHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Request.GetPreviewHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesPreviewArg>

        public init(argument: JSON.Text<Dropbox.FilesPreviewArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Reply.GetPreviewHeaders {
    public static var names: [String] { ["Dropbox-API-Result", "X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(result: values.result.value, requestId: values.requestId)
    }

    public var values: Values { .init(result: .init(result), requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.GetPreviewHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Result")
        public var result: JSON.Text<Dropbox.FilesFileMetadata>
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(result: JSON.Text<Dropbox.FilesFileMetadata>, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.GetTemporaryLinkHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.GetTemporaryLinkHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.GetTemporaryUploadLinkHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.GetTemporaryUploadLinkHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Request.GetThumbnailHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Request.GetThumbnailHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesThumbnailArg>

        public init(argument: JSON.Text<Dropbox.FilesThumbnailArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Reply.GetThumbnailHeaders {
    public static var names: [String] { ["Dropbox-API-Result", "X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(result: values.result.value, requestId: values.requestId)
    }

    public var values: Values { .init(result: .init(result), requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.GetThumbnailHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Result")
        public var result: JSON.Text<Dropbox.FilesFileMetadata>
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(result: JSON.Text<Dropbox.FilesFileMetadata>, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.GetThumbnailBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.GetThumbnailBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Request.GetThumbnailV2Headers {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Request.GetThumbnailV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesThumbnailV2Arg>

        public init(argument: JSON.Text<Dropbox.FilesThumbnailV2Arg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Reply.GetThumbnailV2Headers {
    public static var names: [String] { ["Dropbox-API-Result", "X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(result: values.result.value, requestId: values.requestId)
    }

    public var values: Values { .init(result: .init(result), requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.GetThumbnailV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Result")
        public var result: JSON.Text<Dropbox.FilesPreviewResult>
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(result: JSON.Text<Dropbox.FilesPreviewResult>, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.ListFolderHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.ListFolderHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.ListFolderContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.ListFolderContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.ListFolderGetLatestCursorHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.ListFolderGetLatestCursorHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.ListFolderLongpollHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.ListFolderLongpollHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.ListRevisionsHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.ListRevisionsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.LockFileBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.LockFileBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.MoveHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.MoveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.MoveBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.MoveBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.MoveBatchCheckHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.MoveBatchCheckHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.MoveBatchCheckV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.MoveBatchCheckV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.MoveBatchV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.MoveBatchV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.MoveV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.MoveV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.PermanentlyDeleteHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.PermanentlyDeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.RestoreHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.RestoreHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.SaveUrlHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.SaveUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.SaveUrlCheckJobStatusHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.SaveUrlCheckJobStatusHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.SearchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.SearchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.SearchContinueV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.SearchContinueV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.SearchV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.SearchV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Reply.UnlockFileBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.UnlockFileBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Request.UploadHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Request.UploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesUploadArg>

        public init(argument: JSON.Text<Dropbox.FilesUploadArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Reply.UploadHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Reply.UploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
