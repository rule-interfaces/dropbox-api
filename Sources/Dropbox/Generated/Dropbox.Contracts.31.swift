public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_5
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team.Groups {
    public struct JobStatus: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team.Groups {
    public var jobStatus: Dropbox.Path.Team.Groups.JobStatus { .init(contract: contract) }
}

extension Dropbox.Path.Team.Groups.JobStatus {
    public func get(asyncJobId: String) async throws(Dropbox.Failure) -> Dropbox.AsyncCommonPollEmptyResult {
        try await self.contract.team.groups.jobStatus.get(DropboxContracts2.Team.Groups.JobStatus.Request.Get(asyncJobId: asyncJobId)).body
    }

    public func getReply(asyncJobId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Groups.JobStatus.Reply.GetHeaders, Dropbox.AsyncCommonPollEmptyResult> {
        try await self.contract.team.groups.jobStatus.get(DropboxContracts2.Team.Groups.JobStatus.Request.Get(asyncJobId: asyncJobId))
    }
}
