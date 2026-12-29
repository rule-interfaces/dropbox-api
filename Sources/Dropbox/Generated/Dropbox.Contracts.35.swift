public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team {
    public struct MemberSpaceLimits: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var memberSpaceLimits: Dropbox.Path.Team.MemberSpaceLimits { .init(contract: contract) }
}

extension Dropbox.Path.Team.MemberSpaceLimits {
    public func getCustomQuota(users: [Dropbox.TeamUserSelectorArg]) async throws(Dropbox.Failure) -> [Dropbox.TeamCustomQuotaResult] {
        try await self.contract.team.memberSpaceLimits.getCustomQuota(DropboxContracts2.Team.MemberSpaceLimits.Request.GetCustomQuota(users: users)).body
    }

    public func removeCustomQuota(users: [Dropbox.TeamUserSelectorArg]) async throws(Dropbox.Failure) -> [Dropbox.TeamRemoveCustomQuotaResult] {
        try await self.contract.team.memberSpaceLimits.removeCustomQuota(DropboxContracts2.Team.MemberSpaceLimits.Request.RemoveCustomQuota(users: users)).body
    }

    public func setCustomQuota(usersAndQuotas: [Dropbox.TeamUserCustomQuotaArg]) async throws(Dropbox.Failure) -> [Dropbox.TeamCustomQuotaResult] {
        try await self.contract.team.memberSpaceLimits.setCustomQuota(DropboxContracts2.Team.MemberSpaceLimits.Request.SetCustomQuota(usersAndQuotas: usersAndQuotas)).body
    }

    public func getCustomQuotaReply(
        users: [Dropbox.TeamUserSelectorArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.Reply.GetCustomQuotaHeaders, [Dropbox.TeamCustomQuotaResult]> {
        try await self.contract.team.memberSpaceLimits.getCustomQuota(DropboxContracts2.Team.MemberSpaceLimits.Request.GetCustomQuota(users: users))
    }

    public func removeCustomQuotaReply(
        users: [Dropbox.TeamUserSelectorArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.Reply.RemoveCustomQuotaHeaders, [Dropbox.TeamRemoveCustomQuotaResult]> {
        try await self.contract.team.memberSpaceLimits.removeCustomQuota(DropboxContracts2.Team.MemberSpaceLimits.Request.RemoveCustomQuota(users: users))
    }

    public func setCustomQuotaReply(
        usersAndQuotas: [Dropbox.TeamUserCustomQuotaArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.MemberSpaceLimits.Reply.SetCustomQuotaHeaders, [Dropbox.TeamCustomQuotaResult]> {
        try await self.contract.team.memberSpaceLimits.setCustomQuota(DropboxContracts2.Team.MemberSpaceLimits.Request.SetCustomQuota(usersAndQuotas: usersAndQuotas))
    }
}
