public import Byte
import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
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
    public struct Alpha: Alpha.Interface, Sendable {
        public protocol Interface {
            func getMetadata(
                _ request: DropboxContracts1.Files.Alpha.Request.GetMetadata
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Alpha.Reply.GetMetadataHeaders, Dropbox.FilesMetadata>
            func upload(
                _ headers: DropboxContracts1.Files.Alpha.Request.UploadHeaders,
                _ request: [Byte]
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Alpha.Reply.UploadHeaders, Dropbox.FilesFileMetadata>
        }
    }
}

extension DropboxContracts1.Files.Alpha: HTTP.Interface {}

extension DropboxContracts1.Files.Alpha.GetMetadata: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/alpha/get_metadata"
        HTTP.Body.json(DropboxContracts1.Files.Alpha.Request.GetMetadata.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Alpha.Reply.GetMetadataHeaders>, HTTP.Reply.JSON<Dropbox.FilesMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Alpha.Reply.GetMetadataHeaders.self), HTTP.Reply.JSON(Dropbox.FilesMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Alpha.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/alpha/upload"
        HTTP.Header.record(DropboxContracts1.Files.Alpha.Request.UploadHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Alpha.Reply.UploadHeaders>, HTTP.Reply.JSON<Dropbox.FilesFileMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Alpha.Reply.UploadHeaders.self), HTTP.Reply.JSON(Dropbox.FilesFileMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Alpha {
    public enum Request {}
}

extension DropboxContracts1.Files.Alpha.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMetadata: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var includeDeleted: Bool?
        public var includeHasExplicitSharedMembers: Bool?
        public var includeMediaInfo: Bool?
        public var includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome?
        public var includePropertyTemplates: [String]?

        public init(
            path: String,
            includeDeleted: Bool? = nil,
            includeHasExplicitSharedMembers: Bool? = nil,
            includeMediaInfo: Bool? = nil,
            includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome? = nil,
            includePropertyTemplates: [String]? = nil
        ) {
            self.path = path
            self.includeDeleted = includeDeleted
            self.includeHasExplicitSharedMembers = includeHasExplicitSharedMembers
            self.includeMediaInfo = includeMediaInfo
            self.includePropertyGroups = includePropertyGroups
            self.includePropertyTemplates = includePropertyTemplates
        }
    }
}

extension DropboxContracts1.Files.Alpha.Request {
    public struct UploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesUploadArg

        public init(argument: Dropbox.FilesUploadArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Alpha {
    public enum Reply {}
}

extension DropboxContracts1.Files.Alpha.Reply {
    public struct GetMetadataHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Alpha.Reply {
    public struct UploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Alpha.Reply.GetMetadataHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Alpha.Reply.GetMetadataHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Alpha.Request.UploadHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Alpha.Request.UploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesUploadArg>

        public init(argument: JSON.Text<Dropbox.FilesUploadArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Alpha.Reply.UploadHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Alpha.Reply.UploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
