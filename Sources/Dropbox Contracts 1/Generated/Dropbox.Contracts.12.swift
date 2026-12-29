public import Byte
import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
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

extension DropboxContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Paper: Paper.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: DropboxContracts1.Files.Paper.Request.CreateHeaders,
                _ request: [Byte]
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Paper.Reply.CreateHeaders, Dropbox.FilesPaperCreateResult>
            func update(
                _ headers: DropboxContracts1.Files.Paper.Request.UpdateHeaders,
                _ request: [Byte]
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Paper.Reply.UpdateHeaders, Dropbox.FilesPaperUpdateResult>
        }
    }
}

extension DropboxContracts1.Files.Paper: HTTP.Interface {}

extension DropboxContracts1.Files.Paper.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/paper/create"
        HTTP.Header.record(DropboxContracts1.Files.Paper.Request.CreateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Paper.Reply.CreateHeaders>, HTTP.Reply.JSON<Dropbox.FilesPaperCreateResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Paper.Reply.CreateHeaders.self), HTTP.Reply.JSON(Dropbox.FilesPaperCreateResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Paper.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/paper/update"
        HTTP.Header.record(DropboxContracts1.Files.Paper.Request.UpdateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Paper.Reply.UpdateHeaders>, HTTP.Reply.JSON<Dropbox.FilesPaperUpdateResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Paper.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Dropbox.FilesPaperUpdateResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Paper {
    public enum Request {}
}

extension DropboxContracts1.Files.Paper.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesPaperCreateArg

        public init(argument: Dropbox.FilesPaperCreateArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Paper.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.FilesPaperUpdateArg

        public init(argument: Dropbox.FilesPaperUpdateArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Paper {
    public enum Reply {}
}

extension DropboxContracts1.Files.Paper.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Paper.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Paper.Request.CreateHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Paper.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesPaperCreateArg>

        public init(argument: JSON.Text<Dropbox.FilesPaperCreateArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Paper.Reply.CreateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Paper.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Paper.Request.UpdateHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Paper.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.FilesPaperUpdateArg>

        public init(argument: JSON.Text<Dropbox.FilesPaperUpdateArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Files.Paper.Reply.UpdateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Paper.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
