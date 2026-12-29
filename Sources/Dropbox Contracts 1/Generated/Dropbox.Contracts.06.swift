import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_5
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

extension DropboxContracts1.FileProperties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            func add(
                _ request: DropboxContracts1.FileProperties.Properties.Request.Add
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Properties.Reply.AddHeaders, HTTP.Reply.Nothing>
            func overwrite(
                _ request: DropboxContracts1.FileProperties.Properties.Request.Overwrite
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Properties.Reply.OverwriteHeaders, HTTP.Reply.Nothing>
            func remove(
                _ request: DropboxContracts1.FileProperties.Properties.Request.Remove
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Properties.Reply.RemoveHeaders, HTTP.Reply.Nothing>
            func search(
                _ request: DropboxContracts1.FileProperties.Properties.Request.Search
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Properties.Reply.SearchHeaders, Dropbox.FilePropertiesPropertiesSearchResult>
            func searchContinue(
                _ request: DropboxContracts1.FileProperties.Properties.Request.SearchContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Properties.Reply.SearchContinueHeaders, Dropbox.FilePropertiesPropertiesSearchResult>
            func update(
                _ request: DropboxContracts1.FileProperties.Properties.Request.Update
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Properties.Reply.UpdateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension DropboxContracts1.FileProperties.Properties: HTTP.Interface {}

extension DropboxContracts1.FileProperties.Properties.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/properties/add"
        HTTP.Body.json(DropboxContracts1.FileProperties.Properties.Request.Add.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Properties.Reply.AddHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Properties.Reply.AddHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.FileProperties.Properties.Overwrite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/properties/overwrite"
        HTTP.Body.json(DropboxContracts1.FileProperties.Properties.Request.Overwrite.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Properties.Reply.OverwriteHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Properties.Reply.OverwriteHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.FileProperties.Properties.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/properties/remove"
        HTTP.Body.json(DropboxContracts1.FileProperties.Properties.Request.Remove.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Properties.Reply.RemoveHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Properties.Reply.RemoveHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.FileProperties.Properties.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/properties/search"
        HTTP.Body.json(DropboxContracts1.FileProperties.Properties.Request.Search.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Properties.Reply.SearchHeaders>,
                HTTP.Reply.JSON<Dropbox.FilePropertiesPropertiesSearchResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Properties.Reply.SearchHeaders.self), HTTP.Reply.JSON(Dropbox.FilePropertiesPropertiesSearchResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileProperties.Properties.SearchContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/properties/search/continue"
        HTTP.Body.json(DropboxContracts1.FileProperties.Properties.Request.SearchContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Properties.Reply.SearchContinueHeaders>,
                HTTP.Reply.JSON<Dropbox.FilePropertiesPropertiesSearchResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Properties.Reply.SearchContinueHeaders.self), HTTP.Reply.JSON(Dropbox.FilePropertiesPropertiesSearchResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileProperties.Properties.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/properties/update"
        HTTP.Body.json(DropboxContracts1.FileProperties.Properties.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Properties.Reply.UpdateHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Properties.Reply.UpdateHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.FileProperties.Properties {
    public enum Request {}
}

extension DropboxContracts1.FileProperties.Properties.Request {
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

extension DropboxContracts1.FileProperties.Properties.Request {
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

extension DropboxContracts1.FileProperties.Properties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var propertyTemplateIds: [String]

        public init(path: String, propertyTemplateIds: [String]) {
            self.path = path
            self.propertyTemplateIds = propertyTemplateIds
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var queries: [Dropbox.FilePropertiesPropertiesSearchQuery]
        public var templateFilter: Dropbox.FilePropertiesTemplateFilter?

        public init(queries: [Dropbox.FilePropertiesPropertiesSearchQuery], templateFilter: Dropbox.FilePropertiesTemplateFilter? = nil) {
            self.queries = queries
            self.templateFilter = templateFilter
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Request {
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

extension DropboxContracts1.FileProperties.Properties {
    public enum Reply {}
}

extension DropboxContracts1.FileProperties.Properties.Reply {
    public struct AddHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Reply {
    public struct OverwriteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Reply {
    public struct RemoveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Reply {
    public struct SearchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Reply {
    public struct SearchContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Reply.AddHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Properties.Reply.AddHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Reply.OverwriteHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Properties.Reply.OverwriteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Reply.RemoveHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Properties.Reply.RemoveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Reply.SearchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Properties.Reply.SearchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Reply.SearchContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Properties.Reply.SearchContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Properties.Reply.UpdateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Properties.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
