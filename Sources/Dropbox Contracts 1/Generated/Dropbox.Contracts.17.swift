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

extension DropboxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Openid: Openid.Interface, Sendable {
        public protocol Interface {
            func userinfo(_ request: JSON) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Openid.Reply.UserinfoHeaders, Dropbox.OpenidUserInfoResult>
        }
    }
}

extension DropboxContracts1.Openid: HTTP.Interface {}

extension DropboxContracts1.Openid.Userinfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/openid/userinfo"
        HTTP.Body.json(JSON.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Openid.Reply.UserinfoHeaders>, HTTP.Reply.JSON<Dropbox.OpenidUserInfoResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Openid.Reply.UserinfoHeaders.self), HTTP.Reply.JSON(Dropbox.OpenidUserInfoResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Openid {
    public enum Reply {}
}

extension DropboxContracts1.Openid.Reply {
    public struct UserinfoHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Openid.Reply.UserinfoHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Openid.Reply.UserinfoHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
