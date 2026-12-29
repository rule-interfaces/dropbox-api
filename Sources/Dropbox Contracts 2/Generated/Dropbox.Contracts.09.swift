import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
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

extension DropboxContracts2.Team.MemberSpaceLimits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExcludedUsers: ExcludedUsers.Interface, Sendable {
        public protocol Interface {
            func add(
                _ request: Dropbox.TeamExcludedUsersUpdateArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.AddHeaders, Dropbox.TeamExcludedUsersUpdateResult>
            func list(
                _ request: Dropbox.TeamExcludedUsersListArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.ListHeaders, Dropbox.TeamExcludedUsersListResult>
            func listContinue(
                _ request: DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Request.ListContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.ListContinueHeaders, Dropbox.TeamExcludedUsersListResult>
            func remove(
                _ request: Dropbox.TeamExcludedUsersUpdateArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.RemoveHeaders, Dropbox.TeamExcludedUsersUpdateResult>
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers: HTTP.Interface {}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/member_space_limits/excluded_users/add"
        HTTP.Body.json(Dropbox.TeamExcludedUsersUpdateArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.AddHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamExcludedUsersUpdateResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.AddHeaders.self), HTTP.Reply.JSON(Dropbox.TeamExcludedUsersUpdateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/member_space_limits/excluded_users/list"
        HTTP.Body.json(Dropbox.TeamExcludedUsersListArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.ListHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamExcludedUsersListResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.ListHeaders.self), HTTP.Reply.JSON(Dropbox.TeamExcludedUsersListResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.ListContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/member_space_limits/excluded_users/list/continue"
        HTTP.Body.json(DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Request.ListContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.ListContinueHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamExcludedUsersListResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.ListContinueHeaders.self), HTTP.Reply.JSON(Dropbox.TeamExcludedUsersListResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/member_space_limits/excluded_users/remove"
        HTTP.Body.json(Dropbox.TeamExcludedUsersUpdateArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.RemoveHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamExcludedUsersUpdateResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.RemoveHeaders.self), HTTP.Reply.JSON(Dropbox.TeamExcludedUsersUpdateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers {
    public enum Request {}
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers {
    public enum Reply {}
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply {
    public struct AddHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply {
    public struct ListContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply {
    public struct RemoveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.AddHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.AddHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.ListHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.ListContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.ListContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.RemoveHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.RemoveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
