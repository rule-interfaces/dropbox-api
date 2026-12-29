import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_7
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

extension DropboxContracts1.Paper.Docs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SharingPolicy: SharingPolicy.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: DropboxContracts1.Paper.Docs.SharingPolicy.Request.Get
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.SharingPolicy.Reply.GetHeaders, Dropbox.PaperSharingPolicy>
            func set(
                _ request: DropboxContracts1.Paper.Docs.SharingPolicy.Request.Set
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.SharingPolicy.Reply.SetHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension DropboxContracts1.Paper.Docs.SharingPolicy: HTTP.Interface {}

extension DropboxContracts1.Paper.Docs.SharingPolicy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/sharing_policy/get"
        HTTP.Body.json(DropboxContracts1.Paper.Docs.SharingPolicy.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.SharingPolicy.Reply.GetHeaders>, HTTP.Reply.JSON<Dropbox.PaperSharingPolicy.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.SharingPolicy.Reply.GetHeaders.self), HTTP.Reply.JSON(Dropbox.PaperSharingPolicy.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Paper.Docs.SharingPolicy.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/sharing_policy/set"
        HTTP.Body.json(DropboxContracts1.Paper.Docs.SharingPolicy.Request.Set.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.SharingPolicy.Reply.SetHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.SharingPolicy.Reply.SetHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Paper.Docs.SharingPolicy {
    public enum Request {}
}

extension DropboxContracts1.Paper.Docs.SharingPolicy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var docId: String

        public init(docId: String) {
            self.docId = docId
        }
    }
}

extension DropboxContracts1.Paper.Docs.SharingPolicy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var docId: String
        public var sharingPolicy: Dropbox.PaperSharingPolicy

        public init(docId: String, sharingPolicy: Dropbox.PaperSharingPolicy) {
            self.docId = docId
            self.sharingPolicy = sharingPolicy
        }
    }
}

extension DropboxContracts1.Paper.Docs.SharingPolicy {
    public enum Reply {}
}

extension DropboxContracts1.Paper.Docs.SharingPolicy.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.SharingPolicy.Reply {
    public struct SetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.SharingPolicy.Reply.GetHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.SharingPolicy.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.SharingPolicy.Reply.SetHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.SharingPolicy.Reply.SetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
