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

extension DropboxContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var features: DropboxContracts3.Users.Features { get }
            func getAccount(
                _ request: DropboxContracts3.Users.Request.GetAccount
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.Users.Reply.GetAccountHeaders, Dropbox.UsersBasicAccount>
            func getAccountBatch(
                _ request: DropboxContracts3.Users.Request.GetAccountBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.Users.Reply.GetAccountBatchHeaders, [Dropbox.UsersBasicAccount]>
            func getCurrentAccount() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.Users.Reply.GetCurrentAccountHeaders, Dropbox.UsersFullAccount>
            func getSpaceUsage() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.Users.Reply.GetSpaceUsageHeaders, Dropbox.UsersSpaceUsage>
        }
    }
}

extension DropboxContracts3.Users: HTTP.Interface {}

extension DropboxContracts3.Users.GetAccount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users/get_account"
        HTTP.Body.json(DropboxContracts3.Users.Request.GetAccount.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts3.Users.Reply.GetAccountHeaders>, HTTP.Reply.JSON<Dropbox.UsersBasicAccount.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts3.Users.Reply.GetAccountHeaders.self), HTTP.Reply.JSON(Dropbox.UsersBasicAccount.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts3.Users.GetAccountBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users/get_account_batch"
        HTTP.Body.json(DropboxContracts3.Users.Request.GetAccountBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts3.Users.Reply.GetAccountBatchHeaders>, HTTP.Reply.JSON<[Dropbox.UsersBasicAccount].Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts3.Users.Reply.GetAccountBatchHeaders.self), HTTP.Reply.JSON([Dropbox.UsersBasicAccount].coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts3.Users.GetCurrentAccount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users/get_current_account"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts3.Users.Reply.GetCurrentAccountHeaders>, HTTP.Reply.JSON<Dropbox.UsersFullAccount.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts3.Users.Reply.GetCurrentAccountHeaders.self), HTTP.Reply.JSON(Dropbox.UsersFullAccount.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts3.Users.GetSpaceUsage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/users/get_space_usage"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts3.Users.Reply.GetSpaceUsageHeaders>, HTTP.Reply.JSON<Dropbox.UsersSpaceUsage.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts3.Users.Reply.GetSpaceUsageHeaders.self), HTTP.Reply.JSON(Dropbox.UsersSpaceUsage.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts3.Users {
    public enum Request {}
}

extension DropboxContracts3.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccount: Hashable, Sendable, JSON.Coded {
        public var accountId: String

        public init(accountId: String) {
            self.accountId = accountId
        }
    }
}

extension DropboxContracts3.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountBatch: Hashable, Sendable, JSON.Coded {
        public var accountIds: [String]

        public init(accountIds: [String]) {
            self.accountIds = accountIds
        }
    }
}

extension DropboxContracts3.Users {
    public enum Reply {}
}

extension DropboxContracts3.Users.Reply {
    public struct GetAccountHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts3.Users.Reply {
    public struct GetAccountBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts3.Users.Reply {
    public struct GetCurrentAccountHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts3.Users.Reply {
    public struct GetSpaceUsageHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts3.Users.Reply.GetAccountHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts3.Users.Reply.GetAccountHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts3.Users.Reply.GetAccountBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts3.Users.Reply.GetAccountBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts3.Users.Reply.GetCurrentAccountHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts3.Users.Reply.GetCurrentAccountHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts3.Users.Reply.GetSpaceUsageHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts3.Users.Reply.GetSpaceUsageHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
