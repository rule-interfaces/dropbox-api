import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_5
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
    public struct SharingAllowlist: SharingAllowlist.Interface, Sendable {
        public protocol Interface {
            func add(_ request: Dropbox.TeamSharingAllowlistAddArgs) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.SharingAllowlist.Reply.AddHeaders, JSON>
            func list(
                _ request: Dropbox.TeamSharingAllowlistListArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.SharingAllowlist.Reply.ListHeaders, Dropbox.TeamSharingAllowlistListResponse>
            func listContinue(
                _ request: DropboxContracts2.Team.SharingAllowlist.Request.ListContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.SharingAllowlist.Reply.ListContinueHeaders, Dropbox.TeamSharingAllowlistListResponse>
            func remove(_ request: Dropbox.TeamSharingAllowlistRemoveArgs) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.SharingAllowlist.Reply.RemoveHeaders, JSON>
        }
    }
}

extension DropboxContracts2.Team.SharingAllowlist: HTTP.Interface {}

extension DropboxContracts2.Team.SharingAllowlist.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/sharing_allowlist/add"
        HTTP.Body.json(Dropbox.TeamSharingAllowlistAddArgs.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.SharingAllowlist.Reply.AddHeaders>, HTTP.Reply.JSON<JSON.Codec>>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.SharingAllowlist.Reply.AddHeaders.self), HTTP.Reply.JSON(JSON.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.SharingAllowlist.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/sharing_allowlist/list"
        HTTP.Body.json(Dropbox.TeamSharingAllowlistListArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.SharingAllowlist.Reply.ListHeaders>, HTTP.Reply.JSON<Dropbox.TeamSharingAllowlistListResponse.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.SharingAllowlist.Reply.ListHeaders.self), HTTP.Reply.JSON(Dropbox.TeamSharingAllowlistListResponse.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.SharingAllowlist.ListContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/sharing_allowlist/list/continue"
        HTTP.Body.json(DropboxContracts2.Team.SharingAllowlist.Request.ListContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.SharingAllowlist.Reply.ListContinueHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamSharingAllowlistListResponse.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.SharingAllowlist.Reply.ListContinueHeaders.self), HTTP.Reply.JSON(Dropbox.TeamSharingAllowlistListResponse.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.SharingAllowlist.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/sharing_allowlist/remove"
        HTTP.Body.json(Dropbox.TeamSharingAllowlistRemoveArgs.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.SharingAllowlist.Reply.RemoveHeaders>, HTTP.Reply.JSON<JSON.Codec>>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.SharingAllowlist.Reply.RemoveHeaders.self), HTTP.Reply.JSON(JSON.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.SharingAllowlist {
    public enum Request {}
}

extension DropboxContracts2.Team.SharingAllowlist.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Team.SharingAllowlist {
    public enum Reply {}
}

extension DropboxContracts2.Team.SharingAllowlist.Reply {
    public struct AddHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.SharingAllowlist.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.SharingAllowlist.Reply {
    public struct ListContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.SharingAllowlist.Reply {
    public struct RemoveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.SharingAllowlist.Reply.AddHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.SharingAllowlist.Reply.AddHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.SharingAllowlist.Reply.ListHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.SharingAllowlist.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.SharingAllowlist.Reply.ListContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.SharingAllowlist.Reply.ListContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.SharingAllowlist.Reply.RemoveHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.SharingAllowlist.Reply.RemoveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
