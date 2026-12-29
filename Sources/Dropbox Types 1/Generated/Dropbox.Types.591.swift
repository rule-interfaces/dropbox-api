import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorCantTransferOwnership: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorCantTransferOwnership.Tag

        public init() {
            self.tag = .cantTransferOwnership
        }

        private init(tag: Dropbox.FilesRelocationErrorCantTransferOwnership.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationErrorCantTransferOwnership.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorCantTransferOwnership {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantTransferOwnership = "cant_transfer_ownership"
    }
}
