import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFolderOverviewItemUnpinned: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFolderOverviewItemUnpinned.Tag

        public init() {
            self.tag = .folderOverviewItemUnpinned
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFolderOverviewItemUnpinned.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFolderOverviewItemUnpinned.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFolderOverviewItemUnpinned {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderOverviewItemUnpinned = "folder_overview_item_unpinned"
    }
}
