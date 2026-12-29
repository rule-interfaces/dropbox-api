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

extension DropboxContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UploadSession: UploadSession.Interface, Sendable {
        public protocol Interface {
            func append(
                _ headers: DropboxContracts1.Files.UploadSession.Request.AppendHeaders,
                _ request: [Byte]
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.AppendHeaders, HTTP.Reply.Nothing>
            func appendBatch(
                _ headers: DropboxContracts1.Files.UploadSession.Request.AppendBatchHeaders,
                _ request: [Byte]
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.AppendBatchHeaders, Dropbox.FilesUploadSessionAppendBatchResult>
            func appendV2(
                _ headers: DropboxContracts1.Files.UploadSession.Request.AppendV2Headers,
                _ request: [Byte]
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.AppendV2Headers, HTTP.Reply.Nothing>
            func finish(
                _ headers: DropboxContracts1.Files.UploadSession.Request.FinishHeaders,
                _ request: [Byte]
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.FinishHeaders, Dropbox.FilesFileMetadata>
            func finishBatch(
                _ request: DropboxContracts1.Files.UploadSession.Request.FinishBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.FinishBatchHeaders, Dropbox.FilesUploadSessionFinishBatchLaunch>
            func finishBatchCheck(
                _ request: DropboxContracts1.Files.UploadSession.Request.FinishBatchCheck
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.FinishBatchCheckHeaders, Dropbox.FilesUploadSessionFinishBatchJobStatus>
            func finishBatchV2(
                _ request: DropboxContracts1.Files.UploadSession.Request.FinishBatchV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.FinishBatchV2Headers, Dropbox.FilesUploadSessionFinishBatchResult>
            func start(
                _ headers: DropboxContracts1.Files.UploadSession.Request.StartHeaders,
                _ request: [Byte]
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.StartHeaders, Dropbox.FilesUploadSessionStartResult>
            func startBatch(
                _ request: DropboxContracts1.Files.UploadSession.Request.StartBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.UploadSession.Reply.StartBatchHeaders, Dropbox.FilesUploadSessionStartBatchResult>
        }
    }
}

extension DropboxContracts1.Files.UploadSession: HTTP.Interface {}

extension DropboxContracts1.Files.UploadSession.Append: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/upload_session/append"
        HTTP.Header.record(DropboxContracts1.Files.UploadSession.Request.AppendHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.UploadSession.Reply.AppendHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.UploadSession.Reply.AppendHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.UploadSession.AppendBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/upload_session/append_batch"
        HTTP.Header.record(DropboxContracts1.Files.UploadSession.Request.AppendBatchHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.UploadSession.Reply.AppendBatchHeaders>,
                HTTP.Reply.JSON<Dropbox.FilesUploadSessionAppendBatchResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.UploadSession.Reply.AppendBatchHeaders.self), HTTP.Reply.JSON(Dropbox.FilesUploadSessionAppendBatchResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.UploadSession.AppendV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/upload_session/append_v2"
        HTTP.Header.record(DropboxContracts1.Files.UploadSession.Request.AppendV2Headers.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.UploadSession.Reply.AppendV2Headers>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.UploadSession.Reply.AppendV2Headers.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.UploadSession.Finish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/upload_session/finish"
        HTTP.Header.record(DropboxContracts1.Files.UploadSession.Request.FinishHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.UploadSession.Reply.FinishHeaders>, HTTP.Reply.JSON<Dropbox.FilesFileMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.UploadSession.Reply.FinishHeaders.self), HTTP.Reply.JSON(Dropbox.FilesFileMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.UploadSession.FinishBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/upload_session/finish_batch"
        HTTP.Body.json(DropboxContracts1.Files.UploadSession.Request.FinishBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.UploadSession.Reply.FinishBatchHeaders>,
                HTTP.Reply.JSON<Dropbox.FilesUploadSessionFinishBatchLaunch.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.UploadSession.Reply.FinishBatchHeaders.self), HTTP.Reply.JSON(Dropbox.FilesUploadSessionFinishBatchLaunch.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.UploadSession.FinishBatchCheck: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/upload_session/finish_batch/check"
        HTTP.Body.json(DropboxContracts1.Files.UploadSession.Request.FinishBatchCheck.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.UploadSession.Reply.FinishBatchCheckHeaders>,
                HTTP.Reply.JSON<Dropbox.FilesUploadSessionFinishBatchJobStatus.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.UploadSession.Reply.FinishBatchCheckHeaders.self), HTTP.Reply.JSON(Dropbox.FilesUploadSessionFinishBatchJobStatus.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.UploadSession.FinishBatchV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/upload_session/finish_batch_v2"
        HTTP.Body.json(DropboxContracts1.Files.UploadSession.Request.FinishBatchV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.UploadSession.Reply.FinishBatchV2Headers>,
                HTTP.Reply.JSON<Dropbox.FilesUploadSessionFinishBatchResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.UploadSession.Reply.FinishBatchV2Headers.self), HTTP.Reply.JSON(Dropbox.FilesUploadSessionFinishBatchResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.UploadSession.Start: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/upload_session/start"
        HTTP.Header.record(DropboxContracts1.Files.UploadSession.Request.StartHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.UploadSession.Reply.StartHeaders>, HTTP.Reply.JSON<Dropbox.FilesUploadSessionStartResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.UploadSession.Reply.StartHeaders.self), HTTP.Reply.JSON(Dropbox.FilesUploadSessionStartResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.UploadSession.StartBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/upload_session/start_batch"
        HTTP.Body.json(DropboxContracts1.Files.UploadSession.Request.StartBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.UploadSession.Reply.StartBatchHeaders>, HTTP.Reply.JSON<Dropbox.FilesUploadSessionStartBatchResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.UploadSession.Reply.StartBatchHeaders.self), HTTP.Reply.JSON(Dropbox.FilesUploadSessionStartBatchResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.UploadSession {
    public enum Request {}
}

extension DropboxContracts1.Files.UploadSession.Request {
    public struct AppendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesUploadSessionCursor

        public init(argument: Dropbox.FilesUploadSessionCursor) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request {
    public struct AppendBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesUploadSessionAppendBatchArg

        public init(argument: Dropbox.FilesUploadSessionAppendBatchArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request {
    public struct AppendV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesUploadSessionAppendArg

        public init(argument: Dropbox.FilesUploadSessionAppendArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request {
    public struct FinishHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesUploadSessionFinishArg

        public init(argument: Dropbox.FilesUploadSessionFinishArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinishBatch: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesUploadSessionFinishArg]

        public init(entries: [Dropbox.FilesUploadSessionFinishArg]) {
            self.entries = entries
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinishBatchCheck: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinishBatchV2: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesUploadSessionFinishArg]

        public init(entries: [Dropbox.FilesUploadSessionFinishArg]) {
            self.entries = entries
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request {
    public struct StartHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesUploadSessionStartArg

        public init(argument: Dropbox.FilesUploadSessionStartArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartBatch: Hashable, Sendable, JSON.Coded {
        public var numSessions: UInt64
        public var sessionType: Dropbox.FilesUploadSessionType?

        public init(numSessions: UInt64, sessionType: Dropbox.FilesUploadSessionType? = nil) {
            self.numSessions = numSessions
            self.sessionType = sessionType
        }
    }
}

extension DropboxContracts1.Files.UploadSession {
    public enum Reply {}
}

extension DropboxContracts1.Files.UploadSession.Reply {
    public struct AppendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply {
    public struct AppendBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply {
    public struct AppendV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply {
    public struct FinishHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply {
    public struct FinishBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply {
    public struct FinishBatchCheckHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply {
    public struct FinishBatchV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply {
    public struct StartHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply {
    public struct StartBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request.AppendHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Request.AppendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesUploadSessionCursor>

        public init(argument: JSON.Text<Dropbox.FilesUploadSessionCursor>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply.AppendHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Reply.AppendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request.AppendBatchHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Request.AppendBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesUploadSessionAppendBatchArg>

        public init(argument: JSON.Text<Dropbox.FilesUploadSessionAppendBatchArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply.AppendBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Reply.AppendBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request.AppendV2Headers {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Request.AppendV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesUploadSessionAppendArg>

        public init(argument: JSON.Text<Dropbox.FilesUploadSessionAppendArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply.AppendV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Reply.AppendV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request.FinishHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Request.FinishHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesUploadSessionFinishArg>

        public init(argument: JSON.Text<Dropbox.FilesUploadSessionFinishArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply.FinishHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Reply.FinishHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply.FinishBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Reply.FinishBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply.FinishBatchCheckHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Reply.FinishBatchCheckHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply.FinishBatchV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Reply.FinishBatchV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Request.StartHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Request.StartHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesUploadSessionStartArg>

        public init(argument: JSON.Text<Dropbox.FilesUploadSessionStartArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply.StartHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Reply.StartHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.UploadSession.Reply.StartBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.UploadSession.Reply.StartBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
