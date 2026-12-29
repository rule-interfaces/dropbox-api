public import Dropbox_Types

extension Dropbox {
    public struct Path: Sendable {
        package let contract: DropboxContracts.API

        public init(_ api: DropboxContracts.API) { contract = api }
    }
}
