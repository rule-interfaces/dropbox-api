import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedFolderTransferOwnership: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedFolderTransferOwnership.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedFolderTransferOwnership
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedFolderTransferOwnership.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedFolderTransferOwnership.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedFolderTransferOwnership {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderTransferOwnership = "shared_folder_transfer_ownership"
    }
}
