import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLockFileErrorPathLookup: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLockFileErrorPathLookup.Tag
        public var pathLookup: Dropbox.FilesLookupError

        public init(pathLookup: Dropbox.FilesLookupError) {
            self.pathLookup = pathLookup
            self.tag = .pathLookup
        }

        private init(tag: Dropbox.FilesLockFileErrorPathLookup.Tag, pathLookup: Dropbox.FilesLookupError) {
            self.tag = tag
            self.pathLookup = pathLookup
        }
    }
}

extension Dropbox.FilesLockFileErrorPathLookup.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLockFileErrorPathLookup {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pathLookup = "path_lookup"
    }
}
