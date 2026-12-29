import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNamespacesNamespaceTypeAppFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamNamespacesNamespaceTypeAppFolder.Tag

        public init() {
            self.tag = .appFolder
        }

        private init(tag: Dropbox.TeamNamespacesNamespaceTypeAppFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamNamespacesNamespaceTypeAppFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamNamespacesNamespaceTypeAppFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appFolder = "app_folder"
    }
}
