import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFolderOverviewDescriptionChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFolderOverviewDescriptionChanged.Tag

        public init() {
            self.tag = .folderOverviewDescriptionChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFolderOverviewDescriptionChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFolderOverviewDescriptionChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFolderOverviewDescriptionChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderOverviewDescriptionChanged = "folder_overview_description_changed"
    }
}
