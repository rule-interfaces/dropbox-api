public import Dropbox_Types

extension Dropbox.Path {
    public struct Paper: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var paper: Dropbox.Path.Paper { .init(contract: contract) }
}
