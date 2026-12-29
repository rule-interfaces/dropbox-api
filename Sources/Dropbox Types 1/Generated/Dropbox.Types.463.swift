import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorContainsSharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorContainsSharedFolder.Tag

        public init() {
            self.tag = .containsSharedFolder
        }

        private init(tag: Dropbox.SharingSharePathErrorContainsSharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorContainsSharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorContainsSharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containsSharedFolder = "contains_shared_folder"
    }
}
