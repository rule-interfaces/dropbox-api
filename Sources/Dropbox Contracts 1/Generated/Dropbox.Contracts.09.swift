import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import Dropbox_Types_8
public import Form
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
    public struct FileRequests: FileRequests.Interface, Sendable {
        public protocol Interface {
            func count() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.CountHeaders, Dropbox.FileRequestsCountFileRequestsResult>
            func create(
                _ request: DropboxContracts1.FileRequests.Request.Create
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.CreateHeaders, Dropbox.FileRequestsFileRequest>
            func delete(
                _ request: DropboxContracts1.FileRequests.Request.Delete
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.DeleteHeaders, Dropbox.FileRequestsDeleteFileRequestsResult>
            func deleteAllClosed() async throws(Dropbox.Failure)
                -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.DeleteAllClosedHeaders, Dropbox.FileRequestsDeleteAllClosedFileRequestsResult>
            func get(
                _ request: DropboxContracts1.FileRequests.Request.Get
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.GetHeaders, Dropbox.FileRequestsFileRequest>
            func list() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.ListHeaders, Dropbox.FileRequestsListFileRequestsResult>
            func listContinue(
                _ request: DropboxContracts1.FileRequests.Request.ListContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.ListContinueHeaders, Dropbox.FileRequestsListFileRequestsV2Result>
            func listV2(
                _ request: Dropbox.FileRequestsListFileRequestsArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.ListV2Headers, Dropbox.FileRequestsListFileRequestsV2Result>
            func update(
                _ request: DropboxContracts1.FileRequests.Request.Update
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileRequests.Reply.UpdateHeaders, Dropbox.FileRequestsFileRequest>
        }
    }
}

extension DropboxContracts1.FileRequests: HTTP.Interface {}

extension DropboxContracts1.FileRequests.Count: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_requests/count"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileRequests.Reply.CountHeaders>, HTTP.Reply.JSON<Dropbox.FileRequestsCountFileRequestsResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileRequests.Reply.CountHeaders.self), HTTP.Reply.JSON(Dropbox.FileRequestsCountFileRequestsResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileRequests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_requests/create"
        HTTP.Body.json(DropboxContracts1.FileRequests.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileRequests.Reply.CreateHeaders>, HTTP.Reply.JSON<Dropbox.FileRequestsFileRequest.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileRequests.Reply.CreateHeaders.self), HTTP.Reply.JSON(Dropbox.FileRequestsFileRequest.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.FileRequests.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_requests/delete"
        HTTP.Body.json(DropboxContracts1.FileRequests.Request.Delete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileRequests.Reply.DeleteHeaders>, HTTP.Reply.JSON<Dropbox.FileRequestsDeleteFileRequestsResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileRequests.Reply.DeleteHeaders.self), HTTP.Reply.JSON(Dropbox.FileRequestsDeleteFileRequestsResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileRequests.DeleteAllClosed: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_requests/delete_all_closed"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileRequests.Reply.DeleteAllClosedHeaders>,
                HTTP.Reply.JSON<Dropbox.FileRequestsDeleteAllClosedFileRequestsResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileRequests.Reply.DeleteAllClosedHeaders.self), HTTP.Reply.JSON(Dropbox.FileRequestsDeleteAllClosedFileRequestsResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileRequests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_requests/get"
        HTTP.Body.json(DropboxContracts1.FileRequests.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileRequests.Reply.GetHeaders>, HTTP.Reply.JSON<Dropbox.FileRequestsFileRequest.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileRequests.Reply.GetHeaders.self), HTTP.Reply.JSON(Dropbox.FileRequestsFileRequest.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.FileRequests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_requests/list"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileRequests.Reply.ListHeaders>, HTTP.Reply.JSON<Dropbox.FileRequestsListFileRequestsResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileRequests.Reply.ListHeaders.self), HTTP.Reply.JSON(Dropbox.FileRequestsListFileRequestsResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileRequests.ListContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_requests/list/continue"
        HTTP.Body.json(DropboxContracts1.FileRequests.Request.ListContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileRequests.Reply.ListContinueHeaders>, HTTP.Reply.JSON<Dropbox.FileRequestsListFileRequestsV2Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileRequests.Reply.ListContinueHeaders.self), HTTP.Reply.JSON(Dropbox.FileRequestsListFileRequestsV2Result.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileRequests.ListV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_requests/list_v2"
        HTTP.Body.json(Dropbox.FileRequestsListFileRequestsArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileRequests.Reply.ListV2Headers>, HTTP.Reply.JSON<Dropbox.FileRequestsListFileRequestsV2Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileRequests.Reply.ListV2Headers.self), HTTP.Reply.JSON(Dropbox.FileRequestsListFileRequestsV2Result.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileRequests.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_requests/update"
        HTTP.Body.json(DropboxContracts1.FileRequests.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileRequests.Reply.UpdateHeaders>, HTTP.Reply.JSON<Dropbox.FileRequestsFileRequest.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileRequests.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Dropbox.FileRequestsFileRequest.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.FileRequests {
    public enum Request {}
}

extension DropboxContracts1.FileRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destination: String
        public var title: String
        public var deadline: Dropbox.FileRequestsFileRequestDeadlineRequest?
        public var description: String?
        public var open: Bool?
        public var videoProjectId: String?

        public init(destination: String, title: String, deadline: Dropbox.FileRequestsFileRequestDeadlineRequest? = nil, description: String? = nil, open: Bool? = nil, videoProjectId: String? = nil) {
            self.destination = destination
            self.title = title
            self.deadline = deadline
            self.description = description
            self.open = open
            self.videoProjectId = videoProjectId
        }
    }
}

extension DropboxContracts1.FileRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var ids: [String]

        public init(ids: [String]) {
            self.ids = ids
        }
    }
}

extension DropboxContracts1.FileRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension DropboxContracts1.FileRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts1.FileRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deadline: Dropbox.FileRequestsUpdateFileRequestDeadline?
        public var description: String?
        public var destination: String?
        public var open: Bool?
        public var title: String?

        public init(id: String, deadline: Dropbox.FileRequestsUpdateFileRequestDeadline? = nil, description: String? = nil, destination: String? = nil, open: Bool? = nil, title: String? = nil) {
            self.id = id
            self.deadline = deadline
            self.description = description
            self.destination = destination
            self.open = open
            self.title = title
        }
    }
}

extension DropboxContracts1.FileRequests {
    public enum Reply {}
}

extension DropboxContracts1.FileRequests.Reply {
    public struct CountHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply {
    public struct DeleteAllClosedHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply {
    public struct ListContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply {
    public struct ListV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply.CountHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileRequests.Reply.CountHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply.CreateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileRequests.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply.DeleteHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileRequests.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply.DeleteAllClosedHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileRequests.Reply.DeleteAllClosedHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply.GetHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileRequests.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply.ListHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileRequests.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply.ListContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileRequests.Reply.ListContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply.ListV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileRequests.Reply.ListV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileRequests.Reply.UpdateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileRequests.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
