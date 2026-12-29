import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperContentRemoveFromFolderDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperContentRemoveFromFolderDetails.Tag
        public var eventUuid: String
        public var parentAssetIndex: UInt64?
        public var targetAssetIndex: UInt64?

        public init(eventUuid: String, parentAssetIndex: UInt64? = nil, targetAssetIndex: UInt64? = nil) {
            self.eventUuid = eventUuid
            self.parentAssetIndex = parentAssetIndex
            self.targetAssetIndex = targetAssetIndex
            self.tag = .paperContentRemoveFromFolderDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperContentRemoveFromFolderDetails.Tag, eventUuid: String, parentAssetIndex: UInt64?, targetAssetIndex: UInt64?) {
            self.tag = tag
            self.eventUuid = eventUuid
            self.parentAssetIndex = parentAssetIndex
            self.targetAssetIndex = targetAssetIndex
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperContentRemoveFromFolderDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperContentRemoveFromFolderDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentRemoveFromFolderDetails = "paper_content_remove_from_folder_details"
    }
}
