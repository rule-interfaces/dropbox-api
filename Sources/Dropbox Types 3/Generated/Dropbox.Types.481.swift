import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFolderOverviewItemUnpinned: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFolderOverviewItemUnpinned.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .folderOverviewItemUnpinned
        }

        private init(tag: Dropbox.TeamLogEventTypeFolderOverviewItemUnpinned.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFolderOverviewItemUnpinned.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFolderOverviewItemUnpinned {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderOverviewItemUnpinned = "folder_overview_item_unpinned"
    }
}
