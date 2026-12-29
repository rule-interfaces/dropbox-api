import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedFolderCreateDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedFolderCreateDetails.Tag
        public var targetNsId: String?

        public init(targetNsId: String? = nil) {
            self.targetNsId = targetNsId
            self.tag = .sharedFolderCreateDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedFolderCreateDetails.Tag, targetNsId: String?) {
            self.tag = tag
            self.targetNsId = targetNsId
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedFolderCreateDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedFolderCreateDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderCreateDetails = "shared_folder_create_details"
    }
}
