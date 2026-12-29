public import Dropbox_Contracts_3
public import Dropbox_Types
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path {
    public struct TeamLog: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var teamLog: Dropbox.Path.TeamLog { .init(contract: contract) }
}

extension Dropbox.Path.TeamLog {
    public func getEvents(_ request: Dropbox.TeamLogGetTeamEventsArg) async throws(Dropbox.Failure) -> Dropbox.TeamLogGetTeamEventsResult { try await self.contract.teamLog.getEvents(request).body }

    public func getEventsContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.TeamLogGetTeamEventsResult {
        try await self.contract.teamLog.getEventsContinue(DropboxContracts3.TeamLog.Request.GetEventsContinue(cursor: cursor)).body
    }

    public func getEventsReply(
        _ request: Dropbox.TeamLogGetTeamEventsArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.TeamLog.Reply.GetEventsHeaders, Dropbox.TeamLogGetTeamEventsResult> {
        try await self.contract.teamLog.getEvents(request)
    }

    public func getEventsContinueReply(
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.TeamLog.Reply.GetEventsContinueHeaders, Dropbox.TeamLogGetTeamEventsResult> {
        try await self.contract.teamLog.getEventsContinue(DropboxContracts3.TeamLog.Request.GetEventsContinue(cursor: cursor))
    }
}
