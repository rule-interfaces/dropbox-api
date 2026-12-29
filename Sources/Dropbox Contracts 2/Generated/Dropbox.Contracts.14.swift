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

extension DropboxContracts2.Team.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Template: Template.Interface, Sendable {
        public protocol Interface {
            func add(
                _ request: DropboxContracts2.Team.Properties.Template.Request.Add
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Properties.Template.Reply.AddHeaders, Dropbox.FilePropertiesAddTemplateResult>
            func get(
                _ request: DropboxContracts2.Team.Properties.Template.Request.Get
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Properties.Template.Reply.GetHeaders, Dropbox.FilePropertiesGetTemplateResult>
        }
    }
}

extension DropboxContracts2.Team.Properties.Template: HTTP.Interface {}

extension DropboxContracts2.Team.Properties.Template.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/properties/template/add"
        HTTP.Body.json(DropboxContracts2.Team.Properties.Template.Request.Add.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Properties.Template.Reply.AddHeaders>, HTTP.Reply.JSON<Dropbox.FilePropertiesAddTemplateResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Properties.Template.Reply.AddHeaders.self), HTTP.Reply.JSON(Dropbox.FilePropertiesAddTemplateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Properties.Template.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/properties/template/get"
        HTTP.Body.json(DropboxContracts2.Team.Properties.Template.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Properties.Template.Reply.GetHeaders>, HTTP.Reply.JSON<Dropbox.FilePropertiesGetTemplateResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Properties.Template.Reply.GetHeaders.self), HTTP.Reply.JSON(Dropbox.FilePropertiesGetTemplateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Properties.Template {
    public enum Request {}
}

extension DropboxContracts2.Team.Properties.Template.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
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

extension DropboxContracts2.Team.Properties.Template.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var templateId: String

        public init(templateId: String) {
            self.templateId = templateId
        }
    }
}

extension DropboxContracts2.Team.Properties.Template {
    public enum Reply {}
}

extension DropboxContracts2.Team.Properties.Template.Reply {
    public struct AddHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Properties.Template.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Properties.Template.Reply.AddHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Properties.Template.Reply.AddHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Properties.Template.Reply.GetHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Properties.Template.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
