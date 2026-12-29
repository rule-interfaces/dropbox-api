public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_5
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team {
    public struct Features: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var features: Dropbox.Path.Team.Features { .init(contract: contract) }
}

extension Dropbox.Path.Team.Features {
    public func getValues(features: [Dropbox.TeamFeature]) async throws(Dropbox.Failure) -> Dropbox.TeamFeaturesGetValuesBatchResult {
        try await self.contract.team.features.getValues(DropboxContracts2.Team.Features.Request.GetValues(features: features)).body
    }

    public func getValuesReply(
        features: [Dropbox.TeamFeature]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Features.Reply.GetValuesHeaders, Dropbox.TeamFeaturesGetValuesBatchResult> {
        try await self.contract.team.features.getValues(DropboxContracts2.Team.Features.Request.GetValues(features: features))
    }
}
