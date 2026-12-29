import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorContainsAppFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorContainsAppFolder.Tag

        public init() {
            self.tag = .containsAppFolder
        }

        private init(tag: Dropbox.SharingSharePathErrorContainsAppFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorContainsAppFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorContainsAppFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containsAppFolder = "contains_app_folder"
    }
}
