import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_5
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
    public struct TeamFolder: TeamFolder.Interface, Sendable {
        public protocol Interface {
            var spaceLimit: DropboxContracts2.Team.TeamFolder.SpaceLimit { get }
            func activate(
                _ request: DropboxContracts2.Team.TeamFolder.Request.Activate
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.ActivateHeaders, Dropbox.TeamTeamFolderMetadata>
            func archive(
                _ request: DropboxContracts2.Team.TeamFolder.Request.Archive
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.ArchiveHeaders, Dropbox.TeamTeamFolderArchiveLaunch>
            func archiveCheck(
                _ request: DropboxContracts2.Team.TeamFolder.Request.ArchiveCheck
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.ArchiveCheckHeaders, Dropbox.TeamTeamFolderArchiveJobStatus>
            func create(
                _ request: DropboxContracts2.Team.TeamFolder.Request.Create
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.CreateHeaders, Dropbox.TeamTeamFolderMetadata>
            func getInfo(
                _ request: DropboxContracts2.Team.TeamFolder.Request.GetInfo
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.GetInfoHeaders, [Dropbox.TeamTeamFolderGetInfoItem]>
            func list(
                _ request: Dropbox.TeamTeamFolderListArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.ListHeaders, Dropbox.TeamTeamFolderListResult>
            func listContinue(
                _ request: DropboxContracts2.Team.TeamFolder.Request.ListContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.ListContinueHeaders, Dropbox.TeamTeamFolderListResult>
            func permanentlyDelete(
                _ request: DropboxContracts2.Team.TeamFolder.Request.PermanentlyDelete
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.PermanentlyDeleteHeaders, HTTP.Reply.Nothing>
            func rename(
                _ request: DropboxContracts2.Team.TeamFolder.Request.Rename
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.RenameHeaders, Dropbox.TeamTeamFolderMetadata>
            func restore(
                _ request: DropboxContracts2.Team.TeamFolder.Request.Restore
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.RestoreHeaders, Dropbox.TeamTeamFolderMetadata>
            func updateSyncSettings(
                _ request: DropboxContracts2.Team.TeamFolder.Request.UpdateSyncSettings
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.TeamFolder.Reply.UpdateSyncSettingsHeaders, Dropbox.TeamTeamFolderMetadata>
        }
    }
}

extension DropboxContracts2.Team.TeamFolder: HTTP.Interface {}

extension DropboxContracts2.Team.TeamFolder.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/activate"
        HTTP.Body.json(DropboxContracts2.Team.TeamFolder.Request.Activate.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.Reply.ActivateHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamFolderMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.Reply.ActivateHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamFolderMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.TeamFolder.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/archive"
        HTTP.Body.json(DropboxContracts2.Team.TeamFolder.Request.Archive.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.Reply.ArchiveHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamFolderArchiveLaunch.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.Reply.ArchiveHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamFolderArchiveLaunch.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.TeamFolder.ArchiveCheck: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/archive/check"
        HTTP.Body.json(DropboxContracts2.Team.TeamFolder.Request.ArchiveCheck.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.Reply.ArchiveCheckHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamFolderArchiveJobStatus.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.Reply.ArchiveCheckHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamFolderArchiveJobStatus.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.TeamFolder.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/create"
        HTTP.Body.json(DropboxContracts2.Team.TeamFolder.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.Reply.CreateHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamFolderMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.Reply.CreateHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamFolderMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.TeamFolder.GetInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/get_info"
        HTTP.Body.json(DropboxContracts2.Team.TeamFolder.Request.GetInfo.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.Reply.GetInfoHeaders>, HTTP.Reply.JSON<[Dropbox.TeamTeamFolderGetInfoItem].Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.Reply.GetInfoHeaders.self), HTTP.Reply.JSON([Dropbox.TeamTeamFolderGetInfoItem].coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.TeamFolder.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/list"
        HTTP.Body.json(Dropbox.TeamTeamFolderListArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.Reply.ListHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamFolderListResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.Reply.ListHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamFolderListResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.TeamFolder.ListContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/list/continue"
        HTTP.Body.json(DropboxContracts2.Team.TeamFolder.Request.ListContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.Reply.ListContinueHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamFolderListResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.Reply.ListContinueHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamFolderListResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.TeamFolder.PermanentlyDelete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/permanently_delete"
        HTTP.Body.json(DropboxContracts2.Team.TeamFolder.Request.PermanentlyDelete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.Reply.PermanentlyDeleteHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.Reply.PermanentlyDeleteHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.TeamFolder.Rename: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/rename"
        HTTP.Body.json(DropboxContracts2.Team.TeamFolder.Request.Rename.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.Reply.RenameHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamFolderMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.Reply.RenameHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamFolderMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.TeamFolder.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/restore"
        HTTP.Body.json(DropboxContracts2.Team.TeamFolder.Request.Restore.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.Reply.RestoreHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamFolderMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.Reply.RestoreHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamFolderMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.TeamFolder.UpdateSyncSettings: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/team_folder/update_sync_settings"
        HTTP.Body.json(DropboxContracts2.Team.TeamFolder.Request.UpdateSyncSettings.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.TeamFolder.Reply.UpdateSyncSettingsHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamFolderMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.TeamFolder.Reply.UpdateSyncSettingsHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamFolderMetadata.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.TeamFolder {
    public enum Request {}
}

extension DropboxContracts2.Team.TeamFolder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activate: Hashable, Sendable, JSON.Coded {
        public var teamFolderId: String

        public init(teamFolderId: String) {
            self.teamFolderId = teamFolderId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var teamFolderId: String
        public var forceAsyncOff: Bool?

        public init(teamFolderId: String, forceAsyncOff: Bool? = nil) {
            self.teamFolderId = teamFolderId
            self.forceAsyncOff = forceAsyncOff
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveCheck: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var syncSetting: Dropbox.FilesSyncSettingArg?

        public init(name: String, syncSetting: Dropbox.FilesSyncSettingArg? = nil) {
            self.name = name
            self.syncSetting = syncSetting
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInfo: Hashable, Sendable, JSON.Coded {
        public var teamFolderIds: [String]

        public init(teamFolderIds: [String]) {
            self.teamFolderIds = teamFolderIds
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermanentlyDelete: Hashable, Sendable, JSON.Coded {
        public var teamFolderId: String

        public init(teamFolderId: String) {
            self.teamFolderId = teamFolderId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rename: Hashable, Sendable, JSON.Coded {
        public var teamFolderId: String
        public var name: String

        public init(teamFolderId: String, name: String) {
            self.teamFolderId = teamFolderId
            self.name = name
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        public var teamFolderId: String

        public init(teamFolderId: String) {
            self.teamFolderId = teamFolderId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSyncSettings: Hashable, Sendable, JSON.Coded {
        public var teamFolderId: String
        public var contentSyncSettings: [Dropbox.FilesContentSyncSettingArg]?
        public var syncSetting: Dropbox.FilesSyncSettingArg?

        public init(teamFolderId: String, contentSyncSettings: [Dropbox.FilesContentSyncSettingArg]? = nil, syncSetting: Dropbox.FilesSyncSettingArg? = nil) {
            self.teamFolderId = teamFolderId
            self.contentSyncSettings = contentSyncSettings
            self.syncSetting = syncSetting
        }
    }
}

extension DropboxContracts2.Team.TeamFolder {
    public enum Reply {}
}

extension DropboxContracts2.Team.TeamFolder.Reply {
    public struct ActivateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply {
    public struct ArchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply {
    public struct ArchiveCheckHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply {
    public struct GetInfoHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply {
    public struct ListContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply {
    public struct PermanentlyDeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply {
    public struct RenameHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply {
    public struct RestoreHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply {
    public struct UpdateSyncSettingsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply.ActivateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.Reply.ActivateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply.ArchiveHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.Reply.ArchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply.ArchiveCheckHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.Reply.ArchiveCheckHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply.CreateHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply.GetInfoHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.Reply.GetInfoHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply.ListHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply.ListContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.Reply.ListContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply.PermanentlyDeleteHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.Reply.PermanentlyDeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply.RenameHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.Reply.RenameHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply.RestoreHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.Reply.RestoreHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.TeamFolder.Reply.UpdateSyncSettingsHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.TeamFolder.Reply.UpdateSyncSettingsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
