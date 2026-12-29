import Coder_Macros
public import Dropbox_Types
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

extension DropboxContracts2.Team.TeamFolder {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpaceLimit: SpaceLimit.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: DropboxContracts2.Team.TeamFolder.SpaceLimit.Request.Get
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply.GetHeaders, Dropbox.TeamTeamFolderGetSpaceLimitResponse>
            func set(
                _ request: DropboxContracts2.Team.TeamFolder.SpaceLimit.Request.Set
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply.SetHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit: HTTP.Interface {}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/space_limit/get"
        HTTP.Body.json(DropboxContracts2.Team.TeamFolder.SpaceLimit.Request.Get.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply.GetHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamFolderGetSpaceLimitResponse.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply.GetHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamFolderGetSpaceLimitResponse.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/space_limit/set"
        HTTP.Body.json(DropboxContracts2.Team.TeamFolder.SpaceLimit.Request.Set.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply.SetHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply.SetHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit {
    public enum Request {}
}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var teamFolderId: String

        public init(teamFolderId: String) {
            self.teamFolderId = teamFolderId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var teamFolderId: String
        public var capsType: Dropbox.TeamTeamFolderSpaceLimitCapsTypeRequest
        public var notificationTarget: Dropbox.TeamTeamFolderSpaceLimitNotificationTargetRequest
        public var spaceLimitBytes: UInt64

        public init(
            teamFolderId: String,
            capsType: Dropbox.TeamTeamFolderSpaceLimitCapsTypeRequest,
            notificationTarget: Dropbox.TeamTeamFolderSpaceLimitNotificationTargetRequest,
            spaceLimitBytes: UInt64
        ) {
            self.teamFolderId = teamFolderId
            self.capsType = capsType
            self.notificationTarget = notificationTarget
            self.spaceLimitBytes = spaceLimitBytes
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit {
    public enum Reply {}
}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply {
    public struct SetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply.GetHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply.SetHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.SpaceLimit.Reply.SetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
