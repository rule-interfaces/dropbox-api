import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFolderOverviewItemPinned: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFolderOverviewItemPinned.Tag

        public init() {
            self.tag = .folderOverviewItemPinned
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFolderOverviewItemPinned.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFolderOverviewItemPinned.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFolderOverviewItemPinned {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderOverviewItemPinned = "folder_overview_item_pinned"
    }
}
