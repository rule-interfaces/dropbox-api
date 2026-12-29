import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_7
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
    public struct FolderUsers: FolderUsers.Interface, Sendable {
        public protocol Interface {
            func list(
                _ request: DropboxContracts1.Paper.Docs.FolderUsers.Request.List
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.FolderUsers.Reply.ListHeaders, Dropbox.PaperListUsersOnFolderResponse>
            func listContinue(
                _ request: DropboxContracts1.Paper.Docs.FolderUsers.Request.ListContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.FolderUsers.Reply.ListContinueHeaders, Dropbox.PaperListUsersOnFolderResponse>
        }
    }
}

extension DropboxContracts1.Paper.Docs.FolderUsers: HTTP.Interface {}

extension DropboxContracts1.Paper.Docs.FolderUsers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/folder_users/list"
        HTTP.Body.json(DropboxContracts1.Paper.Docs.FolderUsers.Request.List.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.FolderUsers.Reply.ListHeaders>, HTTP.Reply.JSON<Dropbox.PaperListUsersOnFolderResponse.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.FolderUsers.Reply.ListHeaders.self), HTTP.Reply.JSON(Dropbox.PaperListUsersOnFolderResponse.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Paper.Docs.FolderUsers.ListContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/docs/folder_users/list/continue"
        HTTP.Body.json(DropboxContracts1.Paper.Docs.FolderUsers.Request.ListContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Docs.FolderUsers.Reply.ListContinueHeaders>, HTTP.Reply.JSON<Dropbox.PaperListUsersOnFolderResponse.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Docs.FolderUsers.Reply.ListContinueHeaders.self), HTTP.Reply.JSON(Dropbox.PaperListUsersOnFolderResponse.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Paper.Docs.FolderUsers {
    public enum Request {}
}

extension DropboxContracts1.Paper.Docs.FolderUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var docId: String
        public var limit: Int32?

        public init(docId: String, limit: Int32? = nil) {
            self.docId = docId
            self.limit = limit
        }
    }
}

extension DropboxContracts1.Paper.Docs.FolderUsers.Request {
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

extension DropboxContracts1.Paper.Docs.FolderUsers {
    public enum Reply {}
}

extension DropboxContracts1.Paper.Docs.FolderUsers.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.FolderUsers.Reply {
    public struct ListContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.FolderUsers.Reply.ListHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.FolderUsers.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Docs.FolderUsers.Reply.ListContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Docs.FolderUsers.Reply.ListContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
