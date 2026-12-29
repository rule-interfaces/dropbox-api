import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorCantTransferOwnership: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorCantTransferOwnership.Tag

        public init() {
            self.tag = .cantTransferOwnership
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorCantTransferOwnership.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorCantTransferOwnership.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorCantTransferOwnership {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantTransferOwnership = "cant_transfer_ownership"
    }
}
