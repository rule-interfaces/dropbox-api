import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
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
import JSON

extension DropboxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Check: Check.Interface, Sendable {
        public protocol Interface {
            func app(_ request: Dropbox.CheckEchoArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Check.Reply.AppHeaders, Dropbox.CheckEchoResult>
            func user(_ request: Dropbox.CheckEchoArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Check.Reply.UserHeaders, Dropbox.CheckEchoResult>
        }
    }
}

extension DropboxContracts1.Check: HTTP.Interface {}

extension DropboxContracts1.Check.App: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/check/app"
        HTTP.Body.json(Dropbox.CheckEchoArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Check.Reply.AppHeaders>, HTTP.Reply.JSON<Dropbox.CheckEchoResult.Codec>>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Check.Reply.AppHeaders.self), HTTP.Reply.JSON(Dropbox.CheckEchoResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Check.User: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/check/user"
        HTTP.Body.json(Dropbox.CheckEchoArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Check.Reply.UserHeaders>, HTTP.Reply.JSON<Dropbox.CheckEchoResult.Codec>>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Check.Reply.UserHeaders.self), HTTP.Reply.JSON(Dropbox.CheckEchoResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Check {
    public enum Reply {}
}

extension DropboxContracts1.Check.Reply {
    public struct AppHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Check.Reply {
    public struct UserHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Check.Reply.AppHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Check.Reply.AppHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Check.Reply.UserHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Check.Reply.UserHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
