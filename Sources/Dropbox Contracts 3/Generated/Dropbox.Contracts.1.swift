import Coder_Macros
public import Dropbox_Types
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
    public struct TeamLog: TeamLog.Interface, Sendable {
        public protocol Interface {
            func getEvents(
                _ request: Dropbox.TeamLogGetTeamEventsArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.TeamLog.Reply.GetEventsHeaders, Dropbox.TeamLogGetTeamEventsResult>
            func getEventsContinue(
                _ request: DropboxContracts3.TeamLog.Request.GetEventsContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.TeamLog.Reply.GetEventsContinueHeaders, Dropbox.TeamLogGetTeamEventsResult>
        }
    }
}

extension DropboxContracts3.TeamLog: HTTP.Interface {}

extension DropboxContracts3.TeamLog.GetEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team_log/get_events"
        HTTP.Body.json(Dropbox.TeamLogGetTeamEventsArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts3.TeamLog.Reply.GetEventsHeaders>, HTTP.Reply.JSON<Dropbox.TeamLogGetTeamEventsResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts3.TeamLog.Reply.GetEventsHeaders.self), HTTP.Reply.JSON(Dropbox.TeamLogGetTeamEventsResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts3.TeamLog.GetEventsContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team_log/get_events/continue"
        HTTP.Body.json(DropboxContracts3.TeamLog.Request.GetEventsContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts3.TeamLog.Reply.GetEventsContinueHeaders>, HTTP.Reply.JSON<Dropbox.TeamLogGetTeamEventsResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts3.TeamLog.Reply.GetEventsContinueHeaders.self), HTTP.Reply.JSON(Dropbox.TeamLogGetTeamEventsResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts3.TeamLog {
    public enum Request {}
}

extension DropboxContracts3.TeamLog.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEventsContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts3.TeamLog {
    public enum Reply {}
}

extension DropboxContracts3.TeamLog.Reply {
    public struct GetEventsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts3.TeamLog.Reply {
    public struct GetEventsContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts3.TeamLog.Reply.GetEventsHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts3.TeamLog.Reply.GetEventsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts3.TeamLog.Reply.GetEventsContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts3.TeamLog.Reply.GetEventsContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
