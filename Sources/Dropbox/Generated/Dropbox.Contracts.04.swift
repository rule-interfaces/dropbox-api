public import Dropbox_Types

extension Dropbox.Path {
    public struct Auth: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var auth: Dropbox.Path.Auth { .init(contract: contract) }
}
