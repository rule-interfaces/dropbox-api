public import Dropbox_Types

extension Dropbox.Path.Team {
    public struct Properties: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var properties: Dropbox.Path.Team.Properties { .init(contract: contract) }
}
