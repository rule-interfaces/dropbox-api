public import Coder
import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_7
public import Dropbox_Types_8
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension DropboxContracts2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LegalHolds: LegalHolds.Interface, Sendable {
        public protocol Interface {
            func createPolicy(
                _ request: DropboxContracts2.Team.LegalHolds.Request.CreatePolicy
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.CreatePolicyHeaders, Dropbox.TeamLegalHoldsPolicyCreateResult>
            func getPolicy(
                _ request: DropboxContracts2.Team.LegalHolds.Request.GetPolicy
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.GetPolicyHeaders, Dropbox.TeamLegalHoldsGetPolicyResult>
            func listHeldRevisions(
                _ request: DropboxContracts2.Team.LegalHolds.Request.ListHeldRevisions
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.ListHeldRevisionsHeaders, Dropbox.TeamLegalHoldsListHeldRevisionResult>
            func listHeldRevisionsContinue(
                _ request: DropboxContracts2.Team.LegalHolds.Request.ListHeldRevisionsContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.ListHeldRevisionsContinueHeaders, Dropbox.TeamLegalHoldsListHeldRevisionResult>
            func listPolicies(
                _ request: Dropbox.TeamLegalHoldsListPoliciesArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.ListPoliciesHeaders, Dropbox.TeamLegalHoldsListPoliciesResult>
            func releasePolicy(
                _ request: DropboxContracts2.Team.LegalHolds.Request.ReleasePolicy
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.ReleasePolicyHeaders, HTTP.Reply.Nothing>
            func updatePolicy(
                _ request: DropboxContracts2.Team.LegalHolds.Request.UpdatePolicy
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.UpdatePolicyHeaders, Dropbox.TeamLegalHoldsPolicyUpdateResult>
        }
    }
}

extension DropboxContracts2.Team.LegalHolds: HTTP.Interface {}

extension DropboxContracts2.Team.LegalHolds.CreatePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/legal_holds/create_policy"
        HTTP.Body.json(DropboxContracts2.Team.LegalHolds.Request.CreatePolicy.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.LegalHolds.Reply.CreatePolicyHeaders>, HTTP.Reply.JSON<Dropbox.TeamLegalHoldsPolicyCreateResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.LegalHolds.Reply.CreatePolicyHeaders.self), HTTP.Reply.JSON(Dropbox.TeamLegalHoldsPolicyCreateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.LegalHolds.GetPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/legal_holds/get_policy"
        HTTP.Body.json(DropboxContracts2.Team.LegalHolds.Request.GetPolicy.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.LegalHolds.Reply.GetPolicyHeaders>, HTTP.Reply.JSON<Dropbox.TeamLegalHoldsGetPolicyResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.LegalHolds.Reply.GetPolicyHeaders.self), HTTP.Reply.JSON(Dropbox.TeamLegalHoldsGetPolicyResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.LegalHolds.ListHeldRevisions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/legal_holds/list_held_revisions"
        HTTP.Body.json(DropboxContracts2.Team.LegalHolds.Request.ListHeldRevisions.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.LegalHolds.Reply.ListHeldRevisionsHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamLegalHoldsListHeldRevisionResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.LegalHolds.Reply.ListHeldRevisionsHeaders.self), HTTP.Reply.JSON(Dropbox.TeamLegalHoldsListHeldRevisionResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.LegalHolds.ListHeldRevisionsContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/legal_holds/list_held_revisions_continue"
        HTTP.Body.json(DropboxContracts2.Team.LegalHolds.Request.ListHeldRevisionsContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.LegalHolds.Reply.ListHeldRevisionsContinueHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamLegalHoldsListHeldRevisionResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.LegalHolds.Reply.ListHeldRevisionsContinueHeaders.self), HTTP.Reply.JSON(Dropbox.TeamLegalHoldsListHeldRevisionResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.LegalHolds.ListPolicies: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/legal_holds/list_policies"
        HTTP.Body.json(Dropbox.TeamLegalHoldsListPoliciesArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.LegalHolds.Reply.ListPoliciesHeaders>, HTTP.Reply.JSON<Dropbox.TeamLegalHoldsListPoliciesResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.LegalHolds.Reply.ListPoliciesHeaders.self), HTTP.Reply.JSON(Dropbox.TeamLegalHoldsListPoliciesResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.LegalHolds.ReleasePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/legal_holds/release_policy"
        HTTP.Body.json(DropboxContracts2.Team.LegalHolds.Request.ReleasePolicy.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.LegalHolds.Reply.ReleasePolicyHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.LegalHolds.Reply.ReleasePolicyHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.LegalHolds.UpdatePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/legal_holds/update_policy"
        HTTP.Body.json(DropboxContracts2.Team.LegalHolds.Request.UpdatePolicy.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.LegalHolds.Reply.UpdatePolicyHeaders>, HTTP.Reply.JSON<Dropbox.TeamLegalHoldsPolicyUpdateResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.LegalHolds.Reply.UpdatePolicyHeaders.self), HTTP.Reply.JSON(Dropbox.TeamLegalHoldsPolicyUpdateResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.LegalHolds {
    public enum Request {}
}

extension DropboxContracts2.Team.LegalHolds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePolicy: Hashable, Sendable, JSON.Coded {
        public var members: [String]
        public var name: String
        public var description: String?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            members: [String],
            name: String,
            description: String? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.members = members
            self.name = name
            self.description = description
            self.endDate = endDate
            self.startDate = startDate
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPolicy: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListHeldRevisions: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListHeldRevisionsContinue: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var cursor: String?

        public init(id: String, cursor: String? = nil) {
            self.id = id
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReleasePolicy: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePolicy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var description: String?
        public var members: [String]?
        public var name: String?

        public init(id: String, description: String? = nil, members: [String]? = nil, name: String? = nil) {
            self.id = id
            self.description = description
            self.members = members
            self.name = name
        }
    }
}

extension DropboxContracts2.Team.LegalHolds {
    public enum Reply {}
}

extension DropboxContracts2.Team.LegalHolds.Reply {
    public struct CreatePolicyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply {
    public struct GetPolicyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply {
    public struct ListHeldRevisionsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply {
    public struct ListHeldRevisionsContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply {
    public struct ListPoliciesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply {
    public struct ReleasePolicyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply {
    public struct UpdatePolicyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply.CreatePolicyHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.LegalHolds.Reply.CreatePolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply.GetPolicyHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.LegalHolds.Reply.GetPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply.ListHeldRevisionsHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.LegalHolds.Reply.ListHeldRevisionsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply.ListHeldRevisionsContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.LegalHolds.Reply.ListHeldRevisionsContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply.ListPoliciesHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.LegalHolds.Reply.ListPoliciesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply.ReleasePolicyHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.LegalHolds.Reply.ReleasePolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.LegalHolds.Reply.UpdatePolicyHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.LegalHolds.Reply.UpdatePolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
