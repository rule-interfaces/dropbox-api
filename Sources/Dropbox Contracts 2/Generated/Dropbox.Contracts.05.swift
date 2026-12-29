import Coder_Macros
public import Dropbox_Types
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

extension DropboxContracts2.Team.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func add(
                _ request: DropboxContracts2.Team.Groups.Members.Request.Add
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Members.Reply.AddHeaders, Dropbox.TeamGroupMembersChangeResult>
            func list(
                _ request: DropboxContracts2.Team.Groups.Members.Request.List
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Members.Reply.ListHeaders, Dropbox.TeamGroupsMembersListResult>
            func listContinue(
                _ request: DropboxContracts2.Team.Groups.Members.Request.ListContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Members.Reply.ListContinueHeaders, Dropbox.TeamGroupsMembersListResult>
            func remove(
                _ request: DropboxContracts2.Team.Groups.Members.Request.Remove
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Members.Reply.RemoveHeaders, Dropbox.TeamGroupMembersChangeResult>
            func setAccessType(
                _ request: DropboxContracts2.Team.Groups.Members.Request.SetAccessType
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Members.Reply.SetAccessTypeHeaders, [Dropbox.TeamGroupsGetInfoItem]>
        }
    }
}

extension DropboxContracts2.Team.Groups.Members: HTTP.Interface {}

extension DropboxContracts2.Team.Groups.Members.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/groups/members/add"
        HTTP.Body.json(DropboxContracts2.Team.Groups.Members.Request.Add.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Groups.Members.Reply.AddHeaders>, HTTP.Reply.JSON<Dropbox.TeamGroupMembersChangeResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Groups.Members.Reply.AddHeaders.self), HTTP.Reply.JSON(Dropbox.TeamGroupMembersChangeResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Groups.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/groups/members/list"
        HTTP.Body.json(DropboxContracts2.Team.Groups.Members.Request.List.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Groups.Members.Reply.ListHeaders>, HTTP.Reply.JSON<Dropbox.TeamGroupsMembersListResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Groups.Members.Reply.ListHeaders.self), HTTP.Reply.JSON(Dropbox.TeamGroupsMembersListResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Groups.Members.ListContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/groups/members/list/continue"
        HTTP.Body.json(DropboxContracts2.Team.Groups.Members.Request.ListContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Groups.Members.Reply.ListContinueHeaders>, HTTP.Reply.JSON<Dropbox.TeamGroupsMembersListResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Groups.Members.Reply.ListContinueHeaders.self), HTTP.Reply.JSON(Dropbox.TeamGroupsMembersListResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Groups.Members.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/groups/members/remove"
        HTTP.Body.json(DropboxContracts2.Team.Groups.Members.Request.Remove.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Groups.Members.Reply.RemoveHeaders>, HTTP.Reply.JSON<Dropbox.TeamGroupMembersChangeResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Groups.Members.Reply.RemoveHeaders.self), HTTP.Reply.JSON(Dropbox.TeamGroupMembersChangeResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Groups.Members.SetAccessType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/groups/members/set_access_type"
        HTTP.Body.json(DropboxContracts2.Team.Groups.Members.Request.SetAccessType.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Groups.Members.Reply.SetAccessTypeHeaders>, HTTP.Reply.JSON<[Dropbox.TeamGroupsGetInfoItem].Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Groups.Members.Reply.SetAccessTypeHeaders.self), HTTP.Reply.JSON([Dropbox.TeamGroupsGetInfoItem].coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Groups.Members {
    public enum Request {}
}

extension DropboxContracts2.Team.Groups.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var group: Dropbox.TeamGroupSelector
        public var members: [Dropbox.TeamMemberAccess]
        public var returnMembers: Bool?

        public init(group: Dropbox.TeamGroupSelector, members: [Dropbox.TeamMemberAccess], returnMembers: Bool? = nil) {
            self.group = group
            self.members = members
            self.returnMembers = returnMembers
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var group: Dropbox.TeamGroupSelector
        public var limit: UInt32?

        public init(group: Dropbox.TeamGroupSelector, limit: UInt32? = nil) {
            self.group = group
            self.limit = limit
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public var group: Dropbox.TeamGroupSelector
        public var users: [Dropbox.TeamUserSelectorArg]
        public var returnMembers: Bool?

        public init(group: Dropbox.TeamGroupSelector, users: [Dropbox.TeamUserSelectorArg], returnMembers: Bool? = nil) {
            self.group = group
            self.users = users
            self.returnMembers = returnMembers
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetAccessType: Hashable, Sendable, JSON.Coded {
        public var group: Dropbox.TeamGroupSelector
        public var user: Dropbox.TeamUserSelectorArg
        public var accessType: Dropbox.TeamGroupAccessType
        public var returnMembers: Bool?

        public init(group: Dropbox.TeamGroupSelector, user: Dropbox.TeamUserSelectorArg, accessType: Dropbox.TeamGroupAccessType, returnMembers: Bool? = nil) {
            self.group = group
            self.user = user
            self.accessType = accessType
            self.returnMembers = returnMembers
        }
    }
}

extension DropboxContracts2.Team.Groups.Members {
    public enum Reply {}
}

extension DropboxContracts2.Team.Groups.Members.Reply {
    public struct AddHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Reply {
    public struct ListContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Reply {
    public struct RemoveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Reply {
    public struct SetAccessTypeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Reply.AddHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Groups.Members.Reply.AddHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Reply.ListHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Groups.Members.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Reply.ListContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Groups.Members.Reply.ListContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Reply.RemoveHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Groups.Members.Reply.RemoveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Members.Reply.SetAccessTypeHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Groups.Members.Reply.SetAccessTypeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
