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

extension DropboxContracts2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            func getValues(
                _ request: DropboxContracts2.Team.Features.Request.GetValues
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Features.Reply.GetValuesHeaders, Dropbox.TeamFeaturesGetValuesBatchResult>
        }
    }
}

extension DropboxContracts2.Team.Features: HTTP.Interface {}

extension DropboxContracts2.Team.Features.GetValues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/features/get_values"
        HTTP.Body.json(DropboxContracts2.Team.Features.Request.GetValues.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Features.Reply.GetValuesHeaders>, HTTP.Reply.JSON<Dropbox.TeamFeaturesGetValuesBatchResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Features.Reply.GetValuesHeaders.self), HTTP.Reply.JSON(Dropbox.TeamFeaturesGetValuesBatchResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Features {
    public enum Request {}
}

extension DropboxContracts2.Team.Features.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetValues: Hashable, Sendable, JSON.Coded {
        public var features: [Dropbox.TeamFeature]

        public init(features: [Dropbox.TeamFeature]) {
            self.features = features
        }
    }
}

extension DropboxContracts2.Team.Features {
    public enum Reply {}
}

extension DropboxContracts2.Team.Features.Reply {
    public struct GetValuesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Features.Reply.GetValuesHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Features.Reply.GetValuesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
