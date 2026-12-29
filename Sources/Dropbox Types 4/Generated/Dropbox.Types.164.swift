import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedFolderTransferMembership: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedFolderTransferMembership.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedFolderTransferMembership
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedFolderTransferMembership.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedFolderTransferMembership.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedFolderTransferMembership {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderTransferMembership = "shared_folder_transfer_membership"
    }
}
