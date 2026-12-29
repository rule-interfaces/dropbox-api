public import Dropbox_Types

extension Dropbox.Path {
    public struct FileProperties: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var fileProperties: Dropbox.Path.FileProperties { .init(contract: contract) }
}
