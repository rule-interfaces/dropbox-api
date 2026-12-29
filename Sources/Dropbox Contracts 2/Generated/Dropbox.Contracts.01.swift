public import Byte
import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import Dropbox_Types_8
public import Form
public import Form_JSON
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

extension DropboxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sharing: Sharing.Interface, Sendable {
        public protocol Interface {
            func addFileMember(
                _ request: DropboxContracts2.Sharing.Request.AddFileMember
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.AddFileMemberHeaders, [Dropbox.SharingFileMemberActionResult]>
            func addFolderMember(
                _ request: DropboxContracts2.Sharing.Request.AddFolderMember
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.AddFolderMemberHeaders, HTTP.Reply.Nothing>
            func checkJobStatus(
                _ request: DropboxContracts2.Sharing.Request.CheckJobStatus
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.CheckJobStatusHeaders, Dropbox.SharingJobStatus>
            func checkRemoveMemberJobStatus(
                _ request: DropboxContracts2.Sharing.Request.CheckRemoveMemberJobStatus
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.CheckRemoveMemberJobStatusHeaders, Dropbox.SharingRemoveMemberJobStatus>
            func checkShareJobStatus(
                _ request: DropboxContracts2.Sharing.Request.CheckShareJobStatus
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.CheckShareJobStatusHeaders, Dropbox.SharingShareFolderJobStatus>
            func createSharedLink(
                _ request: DropboxContracts2.Sharing.Request.CreateSharedLink
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.CreateSharedLinkHeaders, Dropbox.SharingPathLinkMetadata>
            func createSharedLinkWithSettings(
                _ request: DropboxContracts2.Sharing.Request.CreateSharedLinkWithSettings
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.CreateSharedLinkWithSettingsHeaders, Dropbox.SharingSharedLinkMetadata>
            func getFileMetadata(
                _ request: DropboxContracts2.Sharing.Request.GetFileMetadata
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.GetFileMetadataHeaders, Dropbox.SharingSharedFileMetadata>
            func getFileMetadataBatch(
                _ request: DropboxContracts2.Sharing.Request.GetFileMetadataBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.GetFileMetadataBatchHeaders, [Dropbox.SharingGetFileMetadataBatchResult]>
            func getFolderMetadata(
                _ request: DropboxContracts2.Sharing.Request.GetFolderMetadata
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.GetFolderMetadataHeaders, Dropbox.SharingSharedFolderMetadata>
            func getSharedLinkFile(
                _ headers: DropboxContracts2.Sharing.Request.GetSharedLinkFileHeaders
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.GetSharedLinkFileHeaders, [Byte]>
            func getSharedLinkMetadata(
                _ request: DropboxContracts2.Sharing.Request.GetSharedLinkMetadata
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.GetSharedLinkMetadataHeaders, Dropbox.SharingSharedLinkMetadata>
            func getSharedLinks(
                _ request: Dropbox.SharingGetSharedLinksArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.GetSharedLinksHeaders, Dropbox.SharingGetSharedLinksResult>
            func listFileMembers(
                _ request: DropboxContracts2.Sharing.Request.ListFileMembers
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFileMembersHeaders, Dropbox.SharingSharedFileMembers>
            func listFileMembersBatch(
                _ request: DropboxContracts2.Sharing.Request.ListFileMembersBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFileMembersBatchHeaders, [Dropbox.SharingListFileMembersBatchResult]>
            func listFileMembersContinue(
                _ request: DropboxContracts2.Sharing.Request.ListFileMembersContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFileMembersContinueHeaders, Dropbox.SharingSharedFileMembers>
            func listFolderMembers(
                _ request: DropboxContracts2.Sharing.Request.ListFolderMembers
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFolderMembersHeaders, Dropbox.SharingSharedFolderMembers>
            func listFolderMembersContinue(
                _ request: DropboxContracts2.Sharing.Request.ListFolderMembersContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFolderMembersContinueHeaders, Dropbox.SharingSharedFolderMembers>
            func listFolders(
                _ request: Dropbox.SharingListFoldersArgs
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFoldersHeaders, Dropbox.SharingListFoldersResult>
            func listFoldersContinue(
                _ request: DropboxContracts2.Sharing.Request.ListFoldersContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListFoldersContinueHeaders, Dropbox.SharingListFoldersResult>
            func listMountableFolders(
                _ request: Dropbox.SharingListFoldersArgs
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListMountableFoldersHeaders, Dropbox.SharingListFoldersResult>
            func listMountableFoldersContinue(
                _ request: DropboxContracts2.Sharing.Request.ListMountableFoldersContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListMountableFoldersContinueHeaders, Dropbox.SharingListFoldersResult>
            func listReceivedFiles(
                _ request: Dropbox.SharingListFilesArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListReceivedFilesHeaders, Dropbox.SharingListFilesResult>
            func listReceivedFilesContinue(
                _ request: DropboxContracts2.Sharing.Request.ListReceivedFilesContinue
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListReceivedFilesContinueHeaders, Dropbox.SharingListFilesResult>
            func listSharedLinks(
                _ request: Dropbox.SharingListSharedLinksArg
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ListSharedLinksHeaders, Dropbox.SharingListSharedLinksResult>
            func modifySharedLinkSettings(
                _ request: DropboxContracts2.Sharing.Request.ModifySharedLinkSettings
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ModifySharedLinkSettingsHeaders, Dropbox.SharingSharedLinkMetadata>
            func mountFolder(
                _ request: DropboxContracts2.Sharing.Request.MountFolder
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.MountFolderHeaders, Dropbox.SharingSharedFolderMetadata>
            func relinquishAccess(
                _ request: DropboxContracts2.Sharing.Request.RelinquishAccess
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.RelinquishAccessHeaders, JSON>
            func relinquishFileMembership(
                _ request: DropboxContracts2.Sharing.Request.RelinquishFileMembership
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.RelinquishFileMembershipHeaders, HTTP.Reply.Nothing>
            func relinquishFolderMembership(
                _ request: DropboxContracts2.Sharing.Request.RelinquishFolderMembership
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.RelinquishFolderMembershipHeaders, Dropbox.AsyncCommonLaunchEmptyResult>
            func removeFileMember2(
                _ request: DropboxContracts2.Sharing.Request.RemoveFileMember2
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.RemoveFileMember2Headers, Dropbox.SharingFileMemberRemoveActionResult>
            func removeFolderMember(
                _ request: DropboxContracts2.Sharing.Request.RemoveFolderMember
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.RemoveFolderMemberHeaders, Dropbox.AsyncCommonLaunchResultBaseAsyncJobId>
            func revokeSharedLink(
                _ request: DropboxContracts2.Sharing.Request.RevokeSharedLink
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.RevokeSharedLinkHeaders, HTTP.Reply.Nothing>
            func setAccessInheritance(
                _ request: DropboxContracts2.Sharing.Request.SetAccessInheritance
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.SetAccessInheritanceHeaders, Dropbox.SharingShareFolderLaunch>
            func shareFolder(
                _ request: DropboxContracts2.Sharing.Request.ShareFolder
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.ShareFolderHeaders, Dropbox.SharingShareFolderLaunch>
            func transferFolder(
                _ request: DropboxContracts2.Sharing.Request.TransferFolder
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.TransferFolderHeaders, HTTP.Reply.Nothing>
            func unmountFolder(
                _ request: DropboxContracts2.Sharing.Request.UnmountFolder
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UnmountFolderHeaders, HTTP.Reply.Nothing>
            func unshareFile(
                _ request: DropboxContracts2.Sharing.Request.UnshareFile
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UnshareFileHeaders, HTTP.Reply.Nothing>
            func unshareFolder(
                _ request: DropboxContracts2.Sharing.Request.UnshareFolder
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UnshareFolderHeaders, Dropbox.AsyncCommonLaunchEmptyResult>
            func updateFileMember(
                _ request: DropboxContracts2.Sharing.Request.UpdateFileMember
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UpdateFileMemberHeaders, Dropbox.SharingMemberAccessLevelResult>
            func updateFilePolicy(
                _ request: DropboxContracts2.Sharing.Request.UpdateFilePolicy
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UpdateFilePolicyHeaders, Dropbox.SharingSharedFileMetadata>
            func updateFolderMember(
                _ request: DropboxContracts2.Sharing.Request.UpdateFolderMember
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UpdateFolderMemberHeaders, Dropbox.SharingMemberAccessLevelResult>
            func updateFolderPolicy(
                _ request: DropboxContracts2.Sharing.Request.UpdateFolderPolicy
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Sharing.Reply.UpdateFolderPolicyHeaders, Dropbox.SharingSharedFolderMetadata>
        }
    }
}

extension DropboxContracts2.Sharing: HTTP.Interface {}

extension DropboxContracts2.Sharing.AddFileMember: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/add_file_member"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.AddFileMember.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.AddFileMemberHeaders>, HTTP.Reply.JSON<[Dropbox.SharingFileMemberActionResult].Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.AddFileMemberHeaders.self), HTTP.Reply.JSON([Dropbox.SharingFileMemberActionResult].coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.AddFolderMember: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/add_folder_member"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.AddFolderMember.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.AddFolderMemberHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.AddFolderMemberHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.CheckJobStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/check_job_status"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.CheckJobStatus.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.CheckJobStatusHeaders>, HTTP.Reply.JSON<Dropbox.SharingJobStatus.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.CheckJobStatusHeaders.self), HTTP.Reply.JSON(Dropbox.SharingJobStatus.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.CheckRemoveMemberJobStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/check_remove_member_job_status"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.CheckRemoveMemberJobStatus.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.CheckRemoveMemberJobStatusHeaders>, HTTP.Reply.JSON<Dropbox.SharingRemoveMemberJobStatus.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.CheckRemoveMemberJobStatusHeaders.self), HTTP.Reply.JSON(Dropbox.SharingRemoveMemberJobStatus.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.CheckShareJobStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/check_share_job_status"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.CheckShareJobStatus.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.CheckShareJobStatusHeaders>, HTTP.Reply.JSON<Dropbox.SharingShareFolderJobStatus.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.CheckShareJobStatusHeaders.self), HTTP.Reply.JSON(Dropbox.SharingShareFolderJobStatus.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.CreateSharedLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/create_shared_link"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.CreateSharedLink.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.CreateSharedLinkHeaders>, HTTP.Reply.JSON<Dropbox.SharingPathLinkMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.CreateSharedLinkHeaders.self), HTTP.Reply.JSON(Dropbox.SharingPathLinkMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.CreateSharedLinkWithSettings: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/create_shared_link_with_settings"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.CreateSharedLinkWithSettings.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.CreateSharedLinkWithSettingsHeaders>, HTTP.Reply.JSON<Dropbox.SharingSharedLinkMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.CreateSharedLinkWithSettingsHeaders.self), HTTP.Reply.JSON(Dropbox.SharingSharedLinkMetadata.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.GetFileMetadata: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/get_file_metadata"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.GetFileMetadata.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.GetFileMetadataHeaders>, HTTP.Reply.JSON<Dropbox.SharingSharedFileMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.GetFileMetadataHeaders.self), HTTP.Reply.JSON(Dropbox.SharingSharedFileMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.GetFileMetadataBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/get_file_metadata/batch"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.GetFileMetadataBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.GetFileMetadataBatchHeaders>, HTTP.Reply.JSON<[Dropbox.SharingGetFileMetadataBatchResult].Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.GetFileMetadataBatchHeaders.self), HTTP.Reply.JSON([Dropbox.SharingGetFileMetadataBatchResult].coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.GetFolderMetadata: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/get_folder_metadata"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.GetFolderMetadata.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.GetFolderMetadataHeaders>, HTTP.Reply.JSON<Dropbox.SharingSharedFolderMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.GetFolderMetadataHeaders.self), HTTP.Reply.JSON(Dropbox.SharingSharedFolderMetadata.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.GetSharedLinkFile: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/get_shared_link_file"
        HTTP.Header.record(DropboxContracts2.Sharing.Request.GetSharedLinkFileHeaders.self)
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.GetSharedLinkFileHeaders>, HTTP.Reply.Octets>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.GetSharedLinkFileHeaders.self), HTTP.Reply.Octets()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.GetSharedLinkMetadata: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/get_shared_link_metadata"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.GetSharedLinkMetadata.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.GetSharedLinkMetadataHeaders>, HTTP.Reply.JSON<Dropbox.SharingSharedLinkMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.GetSharedLinkMetadataHeaders.self), HTTP.Reply.JSON(Dropbox.SharingSharedLinkMetadata.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.GetSharedLinks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/get_shared_links"
        HTTP.Body.json(Dropbox.SharingGetSharedLinksArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.GetSharedLinksHeaders>, HTTP.Reply.JSON<Dropbox.SharingGetSharedLinksResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.GetSharedLinksHeaders.self), HTTP.Reply.JSON(Dropbox.SharingGetSharedLinksResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.ListFileMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/list_file_members"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.ListFileMembers.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ListFileMembersHeaders>, HTTP.Reply.JSON<Dropbox.SharingSharedFileMembers.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ListFileMembersHeaders.self), HTTP.Reply.JSON(Dropbox.SharingSharedFileMembers.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.ListFileMembersBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/list_file_members/batch"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.ListFileMembersBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ListFileMembersBatchHeaders>, HTTP.Reply.JSON<[Dropbox.SharingListFileMembersBatchResult].Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ListFileMembersBatchHeaders.self), HTTP.Reply.JSON([Dropbox.SharingListFileMembersBatchResult].coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.ListFileMembersContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/list_file_members/continue"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.ListFileMembersContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ListFileMembersContinueHeaders>, HTTP.Reply.JSON<Dropbox.SharingSharedFileMembers.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ListFileMembersContinueHeaders.self), HTTP.Reply.JSON(Dropbox.SharingSharedFileMembers.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.ListFolderMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/list_folder_members"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.ListFolderMembers.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ListFolderMembersHeaders>, HTTP.Reply.JSON<Dropbox.SharingSharedFolderMembers.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ListFolderMembersHeaders.self), HTTP.Reply.JSON(Dropbox.SharingSharedFolderMembers.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.ListFolderMembersContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/list_folder_members/continue"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.ListFolderMembersContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ListFolderMembersContinueHeaders>, HTTP.Reply.JSON<Dropbox.SharingSharedFolderMembers.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ListFolderMembersContinueHeaders.self), HTTP.Reply.JSON(Dropbox.SharingSharedFolderMembers.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.ListFolders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/list_folders"
        HTTP.Body.json(Dropbox.SharingListFoldersArgs.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ListFoldersHeaders>, HTTP.Reply.JSON<Dropbox.SharingListFoldersResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ListFoldersHeaders.self), HTTP.Reply.JSON(Dropbox.SharingListFoldersResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.ListFoldersContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/list_folders/continue"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.ListFoldersContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ListFoldersContinueHeaders>, HTTP.Reply.JSON<Dropbox.SharingListFoldersResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ListFoldersContinueHeaders.self), HTTP.Reply.JSON(Dropbox.SharingListFoldersResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.ListMountableFolders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/list_mountable_folders"
        HTTP.Body.json(Dropbox.SharingListFoldersArgs.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ListMountableFoldersHeaders>, HTTP.Reply.JSON<Dropbox.SharingListFoldersResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ListMountableFoldersHeaders.self), HTTP.Reply.JSON(Dropbox.SharingListFoldersResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.ListMountableFoldersContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/list_mountable_folders/continue"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.ListMountableFoldersContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ListMountableFoldersContinueHeaders>, HTTP.Reply.JSON<Dropbox.SharingListFoldersResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ListMountableFoldersContinueHeaders.self), HTTP.Reply.JSON(Dropbox.SharingListFoldersResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.ListReceivedFiles: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/list_received_files"
        HTTP.Body.json(Dropbox.SharingListFilesArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ListReceivedFilesHeaders>, HTTP.Reply.JSON<Dropbox.SharingListFilesResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ListReceivedFilesHeaders.self), HTTP.Reply.JSON(Dropbox.SharingListFilesResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.ListReceivedFilesContinue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/list_received_files/continue"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.ListReceivedFilesContinue.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ListReceivedFilesContinueHeaders>, HTTP.Reply.JSON<Dropbox.SharingListFilesResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ListReceivedFilesContinueHeaders.self), HTTP.Reply.JSON(Dropbox.SharingListFilesResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.ListSharedLinks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/list_shared_links"
        HTTP.Body.json(Dropbox.SharingListSharedLinksArg.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ListSharedLinksHeaders>, HTTP.Reply.JSON<Dropbox.SharingListSharedLinksResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ListSharedLinksHeaders.self), HTTP.Reply.JSON(Dropbox.SharingListSharedLinksResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.ModifySharedLinkSettings: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/modify_shared_link_settings"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.ModifySharedLinkSettings.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ModifySharedLinkSettingsHeaders>, HTTP.Reply.JSON<Dropbox.SharingSharedLinkMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ModifySharedLinkSettingsHeaders.self), HTTP.Reply.JSON(Dropbox.SharingSharedLinkMetadata.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.MountFolder: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/mount_folder"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.MountFolder.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.MountFolderHeaders>, HTTP.Reply.JSON<Dropbox.SharingSharedFolderMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.MountFolderHeaders.self), HTTP.Reply.JSON(Dropbox.SharingSharedFolderMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.RelinquishAccess: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/relinquish_access"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.RelinquishAccess.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.RelinquishAccessHeaders>, HTTP.Reply.JSON<JSON.Codec>>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.RelinquishAccessHeaders.self), HTTP.Reply.JSON(JSON.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.RelinquishFileMembership: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/relinquish_file_membership"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.RelinquishFileMembership.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.RelinquishFileMembershipHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.RelinquishFileMembershipHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.RelinquishFolderMembership: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/relinquish_folder_membership"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.RelinquishFolderMembership.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.RelinquishFolderMembershipHeaders>, HTTP.Reply.JSON<Dropbox.AsyncCommonLaunchEmptyResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.RelinquishFolderMembershipHeaders.self), HTTP.Reply.JSON(Dropbox.AsyncCommonLaunchEmptyResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.RemoveFileMember2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/remove_file_member_2"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.RemoveFileMember2.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.RemoveFileMember2Headers>, HTTP.Reply.JSON<Dropbox.SharingFileMemberRemoveActionResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.RemoveFileMember2Headers.self), HTTP.Reply.JSON(Dropbox.SharingFileMemberRemoveActionResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.RemoveFolderMember: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/remove_folder_member"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.RemoveFolderMember.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.RemoveFolderMemberHeaders>, HTTP.Reply.JSON<Dropbox.AsyncCommonLaunchResultBaseAsyncJobId.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.RemoveFolderMemberHeaders.self), HTTP.Reply.JSON(Dropbox.AsyncCommonLaunchResultBaseAsyncJobId.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.RevokeSharedLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/revoke_shared_link"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.RevokeSharedLink.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.RevokeSharedLinkHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.RevokeSharedLinkHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.SetAccessInheritance: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/set_access_inheritance"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.SetAccessInheritance.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.SetAccessInheritanceHeaders>, HTTP.Reply.JSON<Dropbox.SharingShareFolderLaunch.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.SetAccessInheritanceHeaders.self), HTTP.Reply.JSON(Dropbox.SharingShareFolderLaunch.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.ShareFolder: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/share_folder"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.ShareFolder.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.ShareFolderHeaders>, HTTP.Reply.JSON<Dropbox.SharingShareFolderLaunch.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.ShareFolderHeaders.self), HTTP.Reply.JSON(Dropbox.SharingShareFolderLaunch.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.TransferFolder: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/transfer_folder"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.TransferFolder.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.TransferFolderHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.TransferFolderHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.UnmountFolder: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/unmount_folder"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.UnmountFolder.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.UnmountFolderHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.UnmountFolderHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.UnshareFile: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/unshare_file"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.UnshareFile.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.UnshareFileHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.UnshareFileHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.UnshareFolder: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/unshare_folder"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.UnshareFolder.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.UnshareFolderHeaders>, HTTP.Reply.JSON<Dropbox.AsyncCommonLaunchEmptyResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.UnshareFolderHeaders.self), HTTP.Reply.JSON(Dropbox.AsyncCommonLaunchEmptyResult.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.UpdateFileMember: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/update_file_member"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.UpdateFileMember.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.UpdateFileMemberHeaders>, HTTP.Reply.JSON<Dropbox.SharingMemberAccessLevelResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.UpdateFileMemberHeaders.self), HTTP.Reply.JSON(Dropbox.SharingMemberAccessLevelResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.UpdateFilePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/update_file_policy"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.UpdateFilePolicy.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.UpdateFilePolicyHeaders>, HTTP.Reply.JSON<Dropbox.SharingSharedFileMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.UpdateFilePolicyHeaders.self), HTTP.Reply.JSON(Dropbox.SharingSharedFileMetadata.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts2.Sharing.UpdateFolderMember: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/update_folder_member"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.UpdateFolderMember.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.UpdateFolderMemberHeaders>, HTTP.Reply.JSON<Dropbox.SharingMemberAccessLevelResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.UpdateFolderMemberHeaders.self), HTTP.Reply.JSON(Dropbox.SharingMemberAccessLevelResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing.UpdateFolderPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/sharing/update_folder_policy"
        HTTP.Body.json(DropboxContracts2.Sharing.Request.UpdateFolderPolicy.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Sharing.Reply.UpdateFolderPolicyHeaders>, HTTP.Reply.JSON<Dropbox.SharingSharedFolderMetadata.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Sharing.Reply.UpdateFolderPolicyHeaders.self), HTTP.Reply.JSON(Dropbox.SharingSharedFolderMetadata.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Sharing {
    public enum Request {}
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddFileMember: Hashable, Sendable, JSON.Coded {
        public var file: String
        public var members: [Dropbox.SharingMemberSelectorRequest]
        public var accessLevel: Dropbox.SharingAccessLevelRequest?
        public var addMessageAsComment: Bool?
        public var customMessage: String?
        public var quiet: Bool?

        public init(
            file: String,
            members: [Dropbox.SharingMemberSelectorRequest],
            accessLevel: Dropbox.SharingAccessLevelRequest? = nil,
            addMessageAsComment: Bool? = nil,
            customMessage: String? = nil,
            quiet: Bool? = nil
        ) {
            self.file = file
            self.members = members
            self.accessLevel = accessLevel
            self.addMessageAsComment = addMessageAsComment
            self.customMessage = customMessage
            self.quiet = quiet
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddFolderMember: Hashable, Sendable, JSON.Coded {
        public var members: [Dropbox.SharingAddMember]
        public var sharedFolderId: String
        public var customMessage: String?
        public var quiet: Bool?

        public init(members: [Dropbox.SharingAddMember], sharedFolderId: String, customMessage: String? = nil, quiet: Bool? = nil) {
            self.members = members
            self.sharedFolderId = sharedFolderId
            self.customMessage = customMessage
            self.quiet = quiet
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckJobStatus: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckRemoveMemberJobStatus: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckShareJobStatus: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String

        public init(asyncJobId: String) {
            self.asyncJobId = asyncJobId
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSharedLink: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var pendingUpload: Dropbox.SharingPendingUploadMode?
        public var shortUrl: Bool?

        public init(path: String, pendingUpload: Dropbox.SharingPendingUploadMode? = nil, shortUrl: Bool? = nil) {
            self.path = path
            self.pendingUpload = pendingUpload
            self.shortUrl = shortUrl
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSharedLinkWithSettings: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var settings: Dropbox.SharingSharedLinkSettings?

        public init(path: String, settings: Dropbox.SharingSharedLinkSettings? = nil) {
            self.path = path
            self.settings = settings
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFileMetadata: Hashable, Sendable, JSON.Coded {
        public var file: String
        public var actions: [Dropbox.SharingFileActionRequest]?

        public init(file: String, actions: [Dropbox.SharingFileActionRequest]? = nil) {
            self.file = file
            self.actions = actions
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFileMetadataBatch: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public var actions: [Dropbox.SharingFileActionRequest]?

        public init(files: [String], actions: [Dropbox.SharingFileActionRequest]? = nil) {
            self.files = files
            self.actions = actions
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFolderMetadata: Hashable, Sendable, JSON.Coded {
        public var sharedFolderId: String
        public var actions: [Dropbox.SharingFolderActionRequest]?

        public init(sharedFolderId: String, actions: [Dropbox.SharingFolderActionRequest]? = nil) {
            self.sharedFolderId = sharedFolderId
            self.actions = actions
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    public struct GetSharedLinkFileHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.SharingGetSharedLinkFileArg

        public init(argument: Dropbox.SharingGetSharedLinkFileArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSharedLinkMetadata: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var linkPassword: String?
        public var path: String?

        public init(url: String, linkPassword: String? = nil, path: String? = nil) {
            self.url = url
            self.linkPassword = linkPassword
            self.path = path
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFileMembers: Hashable, Sendable, JSON.Coded {
        public var file: String
        public var actions: [Dropbox.SharingMemberActionRequest]?
        public var includeInherited: Bool?
        public var limit: UInt32?

        public init(file: String, actions: [Dropbox.SharingMemberActionRequest]? = nil, includeInherited: Bool? = nil, limit: UInt32? = nil) {
            self.file = file
            self.actions = actions
            self.includeInherited = includeInherited
            self.limit = limit
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFileMembersBatch: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public var limit: UInt32?

        public init(files: [String], limit: UInt32? = nil) {
            self.files = files
            self.limit = limit
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFileMembersContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFolderMembers: Hashable, Sendable, JSON.Coded {
        public var sharedFolderId: String
        public var actions: [Dropbox.SharingMemberActionRequest]?
        public var limit: UInt32?
        public var path: String?

        public init(sharedFolderId: String, actions: [Dropbox.SharingMemberActionRequest]? = nil, limit: UInt32? = nil, path: String? = nil) {
            self.sharedFolderId = sharedFolderId
            self.actions = actions
            self.limit = limit
            self.path = path
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFolderMembersContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFoldersContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMountableFoldersContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListReceivedFilesContinue: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifySharedLinkSettings: Hashable, Sendable, JSON.Coded {
        public var settings: Dropbox.SharingSharedLinkSettings
        public var url: String
        public var removeExpiration: Bool?

        public init(settings: Dropbox.SharingSharedLinkSettings, url: String, removeExpiration: Bool? = nil) {
            self.settings = settings
            self.url = url
            self.removeExpiration = removeExpiration
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MountFolder: Hashable, Sendable, JSON.Coded {
        public var sharedFolderId: String

        public init(sharedFolderId: String) {
            self.sharedFolderId = sharedFolderId
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelinquishAccess: Hashable, Sendable, JSON.Coded {
        public var fileId: String

        public init(fileId: String) {
            self.fileId = fileId
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelinquishFileMembership: Hashable, Sendable, JSON.Coded {
        public var file: String

        public init(file: String) {
            self.file = file
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelinquishFolderMembership: Hashable, Sendable, JSON.Coded {
        public var sharedFolderId: String
        public var leaveACopy: Bool?

        public init(sharedFolderId: String, leaveACopy: Bool? = nil) {
            self.sharedFolderId = sharedFolderId
            self.leaveACopy = leaveACopy
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveFileMember2: Hashable, Sendable, JSON.Coded {
        public var file: String
        public var member: Dropbox.SharingMemberSelectorRequest

        public init(file: String, member: Dropbox.SharingMemberSelectorRequest) {
            self.file = file
            self.member = member
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveFolderMember: Hashable, Sendable, JSON.Coded {
        public var leaveACopy: Bool
        public var member: Dropbox.SharingMemberSelectorRequest
        public var sharedFolderId: String

        public init(leaveACopy: Bool, member: Dropbox.SharingMemberSelectorRequest, sharedFolderId: String) {
            self.leaveACopy = leaveACopy
            self.member = member
            self.sharedFolderId = sharedFolderId
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeSharedLink: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetAccessInheritance: Hashable, Sendable, JSON.Coded {
        public var sharedFolderId: String
        public var accessInheritance: Dropbox.SharingAccessInheritanceRequest?

        public init(sharedFolderId: String, accessInheritance: Dropbox.SharingAccessInheritanceRequest? = nil) {
            self.sharedFolderId = sharedFolderId
            self.accessInheritance = accessInheritance
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShareFolder: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var accessInheritance: Dropbox.SharingAccessInheritanceRequest?
        public var aclUpdatePolicy: Dropbox.SharingAclUpdatePolicyRequest?
        public var forceAsync: Bool?
        public var memberPolicy: Dropbox.SharingMemberPolicyRequest?
        public var sharedLinkPolicy: Dropbox.SharingSharedLinkPolicyRequest?
        public var viewerInfoPolicy: Dropbox.SharingViewerInfoPolicyRequest?
        public var actions: [Dropbox.SharingFolderActionRequest]?
        public var linkSettings: Dropbox.SharingLinkSettings?

        public init(
            path: String,
            accessInheritance: Dropbox.SharingAccessInheritanceRequest? = nil,
            aclUpdatePolicy: Dropbox.SharingAclUpdatePolicyRequest? = nil,
            forceAsync: Bool? = nil,
            memberPolicy: Dropbox.SharingMemberPolicyRequest? = nil,
            sharedLinkPolicy: Dropbox.SharingSharedLinkPolicyRequest? = nil,
            viewerInfoPolicy: Dropbox.SharingViewerInfoPolicyRequest? = nil,
            actions: [Dropbox.SharingFolderActionRequest]? = nil,
            linkSettings: Dropbox.SharingLinkSettings? = nil
        ) {
            self.path = path
            self.accessInheritance = accessInheritance
            self.aclUpdatePolicy = aclUpdatePolicy
            self.forceAsync = forceAsync
            self.memberPolicy = memberPolicy
            self.sharedLinkPolicy = sharedLinkPolicy
            self.viewerInfoPolicy = viewerInfoPolicy
            self.actions = actions
            self.linkSettings = linkSettings
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferFolder: Hashable, Sendable, JSON.Coded {
        public var sharedFolderId: String
        public var toDropboxId: String

        public init(sharedFolderId: String, toDropboxId: String) {
            self.sharedFolderId = sharedFolderId
            self.toDropboxId = toDropboxId
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmountFolder: Hashable, Sendable, JSON.Coded {
        public var sharedFolderId: String

        public init(sharedFolderId: String) {
            self.sharedFolderId = sharedFolderId
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnshareFile: Hashable, Sendable, JSON.Coded {
        public var file: String

        public init(file: String) {
            self.file = file
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnshareFolder: Hashable, Sendable, JSON.Coded {
        public var sharedFolderId: String
        public var leaveACopy: Bool?

        public init(sharedFolderId: String, leaveACopy: Bool? = nil) {
            self.sharedFolderId = sharedFolderId
            self.leaveACopy = leaveACopy
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFileMember: Hashable, Sendable, JSON.Coded {
        public var accessLevel: Dropbox.SharingAccessLevelRequest
        public var file: String
        public var member: Dropbox.SharingMemberSelectorRequest

        public init(accessLevel: Dropbox.SharingAccessLevelRequest, file: String, member: Dropbox.SharingMemberSelectorRequest) {
            self.accessLevel = accessLevel
            self.file = file
            self.member = member
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFilePolicy: Hashable, Sendable, JSON.Coded {
        public var file: String
        public var actions: [Dropbox.SharingFileActionRequest]?
        public var linkSettings: Dropbox.SharingLinkSettings?
        public var viewerInfoPolicy: Dropbox.SharingViewerInfoPolicyRequest?

        public init(
            file: String,
            actions: [Dropbox.SharingFileActionRequest]? = nil,
            linkSettings: Dropbox.SharingLinkSettings? = nil,
            viewerInfoPolicy: Dropbox.SharingViewerInfoPolicyRequest? = nil
        ) {
            self.file = file
            self.actions = actions
            self.linkSettings = linkSettings
            self.viewerInfoPolicy = viewerInfoPolicy
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFolderMember: Hashable, Sendable, JSON.Coded {
        public var accessLevel: Dropbox.SharingAccessLevelRequest
        public var member: Dropbox.SharingMemberSelectorRequest
        public var sharedFolderId: String

        public init(accessLevel: Dropbox.SharingAccessLevelRequest, member: Dropbox.SharingMemberSelectorRequest, sharedFolderId: String) {
            self.accessLevel = accessLevel
            self.member = member
            self.sharedFolderId = sharedFolderId
        }
    }
}

extension DropboxContracts2.Sharing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFolderPolicy: Hashable, Sendable, JSON.Coded {
        public var sharedFolderId: String
        public var aclUpdatePolicy: Dropbox.SharingAclUpdatePolicyRequest?
        public var actions: [Dropbox.SharingFolderActionRequest]?
        public var linkSettings: Dropbox.SharingLinkSettings?
        public var memberPolicy: Dropbox.SharingMemberPolicyRequest?
        public var sharedLinkPolicy: Dropbox.SharingSharedLinkPolicyRequest?
        public var viewerInfoPolicy: Dropbox.SharingViewerInfoPolicyRequest?

        public init(
            sharedFolderId: String,
            aclUpdatePolicy: Dropbox.SharingAclUpdatePolicyRequest? = nil,
            actions: [Dropbox.SharingFolderActionRequest]? = nil,
            linkSettings: Dropbox.SharingLinkSettings? = nil,
            memberPolicy: Dropbox.SharingMemberPolicyRequest? = nil,
            sharedLinkPolicy: Dropbox.SharingSharedLinkPolicyRequest? = nil,
            viewerInfoPolicy: Dropbox.SharingViewerInfoPolicyRequest? = nil
        ) {
            self.sharedFolderId = sharedFolderId
            self.aclUpdatePolicy = aclUpdatePolicy
            self.actions = actions
            self.linkSettings = linkSettings
            self.memberPolicy = memberPolicy
            self.sharedLinkPolicy = sharedLinkPolicy
            self.viewerInfoPolicy = viewerInfoPolicy
        }
    }
}

extension DropboxContracts2.Sharing {
    public enum Reply {}
}

extension DropboxContracts2.Sharing.Reply {
    public struct AddFileMemberHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct AddFolderMemberHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct CheckJobStatusHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct CheckRemoveMemberJobStatusHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct CheckShareJobStatusHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct CreateSharedLinkHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct CreateSharedLinkWithSettingsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct GetFileMetadataHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct GetFileMetadataBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct GetFolderMetadataHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct GetSharedLinkFileHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var result: Dropbox.SharingSharedLinkMetadata
        public var requestId: String?

        public init(result: Dropbox.SharingSharedLinkMetadata, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct GetSharedLinkMetadataHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct GetSharedLinksHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ListFileMembersHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ListFileMembersBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ListFileMembersContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ListFolderMembersHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ListFolderMembersContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ListFoldersHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ListFoldersContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ListMountableFoldersHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ListMountableFoldersContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ListReceivedFilesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ListReceivedFilesContinueHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ListSharedLinksHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ModifySharedLinkSettingsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct MountFolderHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct RelinquishAccessHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct RelinquishFileMembershipHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct RelinquishFolderMembershipHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct RemoveFileMember2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct RemoveFolderMemberHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct RevokeSharedLinkHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct SetAccessInheritanceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct ShareFolderHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct TransferFolderHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct UnmountFolderHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct UnshareFileHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct UnshareFolderHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct UpdateFileMemberHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct UpdateFilePolicyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct UpdateFolderMemberHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply {
    public struct UpdateFolderPolicyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.AddFileMemberHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.AddFileMemberHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.AddFolderMemberHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.AddFolderMemberHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.CheckJobStatusHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.CheckJobStatusHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.CheckRemoveMemberJobStatusHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.CheckRemoveMemberJobStatusHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.CheckShareJobStatusHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.CheckShareJobStatusHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.CreateSharedLinkHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.CreateSharedLinkHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.CreateSharedLinkWithSettingsHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.CreateSharedLinkWithSettingsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.GetFileMetadataHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.GetFileMetadataHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.GetFileMetadataBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.GetFileMetadataBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.GetFolderMetadataHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.GetFolderMetadataHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Request.GetSharedLinkFileHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Request.GetSharedLinkFileHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.SharingGetSharedLinkFileArg>

        public init(argument: JSON.Text<Dropbox.SharingGetSharedLinkFileArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts2.Sharing.Reply.GetSharedLinkFileHeaders {
    public static var names: [String] { ["Dropbox-API-Result", "X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(result: values.result.value, requestId: values.requestId)
    }

    public var values: Values { .init(result: .init(result), requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.GetSharedLinkFileHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Result")
        public var result: JSON.Text<Dropbox.SharingSharedLinkMetadata>
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(result: JSON.Text<Dropbox.SharingSharedLinkMetadata>, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.GetSharedLinkMetadataHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.GetSharedLinkMetadataHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.GetSharedLinksHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.GetSharedLinksHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ListFileMembersHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ListFileMembersHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ListFileMembersBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ListFileMembersBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ListFileMembersContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ListFileMembersContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ListFolderMembersHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ListFolderMembersHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ListFolderMembersContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ListFolderMembersContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ListFoldersHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ListFoldersHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ListFoldersContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ListFoldersContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ListMountableFoldersHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ListMountableFoldersHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ListMountableFoldersContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ListMountableFoldersContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ListReceivedFilesHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ListReceivedFilesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ListReceivedFilesContinueHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ListReceivedFilesContinueHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ListSharedLinksHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ListSharedLinksHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ModifySharedLinkSettingsHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ModifySharedLinkSettingsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.MountFolderHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.MountFolderHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.RelinquishAccessHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.RelinquishAccessHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.RelinquishFileMembershipHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.RelinquishFileMembershipHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.RelinquishFolderMembershipHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.RelinquishFolderMembershipHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.RemoveFileMember2Headers {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.RemoveFileMember2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.RemoveFolderMemberHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.RemoveFolderMemberHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.RevokeSharedLinkHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.RevokeSharedLinkHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.SetAccessInheritanceHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.SetAccessInheritanceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.ShareFolderHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.ShareFolderHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.TransferFolderHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.TransferFolderHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.UnmountFolderHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.UnmountFolderHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.UnshareFileHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.UnshareFileHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.UnshareFolderHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.UnshareFolderHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.UpdateFileMemberHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.UpdateFileMemberHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.UpdateFilePolicyHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.UpdateFilePolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.UpdateFolderMemberHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.UpdateFolderMemberHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Sharing.Reply.UpdateFolderPolicyHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Sharing.Reply.UpdateFolderPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
