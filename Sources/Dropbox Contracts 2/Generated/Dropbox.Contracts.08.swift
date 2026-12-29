import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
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

extension DropboxContracts2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LinkedApps: LinkedApps.Interface, Sendable {
        public protocol Interface {
            func listMemberLinkedApps(
                _ request: DropboxContracts2.Team.LinkedApps.Request.ListMemberLinkedApps
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LinkedApps.Reply.ListMemberLinkedAppsHeaders, Dropbox.TeamListMemberAppsResult>
            func listMembersLinkedApps(
                _ request: Dropbox.TeamListMembersAppsArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LinkedApps.Reply.ListMembersLinkedAppsHeaders, Dropbox.TeamListMembersAppsResult>
            func listTeamLinkedApps(
                _ request: Dropbox.TeamListTeamAppsArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LinkedApps.Reply.ListTeamLinkedAppsHeaders, Dropbox.TeamListTeamAppsResult>
            func revokeLinkedApp(
                _ request: DropboxContracts2.Team.LinkedApps.Request.RevokeLinkedApp
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LinkedApps.Reply.RevokeLinkedAppHeaders, HTTP.Reply.Nothing>
            func revokeLinkedAppBatch(
                _ request: DropboxContracts2.Team.LinkedApps.Request.RevokeLinkedAppBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LinkedApps.Reply.RevokeLinkedAppBatchHeaders, Dropbox.TeamRevokeLinkedAppBatchResult>
        }
    }
}

extension DropboxContracts2.Team.LinkedApps: HTTP.Interface {}

extension DropboxContracts2.Team.LinkedApps.ListMemberLinkedApps: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/linked_apps/list_member_linked_apps"
        HTTP.Body.json(DropboxContracts2.Team.LinkedApps.Request.ListMemberLinkedApps.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.LinkedApps.Reply.ListMemberLinkedAppsHeaders>, HTTP.Reply.JSON<Dropbox.TeamListMemberAppsResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.LinkedApps.Reply.ListMemberLinkedAppsHeaders.self), HTTP.Reply.JSON(Dropbox.TeamListMemberAppsResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.LinkedApps.ListMembersLinkedApps: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/linked_apps/list_members_linked_apps"
        HTTP.Body.json(Dropbox.TeamListMembersAppsArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.LinkedApps.Reply.ListMembersLinkedAppsHeaders>, HTTP.Reply.JSON<Dropbox.TeamListMembersAppsResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.LinkedApps.Reply.ListMembersLinkedAppsHeaders.self), HTTP.Reply.JSON(Dropbox.TeamListMembersAppsResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.LinkedApps.ListTeamLinkedApps: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/linked_apps/list_team_linked_apps"
        HTTP.Body.json(Dropbox.TeamListTeamAppsArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.LinkedApps.Reply.ListTeamLinkedAppsHeaders>, HTTP.Reply.JSON<Dropbox.TeamListTeamAppsResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.LinkedApps.Reply.ListTeamLinkedAppsHeaders.self), HTTP.Reply.JSON(Dropbox.TeamListTeamAppsResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.LinkedApps.RevokeLinkedApp: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/linked_apps/revoke_linked_app"
        HTTP.Body.json(DropboxContracts2.Team.LinkedApps.Request.RevokeLinkedApp.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.LinkedApps.Reply.RevokeLinkedAppHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.LinkedApps.Reply.RevokeLinkedAppHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.LinkedApps.RevokeLinkedAppBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/linked_apps/revoke_linked_app_batch"
        HTTP.Body.json(DropboxContracts2.Team.LinkedApps.Request.RevokeLinkedAppBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.LinkedApps.Reply.RevokeLinkedAppBatchHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamRevokeLinkedAppBatchResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.LinkedApps.Reply.RevokeLinkedAppBatchHeaders.self), HTTP.Reply.JSON(Dropbox.TeamRevokeLinkedAppBatchResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.LinkedApps {
    public enum Request {}
}

extension DropboxContracts2.Team.LinkedApps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMemberLinkedApps: Hashable, Sendable, JSON.Coded {
        public var teamMemberId: String

        public init(teamMemberId: String) {
            self.teamMemberId = teamMemberId
        }
    }
}

extension DropboxContracts2.Team.LinkedApps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeLinkedApp: Hashable, Sendable, JSON.Coded {
        public var appId: String
        public var teamMemberId: String
        public var keepAppFolder: Bool?

        public init(appId: String, teamMemberId: String, keepAppFolder: Bool? = nil) {
            self.appId = appId
            self.teamMemberId = teamMemberId
            self.keepAppFolder = keepAppFolder
        }
    }
}

extension DropboxContracts2.Team.LinkedApps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeLinkedAppBatch: Hashable, Sendable, JSON.Coded {
        public var revokeLinkedApp: [Dropbox.TeamRevokeLinkedApiAppArg]

        public init(revokeLinkedApp: [Dropbox.TeamRevokeLinkedApiAppArg]) {
            self.revokeLinkedApp = revokeLinkedApp
        }
    }
}

extension DropboxContracts2.Team.LinkedApps {
    public enum Reply {}
}

extension DropboxContracts2.Team.LinkedApps.Reply {
    public struct ListMemberLinkedAppsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LinkedApps.Reply {
    public struct ListMembersLinkedAppsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LinkedApps.Reply {
    public struct ListTeamLinkedAppsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LinkedApps.Reply {
    public struct RevokeLinkedAppHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LinkedApps.Reply {
    public struct RevokeLinkedAppBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LinkedApps.Reply.ListMemberLinkedAppsHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.LinkedApps.Reply.ListMemberLinkedAppsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LinkedApps.Reply.ListMembersLinkedAppsHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.LinkedApps.Reply.ListMembersLinkedAppsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LinkedApps.Reply.ListTeamLinkedAppsHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.LinkedApps.Reply.ListTeamLinkedAppsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LinkedApps.Reply.RevokeLinkedAppHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.LinkedApps.Reply.RevokeLinkedAppHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LinkedApps.Reply.RevokeLinkedAppBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.LinkedApps.Reply.RevokeLinkedAppBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
