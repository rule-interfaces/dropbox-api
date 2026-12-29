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

extension DropboxContracts1.Paper.Docs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func add(
                _ request: DropboxContracts1.Paper.Docs.Users.Request.Add
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Users.Reply.AddHeaders, [Dropbox.PaperAddPaperDocUserMemberResult]>
            func list(
                _ request: DropboxContracts1.Paper.Docs.Users.Request.List
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Users.Reply.ListHeaders, Dropbox.PaperListUsersOnPaperDocResponse>
            func listContinue(
                _ request: DropboxContracts1.Paper.Docs.Users.Request.ListContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Users.Reply.ListContinueHeaders, Dropbox.PaperListUsersOnPaperDocResponse>
            func remove(
                _ request: DropboxContracts1.Paper.Docs.Users.Request.Remove
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Users.Reply.RemoveHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension DropboxContracts1.Paper.Docs.Users: HTTP.Interface {}

extension DropboxContracts1.Paper.Docs.Users.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/users/add"
        HTTP.Body.json(DropboxContracts1.Paper.Docs.Users.Request.Add.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Users.Reply.AddHeaders>, HTTP.Reply.JSON<[Dropbox.PaperAddPaperDocUserMemberResult].Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Users.Reply.AddHeaders.self), HTTP.Reply.JSON([Dropbox.PaperAddPaperDocUserMemberResult].coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Paper.Docs.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/users/list"
        HTTP.Body.json(DropboxContracts1.Paper.Docs.Users.Request.List.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Users.Reply.ListHeaders>, HTTP.Reply.JSON<Dropbox.PaperListUsersOnPaperDocResponse.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Users.Reply.ListHeaders.self), HTTP.Reply.JSON(Dropbox.PaperListUsersOnPaperDocResponse.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Paper.Docs.Users.ListContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/users/list/continue"
        HTTP.Body.json(DropboxContracts1.Paper.Docs.Users.Request.ListContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Users.Reply.ListContinueHeaders>, HTTP.Reply.JSON<Dropbox.PaperListUsersOnPaperDocResponse.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Users.Reply.ListContinueHeaders.self), HTTP.Reply.JSON(Dropbox.PaperListUsersOnPaperDocResponse.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Paper.Docs.Users.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/users/remove"
        HTTP.Body.json(DropboxContracts1.Paper.Docs.Users.Request.Remove.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.Users.Reply.RemoveHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.Users.Reply.RemoveHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Paper.Docs.Users {
    public enum Request {}
}

extension DropboxContracts1.Paper.Docs.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var docId: String
        public var members: [Dropbox.PaperAddMember]
        public var customMessage: String?
        public var quiet: Bool?

        public init(docId: String, members: [Dropbox.PaperAddMember], customMessage: String? = nil, quiet: Bool? = nil) {
            self.docId = docId
            self.members = members
            self.customMessage = customMessage
            self.quiet = quiet
        }
    }
}

extension DropboxContracts1.Paper.Docs.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var docId: String
        public var filterBy: Dropbox.PaperUserOnPaperDocFilter?
        public var limit: Int32?

        public init(docId: String, filterBy: Dropbox.PaperUserOnPaperDocFilter? = nil, limit: Int32? = nil) {
            self.docId = docId
            self.filterBy = filterBy
            self.limit = limit
        }
    }
}

extension DropboxContracts1.Paper.Docs.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContinue: Hashable, Sendable, JSON.Coded {
        public var docId: String
        public var cursor: String

        public init(docId: String, cursor: String) {
            self.docId = docId
            self.cursor = cursor
        }
    }
}

extension DropboxContracts1.Paper.Docs.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public var docId: String
        public var member: Dropbox.SharingMemberSelectorRequest

        public init(docId: String, member: Dropbox.SharingMemberSelectorRequest) {
            self.docId = docId
            self.member = member
        }
    }
}

extension DropboxContracts1.Paper.Docs.Users {
    public enum Reply {}
}

extension DropboxContracts1.Paper.Docs.Users.Reply {
    public struct AddHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Users.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Users.Reply {
    public struct ListContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Users.Reply {
    public struct RemoveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Users.Reply.AddHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Users.Reply.AddHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Users.Reply.ListHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Users.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Users.Reply.ListContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Users.Reply.ListContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.Users.Reply.RemoveHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.Users.Reply.RemoveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
