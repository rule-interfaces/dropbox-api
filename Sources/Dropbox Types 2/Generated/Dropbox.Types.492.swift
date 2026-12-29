import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedFolderTransferOwnershipDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedFolderTransferOwnershipDetails.Tag
        public var newOwnerEmail: String
        public var previousOwnerEmail: String?

        public init(newOwnerEmail: String, previousOwnerEmail: String? = nil) {
            self.newOwnerEmail = newOwnerEmail
            self.previousOwnerEmail = previousOwnerEmail
            self.tag = .sharedFolderTransferOwnershipDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedFolderTransferOwnershipDetails.Tag, newOwnerEmail: String, previousOwnerEmail: String?) {
            self.tag = tag
            self.newOwnerEmail = newOwnerEmail
            self.previousOwnerEmail = previousOwnerEmail
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedFolderTransferOwnershipDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedFolderTransferOwnershipDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderTransferOwnershipDetails = "shared_folder_transfer_ownership_details"
    }
}
