import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_7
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
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            func listMemberDevices(
                _ request: DropboxContracts2.Team.Devices.Request.ListMemberDevices
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Devices.Reply.ListMemberDevicesHeaders, Dropbox.TeamListMemberDevicesResult>
            func listMembersDevices(
                _ request: Dropbox.TeamListMembersDevicesArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Devices.Reply.ListMembersDevicesHeaders, Dropbox.TeamListMembersDevicesResult>
            func listTeamDevices(
                _ request: Dropbox.TeamListTeamDevicesArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Devices.Reply.ListTeamDevicesHeaders, Dropbox.TeamListTeamDevicesResult>
            func revokeDeviceSession(
                _ request: Dropbox.TeamRevokeDeviceSessionArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Devices.Reply.RevokeDeviceSessionHeaders, HTTP.Reply.Nothing>
            func revokeDeviceSessionBatch(
                _ request: DropboxContracts2.Team.Devices.Request.RevokeDeviceSessionBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Devices.Reply.RevokeDeviceSessionBatchHeaders, Dropbox.TeamRevokeDeviceSessionBatchResult>
        }
    }
}

extension DropboxContracts2.Team.Devices: HTTP.Interface {}

extension DropboxContracts2.Team.Devices.ListMemberDevices: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/devices/list_member_devices"
        HTTP.Body.json(DropboxContracts2.Team.Devices.Request.ListMemberDevices.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Devices.Reply.ListMemberDevicesHeaders>, HTTP.Reply.JSON<Dropbox.TeamListMemberDevicesResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Devices.Reply.ListMemberDevicesHeaders.self), HTTP.Reply.JSON(Dropbox.TeamListMemberDevicesResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Devices.ListMembersDevices: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/devices/list_members_devices"
        HTTP.Body.json(Dropbox.TeamListMembersDevicesArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Devices.Reply.ListMembersDevicesHeaders>, HTTP.Reply.JSON<Dropbox.TeamListMembersDevicesResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Devices.Reply.ListMembersDevicesHeaders.self), HTTP.Reply.JSON(Dropbox.TeamListMembersDevicesResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Devices.ListTeamDevices: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/devices/list_team_devices"
        HTTP.Body.json(Dropbox.TeamListTeamDevicesArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Devices.Reply.ListTeamDevicesHeaders>, HTTP.Reply.JSON<Dropbox.TeamListTeamDevicesResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Devices.Reply.ListTeamDevicesHeaders.self), HTTP.Reply.JSON(Dropbox.TeamListTeamDevicesResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Devices.RevokeDeviceSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/devices/revoke_device_session"
        HTTP.Body.json(Dropbox.TeamRevokeDeviceSessionArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Devices.Reply.RevokeDeviceSessionHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Devices.Reply.RevokeDeviceSessionHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Devices.RevokeDeviceSessionBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/devices/revoke_device_session_batch"
        HTTP.Body.json(DropboxContracts2.Team.Devices.Request.RevokeDeviceSessionBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Devices.Reply.RevokeDeviceSessionBatchHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamRevokeDeviceSessionBatchResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Devices.Reply.RevokeDeviceSessionBatchHeaders.self), HTTP.Reply.JSON(Dropbox.TeamRevokeDeviceSessionBatchResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Devices {
    public enum Request {}
}

extension DropboxContracts2.Team.Devices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMemberDevices: Hashable, Sendable, JSON.Coded {
        public var teamMemberId: String
        public var includeDesktopClients: Bool?
        public var includeMobileClients: Bool?
        public var includeWebSessions: Bool?

        public init(teamMemberId: String, includeDesktopClients: Bool? = nil, includeMobileClients: Bool? = nil, includeWebSessions: Bool? = nil) {
            self.teamMemberId = teamMemberId
            self.includeDesktopClients = includeDesktopClients
            self.includeMobileClients = includeMobileClients
            self.includeWebSessions = includeWebSessions
        }
    }
}

extension DropboxContracts2.Team.Devices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeDeviceSessionBatch: Hashable, Sendable, JSON.Coded {
        public var revokeDevices: [Dropbox.TeamRevokeDeviceSessionArg]

        public init(revokeDevices: [Dropbox.TeamRevokeDeviceSessionArg]) {
            self.revokeDevices = revokeDevices
        }
    }
}

extension DropboxContracts2.Team.Devices {
    public enum Reply {}
}

extension DropboxContracts2.Team.Devices.Reply {
    public struct ListMemberDevicesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Devices.Reply {
    public struct ListMembersDevicesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Devices.Reply {
    public struct ListTeamDevicesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Devices.Reply {
    public struct RevokeDeviceSessionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Devices.Reply {
    public struct RevokeDeviceSessionBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Devices.Reply.ListMemberDevicesHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Devices.Reply.ListMemberDevicesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Devices.Reply.ListMembersDevicesHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Devices.Reply.ListMembersDevicesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Devices.Reply.ListTeamDevicesHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Devices.Reply.ListTeamDevicesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Devices.Reply.RevokeDeviceSessionHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Devices.Reply.RevokeDeviceSessionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Devices.Reply.RevokeDeviceSessionBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Devices.Reply.RevokeDeviceSessionBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
