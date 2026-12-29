import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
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
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var secondaryEmails: DropboxContracts2.Team.Members.SecondaryEmails { get }
            func add(
                _ request: DropboxContracts2.Team.Members.Request.Add
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.AddHeaders, Dropbox.TeamMembersAddLaunch>
            func addJobStatusGet(
                _ request: DropboxContracts2.Team.Members.Request.AddJobStatusGet
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.AddJobStatusGetHeaders, Dropbox.TeamMembersAddJobStatus>
            func addJobStatusGetV2(
                _ request: DropboxContracts2.Team.Members.Request.AddJobStatusGetV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.AddJobStatusGetV2Headers, Dropbox.TeamMembersAddJobStatusV2Result>
            func addV2(
                _ request: DropboxContracts2.Team.Members.Request.AddV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.AddV2Headers, Dropbox.TeamMembersAddLaunchV2Result>
            func deleteFormerMemberFiles(
                _ request: DropboxContracts2.Team.Members.Request.DeleteFormerMemberFiles
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.DeleteFormerMemberFilesHeaders, HTTP.Reply.Nothing>
            func deleteProfilePhoto(
                _ request: DropboxContracts2.Team.Members.Request.DeleteProfilePhoto
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.DeleteProfilePhotoHeaders, Dropbox.TeamTeamMemberInfo>
            func deleteProfilePhotoV2(
                _ request: DropboxContracts2.Team.Members.Request.DeleteProfilePhotoV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.DeleteProfilePhotoV2Headers, Dropbox.TeamTeamMemberInfoV2Result>
            func getAvailableTeamMemberRoles() async throws(Dropbox.Failure)
                -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.GetAvailableTeamMemberRolesHeaders, Dropbox.TeamMembersGetAvailableTeamMemberRolesResult>
            func getInfo(
                _ request: DropboxContracts2.Team.Members.Request.GetInfo
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.GetInfoHeaders, [Dropbox.TeamMembersGetInfoItem]>
            func getInfoV2(
                _ request: DropboxContracts2.Team.Members.Request.GetInfoV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.GetInfoV2Headers, Dropbox.TeamMembersGetInfoV2Result>
            func list(_ request: Dropbox.TeamMembersListArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.ListHeaders, Dropbox.TeamMembersListResult>
            func listContinue(
                _ request: DropboxContracts2.Team.Members.Request.ListContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.ListContinueHeaders, Dropbox.TeamMembersListResult>
            func listContinueV2(
                _ request: DropboxContracts2.Team.Members.Request.ListContinueV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.ListContinueV2Headers, Dropbox.TeamMembersListV2Result>
            func listV2(_ request: Dropbox.TeamMembersListArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.ListV2Headers, Dropbox.TeamMembersListV2Result>
            func moveFormerMemberFiles(
                _ request: DropboxContracts2.Team.Members.Request.MoveFormerMemberFiles
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.MoveFormerMemberFilesHeaders, Dropbox.AsyncCommonLaunchEmptyResult>
            func moveFormerMemberFilesJobStatusCheck(
                _ request: DropboxContracts2.Team.Members.Request.MoveFormerMemberFilesJobStatusCheck
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.MoveFormerMemberFilesJobStatusCheckHeaders, Dropbox.AsyncCommonPollEmptyResult>
            func recover(
                _ request: DropboxContracts2.Team.Members.Request.Recover
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.RecoverHeaders, HTTP.Reply.Nothing>
            func remove(
                _ request: DropboxContracts2.Team.Members.Request.Remove
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.RemoveHeaders, Dropbox.AsyncCommonLaunchEmptyResult>
            func removeJobStatusGet(
                _ request: DropboxContracts2.Team.Members.Request.RemoveJobStatusGet
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.RemoveJobStatusGetHeaders, Dropbox.AsyncCommonPollEmptyResult>
            func sendWelcomeEmail(
                _ request: Dropbox.TeamUserSelectorArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SendWelcomeEmailHeaders, HTTP.Reply.Nothing>
            func setAdminPermissions(
                _ request: DropboxContracts2.Team.Members.Request.SetAdminPermissions
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SetAdminPermissionsHeaders, Dropbox.TeamMembersSetPermissionsResult>
            func setAdminPermissionsV2(
                _ request: DropboxContracts2.Team.Members.Request.SetAdminPermissionsV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SetAdminPermissionsV2Headers, Dropbox.TeamMembersSetPermissions2Result>
            func setProfile(
                _ request: DropboxContracts2.Team.Members.Request.SetProfile
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SetProfileHeaders, Dropbox.TeamTeamMemberInfo>
            func setProfilePhoto(
                _ request: DropboxContracts2.Team.Members.Request.SetProfilePhoto
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SetProfilePhotoHeaders, Dropbox.TeamTeamMemberInfo>
            func setProfilePhotoV2(
                _ request: DropboxContracts2.Team.Members.Request.SetProfilePhotoV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SetProfilePhotoV2Headers, Dropbox.TeamTeamMemberInfoV2Result>
            func setProfileV2(
                _ request: DropboxContracts2.Team.Members.Request.SetProfileV2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SetProfileV2Headers, Dropbox.TeamTeamMemberInfoV2Result>
            func suspend(
                _ request: DropboxContracts2.Team.Members.Request.Suspend
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SuspendHeaders, HTTP.Reply.Nothing>
            func suspendBatch(
                _ request: DropboxContracts2.Team.Members.Request.SuspendBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SuspendBatchHeaders, Dropbox.AsyncCommonLaunchResultBaseAsyncJobId>
            func suspendBatchJobStatusCheck(
                _ request: DropboxContracts2.Team.Members.Request.SuspendBatchJobStatusCheck
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.SuspendBatchJobStatusCheckHeaders, Dropbox.MembersPageMembersSuspendBatchJobStatus>
            func unsuspend(
                _ request: DropboxContracts2.Team.Members.Request.Unsuspend
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.Reply.UnsuspendHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension DropboxContracts2.Team.Members: HTTP.Interface {}

extension DropboxContracts2.Team.Members.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/add"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.Add.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.AddHeaders>, HTTP.Reply.JSON<Dropbox.TeamMembersAddLaunch.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.AddHeaders.self), HTTP.Reply.JSON(Dropbox.TeamMembersAddLaunch.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.AddJobStatusGet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/add/job_status/get"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.AddJobStatusGet.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.AddJobStatusGetHeaders>, HTTP.Reply.JSON<Dropbox.TeamMembersAddJobStatus.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.AddJobStatusGetHeaders.self), HTTP.Reply.JSON(Dropbox.TeamMembersAddJobStatus.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.AddJobStatusGetV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/add/job_status/get_v2"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.AddJobStatusGetV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.AddJobStatusGetV2Headers>, HTTP.Reply.JSON<Dropbox.TeamMembersAddJobStatusV2Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.AddJobStatusGetV2Headers.self), HTTP.Reply.JSON(Dropbox.TeamMembersAddJobStatusV2Result.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.AddV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/add_v2"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.AddV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.AddV2Headers>, HTTP.Reply.JSON<Dropbox.TeamMembersAddLaunchV2Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.AddV2Headers.self), HTTP.Reply.JSON(Dropbox.TeamMembersAddLaunchV2Result.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.DeleteFormerMemberFiles: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/delete_former_member_files"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.DeleteFormerMemberFiles.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.DeleteFormerMemberFilesHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.DeleteFormerMemberFilesHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.DeleteProfilePhoto: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/delete_profile_photo"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.DeleteProfilePhoto.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.DeleteProfilePhotoHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamMemberInfo.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.DeleteProfilePhotoHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamMemberInfo.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.DeleteProfilePhotoV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/delete_profile_photo_v2"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.DeleteProfilePhotoV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.DeleteProfilePhotoV2Headers>, HTTP.Reply.JSON<Dropbox.TeamTeamMemberInfoV2Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.DeleteProfilePhotoV2Headers.self), HTTP.Reply.JSON(Dropbox.TeamTeamMemberInfoV2Result.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.GetAvailableTeamMemberRoles: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/get_available_team_member_roles"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.GetAvailableTeamMemberRolesHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamMembersGetAvailableTeamMemberRolesResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.GetAvailableTeamMemberRolesHeaders.self),
                HTTP.Reply.JSON(Dropbox.TeamMembersGetAvailableTeamMemberRolesResult.coder)
            ),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.GetInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/get_info"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.GetInfo.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.GetInfoHeaders>, HTTP.Reply.JSON<[Dropbox.TeamMembersGetInfoItem].Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.GetInfoHeaders.self), HTTP.Reply.JSON([Dropbox.TeamMembersGetInfoItem].coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.GetInfoV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/get_info_v2"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.GetInfoV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.GetInfoV2Headers>, HTTP.Reply.JSON<Dropbox.TeamMembersGetInfoV2Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.GetInfoV2Headers.self), HTTP.Reply.JSON(Dropbox.TeamMembersGetInfoV2Result.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/list"
        HTTP.Body.json(Dropbox.TeamMembersListArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.ListHeaders>, HTTP.Reply.JSON<Dropbox.TeamMembersListResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.ListHeaders.self), HTTP.Reply.JSON(Dropbox.TeamMembersListResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.ListContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/list/continue"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.ListContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.ListContinueHeaders>, HTTP.Reply.JSON<Dropbox.TeamMembersListResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.ListContinueHeaders.self), HTTP.Reply.JSON(Dropbox.TeamMembersListResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.ListContinueV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/list/continue_v2"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.ListContinueV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.ListContinueV2Headers>, HTTP.Reply.JSON<Dropbox.TeamMembersListV2Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.ListContinueV2Headers.self), HTTP.Reply.JSON(Dropbox.TeamMembersListV2Result.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.ListV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/list_v2"
        HTTP.Body.json(Dropbox.TeamMembersListArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.ListV2Headers>, HTTP.Reply.JSON<Dropbox.TeamMembersListV2Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.ListV2Headers.self), HTTP.Reply.JSON(Dropbox.TeamMembersListV2Result.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.MoveFormerMemberFiles: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/move_former_member_files"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.MoveFormerMemberFiles.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.MoveFormerMemberFilesHeaders>, HTTP.Reply.JSON<Dropbox.AsyncCommonLaunchEmptyResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.MoveFormerMemberFilesHeaders.self), HTTP.Reply.JSON(Dropbox.AsyncCommonLaunchEmptyResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.MoveFormerMemberFilesJobStatusCheck: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/move_former_member_files/job_status/check"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.MoveFormerMemberFilesJobStatusCheck.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.MoveFormerMemberFilesJobStatusCheckHeaders>,
                HTTP.Reply.JSON<Dropbox.AsyncCommonPollEmptyResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.MoveFormerMemberFilesJobStatusCheckHeaders.self), HTTP.Reply.JSON(Dropbox.AsyncCommonPollEmptyResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.Recover: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/recover"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.Recover.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.RecoverHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.RecoverHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/remove"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.Remove.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.RemoveHeaders>, HTTP.Reply.JSON<Dropbox.AsyncCommonLaunchEmptyResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.RemoveHeaders.self), HTTP.Reply.JSON(Dropbox.AsyncCommonLaunchEmptyResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.RemoveJobStatusGet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/remove/job_status/get"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.RemoveJobStatusGet.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.RemoveJobStatusGetHeaders>, HTTP.Reply.JSON<Dropbox.AsyncCommonPollEmptyResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.RemoveJobStatusGetHeaders.self), HTTP.Reply.JSON(Dropbox.AsyncCommonPollEmptyResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.SendWelcomeEmail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/send_welcome_email"
        HTTP.Body.json(Dropbox.TeamUserSelectorArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.SendWelcomeEmailHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.SendWelcomeEmailHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.SetAdminPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/set_admin_permissions"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.SetAdminPermissions.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.SetAdminPermissionsHeaders>, HTTP.Reply.JSON<Dropbox.TeamMembersSetPermissionsResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.SetAdminPermissionsHeaders.self), HTTP.Reply.JSON(Dropbox.TeamMembersSetPermissionsResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.SetAdminPermissionsV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/set_admin_permissions_v2"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.SetAdminPermissionsV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.SetAdminPermissionsV2Headers>,
                HTTP.Reply.JSON<Dropbox.TeamMembersSetPermissions2Result.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.SetAdminPermissionsV2Headers.self), HTTP.Reply.JSON(Dropbox.TeamMembersSetPermissions2Result.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.SetProfile: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/set_profile"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.SetProfile.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.SetProfileHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamMemberInfo.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.SetProfileHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamMemberInfo.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.SetProfilePhoto: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/set_profile_photo"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.SetProfilePhoto.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.SetProfilePhotoHeaders>, HTTP.Reply.JSON<Dropbox.TeamTeamMemberInfo.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.SetProfilePhotoHeaders.self), HTTP.Reply.JSON(Dropbox.TeamTeamMemberInfo.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.SetProfilePhotoV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/set_profile_photo_v2"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.SetProfilePhotoV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.SetProfilePhotoV2Headers>, HTTP.Reply.JSON<Dropbox.TeamTeamMemberInfoV2Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.SetProfilePhotoV2Headers.self), HTTP.Reply.JSON(Dropbox.TeamTeamMemberInfoV2Result.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.SetProfileV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/set_profile_v2"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.SetProfileV2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.SetProfileV2Headers>, HTTP.Reply.JSON<Dropbox.TeamTeamMemberInfoV2Result.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.SetProfileV2Headers.self), HTTP.Reply.JSON(Dropbox.TeamTeamMemberInfoV2Result.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.Suspend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/suspend"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.Suspend.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.SuspendHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.SuspendHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members.SuspendBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/suspend_batch"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.SuspendBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.SuspendBatchHeaders>, HTTP.Reply.JSON<Dropbox.AsyncCommonLaunchResultBaseAsyncJobId.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.SuspendBatchHeaders.self), HTTP.Reply.JSON(Dropbox.AsyncCommonLaunchResultBaseAsyncJobId.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.SuspendBatchJobStatusCheck: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/suspend_batch/job_status/check"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.SuspendBatchJobStatusCheck.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.SuspendBatchJobStatusCheckHeaders>,
                HTTP.Reply.JSON<Dropbox.MembersPageMembersSuspendBatchJobStatus.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.SuspendBatchJobStatusCheckHeaders.self), HTTP.Reply.JSON(Dropbox.MembersPageMembersSuspendBatchJobStatus.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.Unsuspend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/unsuspend"
        HTTP.Body.json(DropboxContracts2.Team.Members.Request.Unsuspend.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.Reply.UnsuspendHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.Reply.UnsuspendHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Team.Members {
    public enum Request {}
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var newMembers: [Dropbox.TeamMemberAddArg]
        public var forceAsync: Bool?

        public init(newMembers: [Dropbox.TeamMemberAddArg], forceAsync: Bool? = nil) {
            self.newMembers = newMembers
            self.forceAsync = forceAsync
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddJobStatusGet: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddJobStatusGetV2: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddV2: Hashable, Sendable, JSON.Coded {
        public var newMembers: [Dropbox.TeamMemberAddV2Arg]
        public var forceAsync: Bool?

        public init(newMembers: [Dropbox.TeamMemberAddV2Arg], forceAsync: Bool? = nil) {
            self.newMembers = newMembers
            self.forceAsync = forceAsync
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteFormerMemberFiles: Hashable, Sendable, JSON.Coded {
        public var user: Dropbox.TeamUserSelectorArg

        public init(user: Dropbox.TeamUserSelectorArg) {
            self.user = user
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteProfilePhoto: Hashable, Sendable, JSON.Coded {
        public var user: Dropbox.TeamUserSelectorArg

        public init(user: Dropbox.TeamUserSelectorArg) {
            self.user = user
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteProfilePhotoV2: Hashable, Sendable, JSON.Coded {
        public var user: Dropbox.TeamUserSelectorArg

        public init(user: Dropbox.TeamUserSelectorArg) {
            self.user = user
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInfo: Hashable, Sendable, JSON.Coded {
        public var members: [Dropbox.TeamUserSelectorArg]

        public init(members: [Dropbox.TeamUserSelectorArg]) {
            self.members = members
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInfoV2: Hashable, Sendable, JSON.Coded {
        public var members: [Dropbox.TeamUserSelectorArg]

        public init(members: [Dropbox.TeamUserSelectorArg]) {
            self.members = members
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContinueV2: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveFormerMemberFiles: Hashable, Sendable, JSON.Coded {
        public var user: Dropbox.TeamUserSelectorArg
        public var transferAdminId: Dropbox.TeamUserSelectorArg
        public var transferDestId: Dropbox.TeamUserSelectorArg

        public init(user: Dropbox.TeamUserSelectorArg, transferAdminId: Dropbox.TeamUserSelectorArg, transferDestId: Dropbox.TeamUserSelectorArg) {
            self.user = user
            self.transferAdminId = transferAdminId
            self.transferDestId = transferDestId
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveFormerMemberFilesJobStatusCheck: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recover: Hashable, Sendable, JSON.Coded {
        public var user: Dropbox.TeamUserSelectorArg

        public init(user: Dropbox.TeamUserSelectorArg) {
            self.user = user
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public var user: Dropbox.TeamUserSelectorArg
        public var wipeData: Bool?
        public var keepAccount: Bool?
        public var permanentlyDeleteFiles: Bool?
        public var retainTeamShares: Bool?
        public var transferAdminId: Dropbox.TeamUserSelectorArg?
        public var transferDestId: Dropbox.TeamUserSelectorArg?

        public init(
            user: Dropbox.TeamUserSelectorArg,
            wipeData: Bool? = nil,
            keepAccount: Bool? = nil,
            permanentlyDeleteFiles: Bool? = nil,
            retainTeamShares: Bool? = nil,
            transferAdminId: Dropbox.TeamUserSelectorArg? = nil,
            transferDestId: Dropbox.TeamUserSelectorArg? = nil
        ) {
            self.user = user
            self.wipeData = wipeData
            self.keepAccount = keepAccount
            self.permanentlyDeleteFiles = permanentlyDeleteFiles
            self.retainTeamShares = retainTeamShares
            self.transferAdminId = transferAdminId
            self.transferDestId = transferDestId
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveJobStatusGet: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetAdminPermissions: Hashable, Sendable, JSON.Coded {
        public var newRole: Dropbox.TeamAdminTier
        public var user: Dropbox.TeamUserSelectorArg

        public init(newRole: Dropbox.TeamAdminTier, user: Dropbox.TeamUserSelectorArg) {
            self.newRole = newRole
            self.user = user
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetAdminPermissionsV2: Hashable, Sendable, JSON.Coded {
        public var user: Dropbox.TeamUserSelectorArg
        public var newRoles: [String]?

        public init(user: Dropbox.TeamUserSelectorArg, newRoles: [String]? = nil) {
            self.user = user
            self.newRoles = newRoles
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetProfile: Hashable, Sendable, JSON.Coded {
        public var user: Dropbox.TeamUserSelectorArg
        public var newEmail: String?
        public var newExternalId: String?
        public var newGivenName: String?
        public var newIsDirectoryRestricted: Bool?
        public var newPersistentId: String?
        public var newSurname: String?

        public init(
            user: Dropbox.TeamUserSelectorArg,
            newEmail: String? = nil,
            newExternalId: String? = nil,
            newGivenName: String? = nil,
            newIsDirectoryRestricted: Bool? = nil,
            newPersistentId: String? = nil,
            newSurname: String? = nil
        ) {
            self.user = user
            self.newEmail = newEmail
            self.newExternalId = newExternalId
            self.newGivenName = newGivenName
            self.newIsDirectoryRestricted = newIsDirectoryRestricted
            self.newPersistentId = newPersistentId
            self.newSurname = newSurname
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetProfilePhoto: Hashable, Sendable, JSON.Coded {
        public var photo: Dropbox.AccountPhotoSourceArgBase64Data
        public var user: Dropbox.TeamUserSelectorArg

        public init(photo: Dropbox.AccountPhotoSourceArgBase64Data, user: Dropbox.TeamUserSelectorArg) {
            self.photo = photo
            self.user = user
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetProfilePhotoV2: Hashable, Sendable, JSON.Coded {
        public var photo: Dropbox.AccountPhotoSourceArgBase64Data
        public var user: Dropbox.TeamUserSelectorArg

        public init(photo: Dropbox.AccountPhotoSourceArgBase64Data, user: Dropbox.TeamUserSelectorArg) {
            self.photo = photo
            self.user = user
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetProfileV2: Hashable, Sendable, JSON.Coded {
        public var user: Dropbox.TeamUserSelectorArg
        public var newEmail: String?
        public var newExternalId: String?
        public var newGivenName: String?
        public var newIsDirectoryRestricted: Bool?
        public var newPersistentId: String?
        public var newSurname: String?

        public init(
            user: Dropbox.TeamUserSelectorArg,
            newEmail: String? = nil,
            newExternalId: String? = nil,
            newGivenName: String? = nil,
            newIsDirectoryRestricted: Bool? = nil,
            newPersistentId: String? = nil,
            newSurname: String? = nil
        ) {
            self.user = user
            self.newEmail = newEmail
            self.newExternalId = newExternalId
            self.newGivenName = newGivenName
            self.newIsDirectoryRestricted = newIsDirectoryRestricted
            self.newPersistentId = newPersistentId
            self.newSurname = newSurname
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Suspend: Hashable, Sendable, JSON.Coded {
        public var user: Dropbox.TeamUserSelectorArg
        public var wipeData: Bool?

        public init(user: Dropbox.TeamUserSelectorArg, wipeData: Bool? = nil) {
            self.user = user
            self.wipeData = wipeData
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuspendBatch: Hashable, Sendable, JSON.Coded {
        public var members: [Dropbox.MembersPageMembersSuspendBatchTarget]

        public init(members: [Dropbox.MembersPageMembersSuspendBatchTarget]) {
            self.members = members
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuspendBatchJobStatusCheck: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts2.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unsuspend: Hashable, Sendable, JSON.Coded {
        public var user: Dropbox.TeamUserSelectorArg

        public init(user: Dropbox.TeamUserSelectorArg) {
            self.user = user
        }
    }
}

extension DropboxContracts2.Team.Members {
    public enum Reply {}
}

extension DropboxContracts2.Team.Members.Reply {
    public struct AddHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct AddJobStatusGetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct AddJobStatusGetV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct AddV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct DeleteFormerMemberFilesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct DeleteProfilePhotoHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct DeleteProfilePhotoV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct GetAvailableTeamMemberRolesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct GetInfoHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct GetInfoV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct ListContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct ListContinueV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct ListV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct MoveFormerMemberFilesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct MoveFormerMemberFilesJobStatusCheckHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct RecoverHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct RemoveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct RemoveJobStatusGetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct SendWelcomeEmailHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct SetAdminPermissionsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct SetAdminPermissionsV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct SetProfileHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct SetProfilePhotoHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct SetProfilePhotoV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct SetProfileV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct SuspendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct SuspendBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct SuspendBatchJobStatusCheckHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply {
    public struct UnsuspendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.AddHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.AddHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.AddJobStatusGetHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.AddJobStatusGetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.AddJobStatusGetV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.AddJobStatusGetV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.AddV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.AddV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.DeleteFormerMemberFilesHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.DeleteFormerMemberFilesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.DeleteProfilePhotoHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.DeleteProfilePhotoHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.DeleteProfilePhotoV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.DeleteProfilePhotoV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.GetAvailableTeamMemberRolesHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.GetAvailableTeamMemberRolesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.GetInfoHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.GetInfoHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.GetInfoV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.GetInfoV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.ListHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.ListContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.ListContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.ListContinueV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.ListContinueV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.ListV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.ListV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.MoveFormerMemberFilesHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.MoveFormerMemberFilesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.MoveFormerMemberFilesJobStatusCheckHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.MoveFormerMemberFilesJobStatusCheckHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.RecoverHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.RecoverHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.RemoveHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.RemoveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.RemoveJobStatusGetHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.RemoveJobStatusGetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.SendWelcomeEmailHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.SendWelcomeEmailHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.SetAdminPermissionsHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.SetAdminPermissionsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.SetAdminPermissionsV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.SetAdminPermissionsV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.SetProfileHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.SetProfileHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.SetProfilePhotoHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.SetProfilePhotoHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.SetProfilePhotoV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.SetProfilePhotoV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.SetProfileV2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.SetProfileV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.SuspendHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.SuspendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.SuspendBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.SuspendBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.SuspendBatchJobStatusCheckHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.SuspendBatchJobStatusCheckHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.Reply.UnsuspendHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.Reply.UnsuspendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
