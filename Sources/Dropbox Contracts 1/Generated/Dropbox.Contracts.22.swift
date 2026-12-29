import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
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

extension DropboxContracts1.Paper {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: DropboxContracts1.Paper.Folders.Request.Create
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Folders.Reply.CreateHeaders, Dropbox.PaperPaperFolderCreateResult>
        }
    }
}

extension DropboxContracts1.Paper.Folders: HTTP.Interface {}

extension DropboxContracts1.Paper.Folders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/paper/folders/create"
        HTTP.Body.json(DropboxContracts1.Paper.Folders.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Paper.Folders.Reply.CreateHeaders>, HTTP.Reply.JSON<Dropbox.PaperPaperFolderCreateResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Paper.Folders.Reply.CreateHeaders.self), HTTP.Reply.JSON(Dropbox.PaperPaperFolderCreateResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Paper.Folders {
    public enum Request {}
}

extension DropboxContracts1.Paper.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var isTeamFolder: Bool?
        public var parentFolderId: String?

        public init(name: String, isTeamFolder: Bool? = nil, parentFolderId: String? = nil) {
            self.name = name
            self.isTeamFolder = isTeamFolder
            self.parentFolderId = parentFolderId
        }
    }
}

extension DropboxContracts1.Paper.Folders {
    public enum Reply {}
}

extension DropboxContracts1.Paper.Folders.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Paper.Folders.Reply.CreateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Paper.Folders.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
