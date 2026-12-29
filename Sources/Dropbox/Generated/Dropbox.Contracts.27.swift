public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path {
    public struct Team: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var team: Dropbox.Path.Team { .init(contract: contract) }
}

extension Dropbox.Path.Team {
    public func getInfo() async throws(Dropbox.Failure) -> Dropbox.TeamTeamGetInfoResult { try await self.contract.team.getInfo().body }

    public func getInfoReply() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Reply.GetInfoHeaders, Dropbox.TeamTeamGetInfoResult> {
        try await self.contract.team.getInfo()
    }
}
