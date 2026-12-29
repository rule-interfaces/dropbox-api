public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team {
    public struct Groups: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var groups: Dropbox.Path.Team.Groups { .init(contract: contract) }
}

extension Dropbox.Path.Team.Groups {
    public func create(
        groupName: String,
        addCreatorAsOwner: Bool? = nil,
        groupExternalId: String? = nil,
        groupManagementType: Dropbox.TeamCommonGroupManagementTypeRequest? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.TeamGroupFullInfo {
        try await self.contract.team.groups.create(
            DropboxContracts2.Team.Groups.Request.Create(groupName: groupName, addCreatorAsOwner: addCreatorAsOwner, groupExternalId: groupExternalId, groupManagementType: groupManagementType)
        ).body
    }

    public func delete(_ request: Dropbox.TeamGroupSelector) async throws(Dropbox.Failure) -> Dropbox.AsyncCommonLaunchEmptyResult { try await self.contract.team.groups.delete(request).body }

    public func getInfo(_ request: Dropbox.TeamGroupsSelector) async throws(Dropbox.Failure) -> [Dropbox.TeamGroupsGetInfoItem] { try await self.contract.team.groups.getInfo(request).body }

    public func list(_ request: Dropbox.TeamGroupsListArg) async throws(Dropbox.Failure) -> Dropbox.TeamGroupsListResult { try await self.contract.team.groups.list(request).body }

    public func listContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.TeamGroupsListResult {
        try await self.contract.team.groups.listContinue(DropboxContracts2.Team.Groups.Request.ListContinue(cursor: cursor)).body
    }

    public func update(
        group: Dropbox.TeamGroupSelector,
        returnMembers: Bool? = nil,
        newGroupExternalId: String? = nil,
        newGroupManagementType: Dropbox.TeamCommonGroupManagementTypeRequest? = nil,
        newGroupName: String? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.TeamGroupFullInfo {
        try await self.contract.team.groups.update(
            DropboxContracts2.Team.Groups.Request.Update(
                group: group,
                returnMembers: returnMembers,
                newGroupExternalId: newGroupExternalId,
                newGroupManagementType: newGroupManagementType,
                newGroupName: newGroupName
            )
        ).body
    }

    public func createReply(
        groupName: String,
        addCreatorAsOwner: Bool? = nil,
        groupExternalId: String? = nil,
        groupManagementType: Dropbox.TeamCommonGroupManagementTypeRequest? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Reply.CreateHeaders, Dropbox.TeamGroupFullInfo> {
        try await self.contract.team.groups.create(
            DropboxContracts2.Team.Groups.Request.Create(groupName: groupName, addCreatorAsOwner: addCreatorAsOwner, groupExternalId: groupExternalId, groupManagementType: groupManagementType)
        )
    }

    public func deleteReply(
        _ request: Dropbox.TeamGroupSelector
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Reply.DeleteHeaders, Dropbox.AsyncCommonLaunchEmptyResult> {
        try await self.contract.team.groups.delete(request)
    }

    public func getInfoReply(
        _ request: Dropbox.TeamGroupsSelector
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Reply.GetInfoHeaders, [Dropbox.TeamGroupsGetInfoItem]> {
        try await self.contract.team.groups.getInfo(request)
    }

    public func listReply(_ request: Dropbox.TeamGroupsListArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Reply.ListHeaders, Dropbox.TeamGroupsListResult> {
        try await self.contract.team.groups.list(request)
    }

    public func listContinueReply(cursor: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Reply.ListContinueHeaders, Dropbox.TeamGroupsListResult> {
        try await self.contract.team.groups.listContinue(DropboxContracts2.Team.Groups.Request.ListContinue(cursor: cursor))
    }

    public func updateReply(
        group: Dropbox.TeamGroupSelector,
        returnMembers: Bool? = nil,
        newGroupExternalId: String? = nil,
        newGroupManagementType: Dropbox.TeamCommonGroupManagementTypeRequest? = nil,
        newGroupName: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Reply.UpdateHeaders, Dropbox.TeamGroupFullInfo> {
        try await self.contract.team.groups.update(
            DropboxContracts2.Team.Groups.Request.Update(
                group: group,
                returnMembers: returnMembers,
                newGroupExternalId: newGroupExternalId,
                newGroupManagementType: newGroupManagementType,
                newGroupName: newGroupName
            )
        )
    }
}
