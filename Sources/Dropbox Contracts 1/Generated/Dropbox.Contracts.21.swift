public import Byte
import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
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

extension DropboxContracts1.Paper {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Docs: Docs.Interface, Sendable {
        public protocol Interface {
            var folderUsers: DropboxContracts1.Paper.Docs.FolderUsers { get }
            var sharingPolicy: DropboxContracts1.Paper.Docs.SharingPolicy { get }
            var users: DropboxContracts1.Paper.Docs.Users { get }
            func archive(
                _ request: DropboxContracts1.Paper.Docs.Request.Archive
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.ArchiveHeaders, HTTP.Reply.Nothing>
            func create(
                _ headers: DropboxContracts1.Paper.Docs.Request.CreateHeaders,
                _ request: [Byte]
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.CreateHeaders, Dropbox.PaperPaperDocCreateUpdateResult>
            func download(
                _ headers: DropboxContracts1.Paper.Docs.Request.DownloadHeaders
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.DownloadHeaders, [Byte]>
            func getFolderInfo(
                _ request: DropboxContracts1.Paper.Docs.Request.GetFolderInfo
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.GetFolderInfoHeaders, Dropbox.PaperFoldersContainingPaperDoc>
            func getMetadata(
                _ request: Dropbox.PaperGetDocMetadataArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.GetMetadataHeaders, Dropbox.PaperPaperDocGetMetadataResult>
            func list(_ request: Dropbox.PaperListPaperDocsArgs) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.ListHeaders, Dropbox.PaperListPaperDocsResponse>
            func listContinue(
                _ request: DropboxContracts1.Paper.Docs.Request.ListContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.ListContinueHeaders, Dropbox.PaperListPaperDocsResponse>
            func permanentlyDelete(
                _ request: DropboxContracts1.Paper.Docs.Request.PermanentlyDelete
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.PermanentlyDeleteHeaders, HTTP.Reply.Nothing>
            func update(
                _ headers: DropboxContracts1.Paper.Docs.Request.UpdateHeaders,
                _ request: [Byte]
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Reply.UpdateHeaders, Dropbox.PaperPaperDocCreateUpdateResult>
        }
    }
}

extension DropboxContracts1.Paper.Docs: HTTP.Interface {}

extension DropboxContracts1.Paper.Docs.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/archive"
        HTTP.Body.json(DropboxContracts1.Paper.Docs.Request.Archive.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Reply.ArchiveHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Reply.ArchiveHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Paper.Docs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/create"
        HTTP.Header.record(DropboxContracts1.Paper.Docs.Request.CreateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Reply.CreateHeaders>, HTTP.Reply.JSON<Dropbox.PaperPaperDocCreateUpdateResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Reply.CreateHeaders.self), HTTP.Reply.JSON(Dropbox.PaperPaperDocCreateUpdateResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Paper.Docs.Download: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/download"
        HTTP.Header.record(DropboxContracts1.Paper.Docs.Request.DownloadHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Reply.DownloadHeaders>, HTTP.Reply.Octets>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Reply.DownloadHeaders.self), HTTP.Reply.Octets()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Paper.Docs.GetFolderInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/get_folder_info"
        HTTP.Body.json(DropboxContracts1.Paper.Docs.Request.GetFolderInfo.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Reply.GetFolderInfoHeaders>, HTTP.Reply.JSON<Dropbox.PaperFoldersContainingPaperDoc.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Reply.GetFolderInfoHeaders.self), HTTP.Reply.JSON(Dropbox.PaperFoldersContainingPaperDoc.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Paper.Docs.GetMetadata: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/get_metadata"
        HTTP.Body.json(Dropbox.PaperGetDocMetadataArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Reply.GetMetadataHeaders>, HTTP.Reply.JSON<Dropbox.PaperPaperDocGetMetadataResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Reply.GetMetadataHeaders.self), HTTP.Reply.JSON(Dropbox.PaperPaperDocGetMetadataResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Paper.Docs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/list"
        HTTP.Body.json(Dropbox.PaperListPaperDocsArgs.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Reply.ListHeaders>, HTTP.Reply.JSON<Dropbox.PaperListPaperDocsResponse.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Reply.ListHeaders.self), HTTP.Reply.JSON(Dropbox.PaperListPaperDocsResponse.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Paper.Docs.ListContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/list/continue"
        HTTP.Body.json(DropboxContracts1.Paper.Docs.Request.ListContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Reply.ListContinueHeaders>, HTTP.Reply.JSON<Dropbox.PaperListPaperDocsResponse.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Reply.ListContinueHeaders.self), HTTP.Reply.JSON(Dropbox.PaperListPaperDocsResponse.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Paper.Docs.PermanentlyDelete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/permanently_delete"
        HTTP.Body.json(DropboxContracts1.Paper.Docs.Request.PermanentlyDelete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Reply.PermanentlyDeleteHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Reply.PermanentlyDeleteHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Paper.Docs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/update"
        HTTP.Header.record(DropboxContracts1.Paper.Docs.Request.UpdateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Reply.UpdateHeaders>, HTTP.Reply.JSON<Dropbox.PaperPaperDocCreateUpdateResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Dropbox.PaperPaperDocCreateUpdateResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Paper.Docs {
    public enum Request {}
}

extension DropboxContracts1.Paper.Docs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var docId: String

        public init(docId: String) {
            self.docId = docId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.PaperPaperDocCreateArgs

        public init(argument: Dropbox.PaperPaperDocCreateArgs) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Paper.Docs.Request {
    public struct DownloadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.PaperPaperDocExport

        public init(argument: Dropbox.PaperPaperDocExport) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Paper.Docs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFolderInfo: Hashable, Sendable, JSON.Coded {
        public var docId: String

        public init(docId: String) {
            self.docId = docId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts1.Paper.Docs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermanentlyDelete: Hashable, Sendable, JSON.Coded {
        public var docId: String

        public init(docId: String) {
            self.docId = docId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.PaperPaperDocUpdateArgs

        public init(argument: Dropbox.PaperPaperDocUpdateArgs) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Paper.Docs {
    public enum Reply {}
}

extension DropboxContracts1.Paper.Docs.Reply {
    public struct ArchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply {
    public struct DownloadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var result: Dropbox.PaperPaperDocExportResult
        public var requestId: String?

        public init(result: Dropbox.PaperPaperDocExportResult, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply {
    public struct GetFolderInfoHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply {
    public struct GetMetadataHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply {
    public struct ListContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply {
    public struct PermanentlyDeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply.ArchiveHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Reply.ArchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Request.CreateHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.PaperPaperDocCreateArgs>

        public init(argument: JSON.Text<Dropbox.PaperPaperDocCreateArgs>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply.CreateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Request.DownloadHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Request.DownloadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.PaperPaperDocExport>

        public init(argument: JSON.Text<Dropbox.PaperPaperDocExport>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply.DownloadHeaders {
    public static var names: [String] { ["Dropbox-API-Result", "X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(result: values.result.value, requestId: values.requestId)
    }

    public var values: Values { .init(result: .init(result), requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Reply.DownloadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Result")
        public var result: JSON.Text<Dropbox.PaperPaperDocExportResult>
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(result: JSON.Text<Dropbox.PaperPaperDocExportResult>, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply.GetFolderInfoHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Reply.GetFolderInfoHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply.GetMetadataHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Reply.GetMetadataHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply.ListHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply.ListContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Reply.ListContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply.PermanentlyDeleteHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Reply.PermanentlyDeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Request.UpdateHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.PaperPaperDocUpdateArgs>

        public init(argument: JSON.Text<Dropbox.PaperPaperDocUpdateArgs>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Paper.Docs.Reply.UpdateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
