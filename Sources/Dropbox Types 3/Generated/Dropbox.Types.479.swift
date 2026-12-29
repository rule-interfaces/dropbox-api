import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFolderOverviewDescriptionChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFolderOverviewDescriptionChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .folderOverviewDescriptionChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeFolderOverviewDescriptionChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFolderOverviewDescriptionChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFolderOverviewDescriptionChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderOverviewDescriptionChanged = "folder_overview_description_changed"
    }
}
