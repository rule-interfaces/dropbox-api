public import Dropbox_Contracts_3
public import Dropbox_Types
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Users {
    public struct Features: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Users {
    public var features: Dropbox.Path.Users.Features { .init(contract: contract) }
}

extension Dropbox.Path.Users.Features {
    public func getValues(features: [Dropbox.UsersUserFeature]) async throws(Dropbox.Failure) -> Dropbox.UsersUserFeaturesGetValuesBatchResult {
        try await self.contract.users.features.getValues(DropboxContracts3.Users.Features.Request.GetValues(features: features)).body
    }

    public func getValuesReply(
        features: [Dropbox.UsersUserFeature]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.Users.Features.Reply.GetValuesHeaders, Dropbox.UsersUserFeaturesGetValuesBatchResult> {
        try await self.contract.users.features.getValues(DropboxContracts3.Users.Features.Request.GetValues(features: features))
    }
}
