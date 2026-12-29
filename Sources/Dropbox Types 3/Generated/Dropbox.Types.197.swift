import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedFolderTransferOwnership: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedFolderTransferOwnership.Tag

        public init() {
            self.tag = .sharedFolderTransferOwnership
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedFolderTransferOwnership.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedFolderTransferOwnership.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedFolderTransferOwnership {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderTransferOwnership = "shared_folder_transfer_ownership"
    }
}
