public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team.MemberSpaceLimits {
    public struct ExcludedUsers: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team.MemberSpaceLimits {
    public var excludedUsers: Dropbox.Path.Team.MemberSpaceLimits.ExcludedUsers { .init(contract: contract) }
}

extension Dropbox.Path.Team.MemberSpaceLimits.ExcludedUsers {
    public func add(_ request: Dropbox.TeamExcludedUsersUpdateArg) async throws(Dropbox.Failure) -> Dropbox.TeamExcludedUsersUpdateResult {
        try await self.contract.team.memberSpaceLimits.excludedUsers.add(request).body
    }

    public func list(_ request: Dropbox.TeamExcludedUsersListArg) async throws(Dropbox.Failure) -> Dropbox.TeamExcludedUsersListResult {
        try await self.contract.team.memberSpaceLimits.excludedUsers.list(request).body
    }

    public func listContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.TeamExcludedUsersListResult {
        try await self.contract.team.memberSpaceLimits.excludedUsers.listContinue(DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Request.ListContinue(cursor: cursor)).body
    }

    public func remove(_ request: Dropbox.TeamExcludedUsersUpdateArg) async throws(Dropbox.Failure) -> Dropbox.TeamExcludedUsersUpdateResult {
        try await self.contract.team.memberSpaceLimits.excludedUsers.remove(request).body
    }

    public func addReply(
        _ request: Dropbox.TeamExcludedUsersUpdateArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.AddHeaders, Dropbox.TeamExcludedUsersUpdateResult> {
        try await self.contract.team.memberSpaceLimits.excludedUsers.add(request)
    }

    public func listReply(
        _ request: Dropbox.TeamExcludedUsersListArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.ListHeaders, Dropbox.TeamExcludedUsersListResult> {
        try await self.contract.team.memberSpaceLimits.excludedUsers.list(request)
    }

    public func listContinueReply(
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.ListContinueHeaders, Dropbox.TeamExcludedUsersListResult> {
        try await self.contract.team.memberSpaceLimits.excludedUsers.listContinue(DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Request.ListContinue(cursor: cursor))
    }

    public func removeReply(
        _ request: Dropbox.TeamExcludedUsersUpdateArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.ExcludedUsers.Reply.RemoveHeaders, Dropbox.TeamExcludedUsersUpdateResult> {
        try await self.contract.team.memberSpaceLimits.excludedUsers.remove(request)
    }
}
