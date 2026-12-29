import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNamespacesNamespaceTypeSharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamNamespacesNamespaceTypeSharedFolder.Tag

        public init() {
            self.tag = .sharedFolder
        }

        private init(tag: Dropbox.TeamNamespacesNamespaceTypeSharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamNamespacesNamespaceTypeSharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamNamespacesNamespaceTypeSharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolder = "shared_folder"
    }
}
