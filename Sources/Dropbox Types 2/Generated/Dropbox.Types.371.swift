import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperContentAddToFolderDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperContentAddToFolderDetails.Tag
        public var eventUuid: String
        public var parentAssetIndex: UInt64
        public var targetAssetIndex: UInt64

        public init(eventUuid: String, parentAssetIndex: UInt64, targetAssetIndex: UInt64) {
            self.eventUuid = eventUuid
            self.parentAssetIndex = parentAssetIndex
            self.targetAssetIndex = targetAssetIndex
            self.tag = .paperContentAddToFolderDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperContentAddToFolderDetails.Tag, eventUuid: String, parentAssetIndex: UInt64, targetAssetIndex: UInt64) {
            self.tag = tag
            self.eventUuid = eventUuid
            self.parentAssetIndex = parentAssetIndex
            self.targetAssetIndex = targetAssetIndex
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperContentAddToFolderDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperContentAddToFolderDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentAddToFolderDetails = "paper_content_add_to_folder_details"
    }
}
