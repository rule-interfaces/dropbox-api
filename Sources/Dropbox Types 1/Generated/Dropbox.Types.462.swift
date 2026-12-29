import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorInsideSharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorInsideSharedFolder.Tag

        public init() {
            self.tag = .insideSharedFolder
        }

        private init(tag: Dropbox.SharingSharePathErrorInsideSharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorInsideSharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorInsideSharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case insideSharedFolder = "inside_shared_folder"
    }
}
