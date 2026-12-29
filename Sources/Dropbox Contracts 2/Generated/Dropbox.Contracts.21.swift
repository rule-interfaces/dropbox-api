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

extension DropboxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Team: Team.Interface, Sendable {
        public protocol Interface {
            var devices: DropboxContracts2.Team.Devices { get }
            var features: DropboxContracts2.Team.Features { get }
            var groups: DropboxContracts2.Team.Groups { get }
            var legalHolds: DropboxContracts2.Team.LegalHolds { get }
            var linkedApps: DropboxContracts2.Team.LinkedApps { get }
            var memberSpaceLimits: DropboxContracts2.Team.MemberSpaceLimits { get }
            var members: DropboxContracts2.Team.Members { get }
            var namespaces: DropboxContracts2.Team.Namespaces { get }
            var properties: DropboxContracts2.Team.Properties { get }
            var reports: DropboxContracts2.Team.Reports { get }
            var sharingAllowlist: DropboxContracts2.Team.SharingAllowlist { get }
            var teamFolder: DropboxContracts2.Team.TeamFolder { get }
            var token: DropboxContracts2.Team.Token { get }
            func getInfo() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Reply.GetInfoHeaders, Dropbox.TeamTeamGetInfoResult>
        }
    }
}

extension DropboxContracts2.Team: HTTP.Interface {}

extension DropboxContracts2.Team.GetInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/get_info"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Reply.GetInfoHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamGetInfoResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Reply.GetInfoHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamGetInfoResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team {
    public enum Reply {}
}

extension DropboxContracts2.Team.Reply {
    public struct GetInfoHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Reply.GetInfoHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Reply.GetInfoHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
