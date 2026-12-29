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

extension DropboxContracts2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var jobStatus: DropboxContracts2.Team.Groups.JobStatus { get }
            var members: DropboxContracts2.Team.Groups.Members { get }
            func create(
                _ request: DropboxContracts2.Team.Groups.Request.Create
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Reply.CreateHeaders, Dropbox.TeamGroupFullInfo>
            func delete(
                _ request: Dropbox.TeamGroupSelector
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Reply.DeleteHeaders, Dropbox.AsyncCommonLaunchEmptyResult>
            func getInfo(_ request: Dropbox.TeamGroupsSelector) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Reply.GetInfoHeaders, [Dropbox.TeamGroupsGetInfoItem]>
            func list(_ request: Dropbox.TeamGroupsListArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Reply.ListHeaders, Dropbox.TeamGroupsListResult>
            func listContinue(
                _ request: DropboxContracts2.Team.Groups.Request.ListContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Reply.ListContinueHeaders, Dropbox.TeamGroupsListResult>
            func update(
                _ request: DropboxContracts2.Team.Groups.Request.Update
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Reply.UpdateHeaders, Dropbox.TeamGroupFullInfo>
        }
    }
}

extension DropboxContracts2.Team.Groups: HTTP.Interface {}

extension DropboxContracts2.Team.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/groups/create"
        HTTP.Body.json(DropboxContracts2.Team.Groups.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Groups.Reply.CreateHeaders>, HTTP.Reply.JSON<Dropbox.TeamGroupFullInfo.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Groups.Reply.CreateHeaders.self), HTTP.Reply.JSON(Dropbox.TeamGroupFullInfo.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/groups/delete"
        HTTP.Body.json(Dropbox.TeamGroupSelector.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Groups.Reply.DeleteHeaders>, HTTP.Reply.JSON<Dropbox.AsyncCommonLaunchEmptyResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Groups.Reply.DeleteHeaders.self), HTTP.Reply.JSON(Dropbox.AsyncCommonLaunchEmptyResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Groups.GetInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/groups/get_info"
        HTTP.Body.json(Dropbox.TeamGroupsSelector.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Groups.Reply.GetInfoHeaders>, HTTP.Reply.JSON<[Dropbox.TeamGroupsGetInfoItem].Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Groups.Reply.GetInfoHeaders.self), HTTP.Reply.JSON([Dropbox.TeamGroupsGetInfoItem].coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/groups/list"
        HTTP.Body.json(Dropbox.TeamGroupsListArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Groups.Reply.ListHeaders>, HTTP.Reply.JSON<Dropbox.TeamGroupsListResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Groups.Reply.ListHeaders.self), HTTP.Reply.JSON(Dropbox.TeamGroupsListResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Groups.ListContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/groups/list/continue"
        HTTP.Body.json(DropboxContracts2.Team.Groups.Request.ListContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Groups.Reply.ListContinueHeaders>, HTTP.Reply.JSON<Dropbox.TeamGroupsListResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Groups.Reply.ListContinueHeaders.self), HTTP.Reply.JSON(Dropbox.TeamGroupsListResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/groups/update"
        HTTP.Body.json(DropboxContracts2.Team.Groups.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Groups.Reply.UpdateHeaders>, HTTP.Reply.JSON<Dropbox.TeamGroupFullInfo.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Groups.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Dropbox.TeamGroupFullInfo.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Groups {
    public enum Request {}
}

extension DropboxContracts2.Team.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var groupName: String
        public var addCreatorAsOwner: Bool?
        public var groupExternalId: String?
        public var groupManagementType: Dropbox.TeamCommonGroupManagementTypeRequest?

        public init(groupName: String, addCreatorAsOwner: Bool? = nil, groupExternalId: String? = nil, groupManagementType: Dropbox.TeamCommonGroupManagementTypeRequest? = nil) {
            self.groupName = groupName
            self.addCreatorAsOwner = addCreatorAsOwner
            self.groupExternalId = groupExternalId
            self.groupManagementType = groupManagementType
        }
    }
}

extension DropboxContracts2.Team.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Team.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var group: Dropbox.TeamGroupSelector
        public var returnMembers: Bool?
        public var newGroupExternalId: String?
        public var newGroupManagementType: Dropbox.TeamCommonGroupManagementTypeRequest?
        public var newGroupName: String?

        public init(
            group: Dropbox.TeamGroupSelector,
            returnMembers: Bool? = nil,
            newGroupExternalId: String? = nil,
            newGroupManagementType: Dropbox.TeamCommonGroupManagementTypeRequest? = nil,
            newGroupName: String? = nil
        ) {
            self.group = group
            self.returnMembers = returnMembers
            self.newGroupExternalId = newGroupExternalId
            self.newGroupManagementType = newGroupManagementType
            self.newGroupName = newGroupName
        }
    }
}

extension DropboxContracts2.Team.Groups {
    public enum Reply {}
}

extension DropboxContracts2.Team.Groups.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Reply {
    public struct GetInfoHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Reply {
    public struct ListContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Reply.CreateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Groups.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Reply.DeleteHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Groups.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Reply.GetInfoHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Groups.Reply.GetInfoHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Reply.ListHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Groups.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Reply.ListContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Groups.Reply.ListContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Groups.Reply.UpdateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Groups.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
