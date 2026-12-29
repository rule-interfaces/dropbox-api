import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFolderOverviewItemPinned: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFolderOverviewItemPinned.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .folderOverviewItemPinned
        }

        private init(tag: Dropbox.TeamLogEventTypeFolderOverviewItemPinned.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFolderOverviewItemPinned.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFolderOverviewItemPinned {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderOverviewItemPinned = "folder_overview_item_pinned"
    }
}
