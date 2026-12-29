import Coder_Macros
public import Dropbox_Types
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
    public struct MemberSpaceLimits: MemberSpaceLimits.Interface, Sendable {
        public protocol Interface {
            var excludedUsers: DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers { get }
            func getCustomQuota(
                _ request: DropboxContracts2.Team.MemberSpaceLimits.Request.GetCustomQuota
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.Reply.GetCustomQuotaHeaders, [Dropbox.TeamCustomQuotaResult]>
            func removeCustomQuota(
                _ request: DropboxContracts2.Team.MemberSpaceLimits.Request.RemoveCustomQuota
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.Reply.RemoveCustomQuotaHeaders, [Dropbox.TeamRemoveCustomQuotaResult]>
            func setCustomQuota(
                _ request: DropboxContracts2.Team.MemberSpaceLimits.Request.SetCustomQuota
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.Reply.SetCustomQuotaHeaders, [Dropbox.TeamCustomQuotaResult]>
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits: HTTP.Interface {}

extension DropboxContracts2.Team.MemberSpaceLimits.GetCustomQuota: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/member_space_limits/get_custom_quota"
        HTTP.Body.json(DropboxContracts2.Team.MemberSpaceLimits.Request.GetCustomQuota.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.MemberSpaceLimits.Reply.GetCustomQuotaHeaders>, HTTP.Reply.JSON<[Dropbox.TeamCustomQuotaResult].Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.MemberSpaceLimits.Reply.GetCustomQuotaHeaders.self), HTTP.Reply.JSON([Dropbox.TeamCustomQuotaResult].coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.RemoveCustomQuota: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/member_space_limits/remove_custom_quota"
        HTTP.Body.json(DropboxContracts2.Team.MemberSpaceLimits.Request.RemoveCustomQuota.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.MemberSpaceLimits.Reply.RemoveCustomQuotaHeaders>,
                HTTP.Reply.JSON<[Dropbox.TeamRemoveCustomQuotaResult].Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.MemberSpaceLimits.Reply.RemoveCustomQuotaHeaders.self), HTTP.Reply.JSON([Dropbox.TeamRemoveCustomQuotaResult].coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.SetCustomQuota: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/member_space_limits/set_custom_quota"
        HTTP.Body.json(DropboxContracts2.Team.MemberSpaceLimits.Request.SetCustomQuota.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.MemberSpaceLimits.Reply.SetCustomQuotaHeaders>, HTTP.Reply.JSON<[Dropbox.TeamCustomQuotaResult].Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.MemberSpaceLimits.Reply.SetCustomQuotaHeaders.self), HTTP.Reply.JSON([Dropbox.TeamCustomQuotaResult].coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits {
    public enum Request {}
}

extension DropboxContracts2.Team.MemberSpaceLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCustomQuota: Hashable, Sendable, JSON.Coded {
        public var users: [Dropbox.TeamUserSelectorArg]

        public init(users: [Dropbox.TeamUserSelectorArg]) {
            self.users = users
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveCustomQuota: Hashable, Sendable, JSON.Coded {
        public var users: [Dropbox.TeamUserSelectorArg]

        public init(users: [Dropbox.TeamUserSelectorArg]) {
            self.users = users
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetCustomQuota: Hashable, Sendable, JSON.Coded {
        public var usersAndQuotas: [Dropbox.TeamUserCustomQuotaArg]

        public init(usersAndQuotas: [Dropbox.TeamUserCustomQuotaArg]) {
            self.usersAndQuotas = usersAndQuotas
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits {
    public enum Reply {}
}

extension DropboxContracts2.Team.MemberSpaceLimits.Reply {
    public struct GetCustomQuotaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.Reply {
    public struct RemoveCustomQuotaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.Reply {
    public struct SetCustomQuotaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.Reply.GetCustomQuotaHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.MemberSpaceLimits.Reply.GetCustomQuotaHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.Reply.RemoveCustomQuotaHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.MemberSpaceLimits.Reply.RemoveCustomQuotaHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.Reply.SetCustomQuotaHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.MemberSpaceLimits.Reply.SetCustomQuotaHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
