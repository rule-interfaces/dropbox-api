import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_5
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

extension DropboxContracts2.Team.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct JobStatus: JobStatus.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: DropboxContracts2.Team.Groups.JobStatus.Request.Get
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.JobStatus.Reply.GetHeaders, Dropbox.AsyncCommonPollEmptyResult>
        }
    }
}

extension DropboxContracts2.Team.Groups.JobStatus: HTTP.Interface {}

extension DropboxContracts2.Team.Groups.JobStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/groups/job_status/get"
        HTTP.Body.json(DropboxContracts2.Team.Groups.JobStatus.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Groups.JobStatus.Reply.GetHeaders>, HTTP.Reply.JSON<Dropbox.AsyncCommonPollEmptyResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Groups.JobStatus.Reply.GetHeaders.self), HTTP.Reply.JSON(Dropbox.AsyncCommonPollEmptyResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Groups.JobStatus {
    public enum Request {}
}

extension DropboxContracts2.Team.Groups.JobStatus.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts2.Team.Groups.JobStatus {
    public enum Reply {}
}

extension DropboxContracts2.Team.Groups.JobStatus.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.JobStatus.Reply.GetHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Groups.JobStatus.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
