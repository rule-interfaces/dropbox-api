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
import JSON

extension DropboxContracts2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func getAuthenticatedAdmin() async throws(Dropbox.Failure)
                -> HTTP.Reply.Message<DropboxContracts2.Team.Token.Reply.GetAuthenticatedAdminHeaders, Dropbox.TeamTokenGetAuthenticatedAdminResult>
        }
    }
}

extension DropboxContracts2.Team.Token: HTTP.Interface {}

extension DropboxContracts2.Team.Token.GetAuthenticatedAdmin: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/token/get_authenticated_admin"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Token.Reply.GetAuthenticatedAdminHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamTokenGetAuthenticatedAdminResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Token.Reply.GetAuthenticatedAdminHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTokenGetAuthenticatedAdminResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Token {
    public enum Reply {}
}

extension DropboxContracts2.Team.Token.Reply {
    public struct GetAuthenticatedAdminHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Token.Reply.GetAuthenticatedAdminHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Token.Reply.GetAuthenticatedAdminHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
