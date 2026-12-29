public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_5
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team.Groups {
    public struct Members: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team.Groups {
    public var members: Dropbox.Path.Team.Groups.Members { .init(contract: contract) }
}

extension Dropbox.Path.Team.Groups.Members {
    public func add(group: Dropbox.TeamGroupSelector, members: [Dropbox.TeamMemberAccess], returnMembers: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.TeamGroupMembersChangeResult {
        try await self.contract.team.groups.members.add(DropboxContracts2.Team.Groups.Members.Request.Add(group: group, members: members, returnMembers: returnMembers)).body
    }

    public func list(group: Dropbox.TeamGroupSelector, limit: UInt32? = nil) async throws(Dropbox.Failure) -> Dropbox.TeamGroupsMembersListResult {
        try await self.contract.team.groups.members.list(DropboxContracts2.Team.Groups.Members.Request.List(group: group, limit: limit)).body
    }

    public func listContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.TeamGroupsMembersListResult {
        try await self.contract.team.groups.members.listContinue(DropboxContracts2.Team.Groups.Members.Request.ListContinue(cursor: cursor)).body
    }

    public func remove(group: Dropbox.TeamGroupSelector, users: [Dropbox.TeamUserSelectorArg], returnMembers: Bool? = nil) async throws(Dropbox.Failure) -> Dropbox.TeamGroupMembersChangeResult {
        try await self.contract.team.groups.members.remove(DropboxContracts2.Team.Groups.Members.Request.Remove(group: group, users: users, returnMembers: returnMembers)).body
    }

    public func setAccessType(
        group: Dropbox.TeamGroupSelector,
        user: Dropbox.TeamUserSelectorArg,
        accessType: Dropbox.TeamGroupAccessType,
        returnMembers: Bool? = nil
    ) async throws(Dropbox.Failure) -> [Dropbox.TeamGroupsGetInfoItem] {
        try await self.contract.team.groups.members.setAccessType(
            DropboxContracts2.Team.Groups.Members.Request.SetAccessType(group: group, user: user, accessType: accessType, returnMembers: returnMembers)
        ).body
    }

    public func addReply(
        group: Dropbox.TeamGroupSelector,
        members: [Dropbox.TeamMemberAccess],
        returnMembers: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Members.Reply.AddHeaders, Dropbox.TeamGroupMembersChangeResult> {
        try await self.contract.team.groups.members.add(DropboxContracts2.Team.Groups.Members.Request.Add(group: group, members: members, returnMembers: returnMembers))
    }

    public func listReply(
        group: Dropbox.TeamGroupSelector,
        limit: UInt32? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Members.Reply.ListHeaders, Dropbox.TeamGroupsMembersListResult> {
        try await self.contract.team.groups.members.list(DropboxContracts2.Team.Groups.Members.Request.List(group: group, limit: limit))
    }

    public func listContinueReply(
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Members.Reply.ListContinueHeaders, Dropbox.TeamGroupsMembersListResult> {
        try await self.contract.team.groups.members.listContinue(DropboxContracts2.Team.Groups.Members.Request.ListContinue(cursor: cursor))
    }

    public func removeReply(
        group: Dropbox.TeamGroupSelector,
        users: [Dropbox.TeamUserSelectorArg],
        returnMembers: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Members.Reply.RemoveHeaders, Dropbox.TeamGroupMembersChangeResult> {
        try await self.contract.team.groups.members.remove(DropboxContracts2.Team.Groups.Members.Request.Remove(group: group, users: users, returnMembers: returnMembers))
    }

    public func setAccessTypeReply(
        group: Dropbox.TeamGroupSelector,
        user: Dropbox.TeamUserSelectorArg,
        accessType: Dropbox.TeamGroupAccessType,
        returnMembers: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.Members.Reply.SetAccessTypeHeaders, [Dropbox.TeamGroupsGetInfoItem]> {
        try await self.contract.team.groups.members.setAccessType(
            DropboxContracts2.Team.Groups.Members.Request.SetAccessType(group: group, user: user, accessType: accessType, returnMembers: returnMembers)
        )
    }
}
