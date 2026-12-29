import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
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
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func addForTeam(
                _ request: DropboxContracts1.FileProperties.Templates.Request.AddForTeam
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.AddForTeamHeaders, Dropbox.FilePropertiesAddTemplateResult>
            func addForUser(
                _ request: DropboxContracts1.FileProperties.Templates.Request.AddForUser
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.AddForUserHeaders, Dropbox.FilePropertiesAddTemplateResult>
            func getForTeam(
                _ request: DropboxContracts1.FileProperties.Templates.Request.GetForTeam
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.GetForTeamHeaders, Dropbox.FilePropertiesGetTemplateResult>
            func getForUser(
                _ request: DropboxContracts1.FileProperties.Templates.Request.GetForUser
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.GetForUserHeaders, Dropbox.FilePropertiesGetTemplateResult>
            func listForTeam() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.ListForTeamHeaders, Dropbox.FilePropertiesListTemplateResult>
            func listForUser() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.ListForUserHeaders, Dropbox.FilePropertiesListTemplateResult>
            func removeForTeam(
                _ request: DropboxContracts1.FileProperties.Templates.Request.RemoveForTeam
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.RemoveForTeamHeaders, HTTP.Reply.Nothing>
            func removeForUser(
                _ request: DropboxContracts1.FileProperties.Templates.Request.RemoveForUser
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.RemoveForUserHeaders, HTTP.Reply.Nothing>
            func updateForTeam(
                _ request: DropboxContracts1.FileProperties.Templates.Request.UpdateForTeam
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.UpdateForTeamHeaders, Dropbox.FilePropertiesUpdateTemplateResult>
            func updateForUser(
                _ request: DropboxContracts1.FileProperties.Templates.Request.UpdateForUser
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.UpdateForUserHeaders, Dropbox.FilePropertiesUpdateTemplateResult>
        }
    }
}

extension DropboxContracts1.FileProperties.Templates: HTTP.Interface {}

extension DropboxContracts1.FileProperties.Templates.AddForTeam: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/templates/add_for_team"
        HTTP.Body.json(DropboxContracts1.FileProperties.Templates.Request.AddForTeam.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Templates.Reply.AddForTeamHeaders>,
                HTTP.Reply.JSON<Dropbox.FilePropertiesAddTemplateResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Templates.Reply.AddForTeamHeaders.self), HTTP.Reply.JSON(Dropbox.FilePropertiesAddTemplateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileProperties.Templates.AddForUser: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/templates/add_for_user"
        HTTP.Body.json(DropboxContracts1.FileProperties.Templates.Request.AddForUser.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Templates.Reply.AddForUserHeaders>,
                HTTP.Reply.JSON<Dropbox.FilePropertiesAddTemplateResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Templates.Reply.AddForUserHeaders.self), HTTP.Reply.JSON(Dropbox.FilePropertiesAddTemplateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileProperties.Templates.GetForTeam: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/templates/get_for_team"
        HTTP.Body.json(DropboxContracts1.FileProperties.Templates.Request.GetForTeam.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Templates.Reply.GetForTeamHeaders>,
                HTTP.Reply.JSON<Dropbox.FilePropertiesGetTemplateResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Templates.Reply.GetForTeamHeaders.self), HTTP.Reply.JSON(Dropbox.FilePropertiesGetTemplateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileProperties.Templates.GetForUser: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/templates/get_for_user"
        HTTP.Body.json(DropboxContracts1.FileProperties.Templates.Request.GetForUser.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Templates.Reply.GetForUserHeaders>,
                HTTP.Reply.JSON<Dropbox.FilePropertiesGetTemplateResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Templates.Reply.GetForUserHeaders.self), HTTP.Reply.JSON(Dropbox.FilePropertiesGetTemplateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileProperties.Templates.ListForTeam: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/templates/list_for_team"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Templates.Reply.ListForTeamHeaders>,
                HTTP.Reply.JSON<Dropbox.FilePropertiesListTemplateResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Templates.Reply.ListForTeamHeaders.self), HTTP.Reply.JSON(Dropbox.FilePropertiesListTemplateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileProperties.Templates.ListForUser: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/templates/list_for_user"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Templates.Reply.ListForUserHeaders>,
                HTTP.Reply.JSON<Dropbox.FilePropertiesListTemplateResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Templates.Reply.ListForUserHeaders.self), HTTP.Reply.JSON(Dropbox.FilePropertiesListTemplateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileProperties.Templates.RemoveForTeam: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/templates/remove_for_team"
        HTTP.Body.json(DropboxContracts1.FileProperties.Templates.Request.RemoveForTeam.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Templates.Reply.RemoveForTeamHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Templates.Reply.RemoveForTeamHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.FileProperties.Templates.RemoveForUser: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/templates/remove_for_user"
        HTTP.Body.json(DropboxContracts1.FileProperties.Templates.Request.RemoveForUser.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Templates.Reply.RemoveForUserHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Templates.Reply.RemoveForUserHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.FileProperties.Templates.UpdateForTeam: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/templates/update_for_team"
        HTTP.Body.json(DropboxContracts1.FileProperties.Templates.Request.UpdateForTeam.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Templates.Reply.UpdateForTeamHeaders>,
                HTTP.Reply.JSON<Dropbox.FilePropertiesUpdateTemplateResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Templates.Reply.UpdateForTeamHeaders.self), HTTP.Reply.JSON(Dropbox.FilePropertiesUpdateTemplateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileProperties.Templates.UpdateForUser: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/file_properties/templates/update_for_user"
        HTTP.Body.json(DropboxContracts1.FileProperties.Templates.Request.UpdateForUser.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.FileProperties.Templates.Reply.UpdateForUserHeaders>,
                HTTP.Reply.JSON<Dropbox.FilePropertiesUpdateTemplateResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.FileProperties.Templates.Reply.UpdateForUserHeaders.self), HTTP.Reply.JSON(Dropbox.FilePropertiesUpdateTemplateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.FileProperties.Templates {
    public enum Request {}
}

extension DropboxContracts1.FileProperties.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddForTeam: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var fields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest]
        public var name: String

        public init(description: String, fields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest], name: String) {
            self.description = description
            self.fields = fields
            self.name = name
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddForUser: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var fields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest]
        public var name: String

        public init(description: String, fields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest], name: String) {
            self.description = description
            self.fields = fields
            self.name = name
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetForTeam: Hashable, Sendable, JSON.Coded {
        public var templateId: String

        public init(templateId: String) {
            self.templateId = templateId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetForUser: Hashable, Sendable, JSON.Coded {
        public var templateId: String

        public init(templateId: String) {
            self.templateId = templateId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveForTeam: Hashable, Sendable, JSON.Coded {
        public var templateId: String

        public init(templateId: String) {
            self.templateId = templateId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveForUser: Hashable, Sendable, JSON.Coded {
        public var templateId: String

        public init(templateId: String) {
            self.templateId = templateId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateForTeam: Hashable, Sendable, JSON.Coded {
        public var templateId: String
        public var addFields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest]?
        public var description: String?
        public var name: String?

        public init(templateId: String, addFields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest]? = nil, description: String? = nil, name: String? = nil) {
            self.templateId = templateId
            self.addFields = addFields
            self.description = description
            self.name = name
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateForUser: Hashable, Sendable, JSON.Coded {
        public var templateId: String
        public var addFields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest]?
        public var description: String?
        public var name: String?

        public init(templateId: String, addFields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest]? = nil, description: String? = nil, name: String? = nil) {
            self.templateId = templateId
            self.addFields = addFields
            self.description = description
            self.name = name
        }
    }
}

extension DropboxContracts1.FileProperties.Templates {
    public enum Reply {}
}

extension DropboxContracts1.FileProperties.Templates.Reply {
    public struct AddForTeamHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply {
    public struct AddForUserHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply {
    public struct GetForTeamHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply {
    public struct GetForUserHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply {
    public struct ListForTeamHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply {
    public struct ListForUserHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply {
    public struct RemoveForTeamHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply {
    public struct RemoveForUserHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply {
    public struct UpdateForTeamHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply {
    public struct UpdateForUserHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply.AddForTeamHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Templates.Reply.AddForTeamHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply.AddForUserHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Templates.Reply.AddForUserHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply.GetForTeamHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Templates.Reply.GetForTeamHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply.GetForUserHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Templates.Reply.GetForUserHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply.ListForTeamHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Templates.Reply.ListForTeamHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply.ListForUserHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Templates.Reply.ListForUserHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply.RemoveForTeamHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Templates.Reply.RemoveForTeamHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply.RemoveForUserHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Templates.Reply.RemoveForUserHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply.UpdateForTeamHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Templates.Reply.UpdateForTeamHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.FileProperties.Templates.Reply.UpdateForUserHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.FileProperties.Templates.Reply.UpdateForUserHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
