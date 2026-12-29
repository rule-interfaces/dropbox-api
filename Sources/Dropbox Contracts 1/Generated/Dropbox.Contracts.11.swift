import Coder_Macros
public import Dropbox_Types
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

extension DropboxContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CopyReference: CopyReference.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: DropboxContracts1.Files.CopyReference.Request.Get
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.CopyReference.Reply.GetHeaders, Dropbox.FilesGetCopyReferenceResult>
            func save(
                _ request: DropboxContracts1.Files.CopyReference.Request.Save
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.CopyReference.Reply.SaveHeaders, Dropbox.FilesSaveCopyReferenceResult>
        }
    }
}

extension DropboxContracts1.Files.CopyReference: HTTP.Interface {}

extension DropboxContracts1.Files.CopyReference.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/copy_reference/get"
        HTTP.Body.json(DropboxContracts1.Files.CopyReference.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.CopyReference.Reply.GetHeaders>, HTTP.Reply.JSON<Dropbox.FilesGetCopyReferenceResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.CopyReference.Reply.GetHeaders.self), HTTP.Reply.JSON(Dropbox.FilesGetCopyReferenceResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.CopyReference.Save: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/copy_reference/save"
        HTTP.Body.json(DropboxContracts1.Files.CopyReference.Request.Save.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.CopyReference.Reply.SaveHeaders>, HTTP.Reply.JSON<Dropbox.FilesSaveCopyReferenceResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.CopyReference.Reply.SaveHeaders.self), HTTP.Reply.JSON(Dropbox.FilesSaveCopyReferenceResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Files.CopyReference {
    public enum Request {}
}

extension DropboxContracts1.Files.CopyReference.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension DropboxContracts1.Files.CopyReference.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Save: Hashable, Sendable, JSON.Coded {
        public var copyReference: String
        public var path: String

        public init(copyReference: String, path: String) {
            self.copyReference = copyReference
            self.path = path
        }
    }
}

extension DropboxContracts1.Files.CopyReference {
    public enum Reply {}
}

extension DropboxContracts1.Files.CopyReference.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.CopyReference.Reply {
    public struct SaveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.CopyReference.Reply.GetHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.CopyReference.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.CopyReference.Reply.SaveHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.CopyReference.Reply.SaveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
