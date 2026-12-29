import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_5
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DropboxContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            func add(
                _ request: DropboxContracts1.Files.Properties.Request.Add
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Properties.Reply.AddHeaders, HTTP.Reply.Nothing>
            func overwrite(
                _ request: DropboxContracts1.Files.Properties.Request.Overwrite
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Properties.Reply.OverwriteHeaders, HTTP.Reply.Nothing>
            func update(
                _ request: DropboxContracts1.Files.Properties.Request.Update
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Properties.Reply.UpdateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension DropboxContracts1.Files.Properties: HTTP.Interface {}

extension DropboxContracts1.Files.Properties.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/properties/add"
        HTTP.Body.json(DropboxContracts1.Files.Properties.Request.Add.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Properties.Reply.AddHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Properties.Reply.AddHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Properties.Overwrite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/properties/overwrite"
        HTTP.Body.json(DropboxContracts1.Files.Properties.Request.Overwrite.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Properties.Reply.OverwriteHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Properties.Reply.OverwriteHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Properties.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/files/properties/update"
        HTTP.Body.json(DropboxContracts1.Files.Properties.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Files.Properties.Reply.UpdateHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Files.Properties.Reply.UpdateHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Files.Properties {
    public enum Request {}
}

extension DropboxContracts1.Files.Properties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var propertyGroups: [Dropbox.FilePropertiesPropertyGroup]

        public init(path: String, propertyGroups: [Dropbox.FilePropertiesPropertyGroup]) {
            self.path = path
            self.propertyGroups = propertyGroups
        }
    }
}

extension DropboxContracts1.Files.Properties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overwrite: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var propertyGroups: [Dropbox.FilePropertiesPropertyGroup]

        public init(path: String, propertyGroups: [Dropbox.FilePropertiesPropertyGroup]) {
            self.path = path
            self.propertyGroups = propertyGroups
        }
    }
}

extension DropboxContracts1.Files.Properties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var updatePropertyGroups: [Dropbox.FilePropertiesPropertyGroupUpdate]

        public init(path: String, updatePropertyGroups: [Dropbox.FilePropertiesPropertyGroupUpdate]) {
            self.path = path
            self.updatePropertyGroups = updatePropertyGroups
        }
    }
}

extension DropboxContracts1.Files.Properties {
    public enum Reply {}
}

extension DropboxContracts1.Files.Properties.Reply {
    public struct AddHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Properties.Reply {
    public struct OverwriteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Properties.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Properties.Reply.AddHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Properties.Reply.AddHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Properties.Reply.OverwriteHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Properties.Reply.OverwriteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Files.Properties.Reply.UpdateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Files.Properties.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
