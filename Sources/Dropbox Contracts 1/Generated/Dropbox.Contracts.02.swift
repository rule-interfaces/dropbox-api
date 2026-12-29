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
public import JSON
public import JSON_Macros

extension DropboxContracts1.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func fromOauth1(
                _ request: DropboxContracts1.Auth.Token.Request.FromOauth1
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Auth.Token.Reply.FromOauth1Headers, Dropbox.AuthTokenFromOAuth1Result>
            func revoke() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Auth.Token.Reply.RevokeHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension DropboxContracts1.Auth.Token: HTTP.Interface {}

extension DropboxContracts1.Auth.Token.FromOauth1: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/auth/token/from_oauth1"
        HTTP.Body.json(DropboxContracts1.Auth.Token.Request.FromOauth1.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Auth.Token.Reply.FromOauth1Headers>, HTTP.Reply.JSON<Dropbox.AuthTokenFromOAuth1Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Auth.Token.Reply.FromOauth1Headers.self), HTTP.Reply.JSON(Dropbox.AuthTokenFromOAuth1Result.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Auth.Token.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/auth/token/revoke"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Auth.Token.Reply.RevokeHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Auth.Token.Reply.RevokeHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Auth.Token {
    public enum Request {}
}

extension DropboxContracts1.Auth.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FromOauth1: Hashable, Sendable, JSON.Coded {
        public var oauth1Token: String
        public var oauth1TokenSecret: String

        public init(oauth1Token: String, oauth1TokenSecret: String) {
            self.oauth1Token = oauth1Token
            self.oauth1TokenSecret = oauth1TokenSecret
        }
    }
}

extension DropboxContracts1.Auth.Token {
    public enum Reply {}
}

extension DropboxContracts1.Auth.Token.Reply {
    public struct FromOauth1Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Auth.Token.Reply {
    public struct RevokeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Auth.Token.Reply.FromOauth1Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Auth.Token.Reply.FromOauth1Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Auth.Token.Reply.RevokeHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Auth.Token.Reply.RevokeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
