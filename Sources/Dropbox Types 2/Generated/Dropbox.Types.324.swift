import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFolderOverviewItemUnpinnedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFolderOverviewItemUnpinnedDetails.Tag
        public var folderOverviewLocationAsset: UInt64
        public var pinnedItemsAssetIndices: [UInt64]

        public init(folderOverviewLocationAsset: UInt64, pinnedItemsAssetIndices: [UInt64]) {
            self.folderOverviewLocationAsset = folderOverviewLocationAsset
            self.pinnedItemsAssetIndices = pinnedItemsAssetIndices
            self.tag = .folderOverviewItemUnpinnedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFolderOverviewItemUnpinnedDetails.Tag, folderOverviewLocationAsset: UInt64, pinnedItemsAssetIndices: [UInt64]) {
            self.tag = tag
            self.folderOverviewLocationAsset = folderOverviewLocationAsset
            self.pinnedItemsAssetIndices = pinnedItemsAssetIndices
        }
    }
}

extension Dropbox.TeamLogEventDetailsFolderOverviewItemUnpinnedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFolderOverviewItemUnpinnedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderOverviewItemUnpinnedDetails = "folder_overview_item_unpinned_details"
    }
}
