import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedFolderNestDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedFolderNestDetails.Tag
        public var newNsPath: String?
        public var newParentNsId: String?
        public var previousNsPath: String?
        public var previousParentNsId: String?

        public init(newNsPath: String? = nil, newParentNsId: String? = nil, previousNsPath: String? = nil, previousParentNsId: String? = nil) {
            self.newNsPath = newNsPath
            self.newParentNsId = newParentNsId
            self.previousNsPath = previousNsPath
            self.previousParentNsId = previousParentNsId
            self.tag = .sharedFolderNestDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedFolderNestDetails.Tag, newNsPath: String?, newParentNsId: String?, previousNsPath: String?, previousParentNsId: String?) {
            self.tag = tag
            self.newNsPath = newNsPath
            self.newParentNsId = newParentNsId
            self.previousNsPath = previousNsPath
            self.previousParentNsId = previousParentNsId
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedFolderNestDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedFolderNestDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderNestDetails = "shared_folder_nest_details"
    }
}
