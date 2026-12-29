import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDeleteErrorPathLookup: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesDeleteErrorPathLookup.Tag
        public var pathLookup: Dropbox.FilesLookupError

        public init(pathLookup: Dropbox.FilesLookupError) {
            self.pathLookup = pathLookup
            self.tag = .pathLookup
        }

        private init(tag: Dropbox.FilesDeleteErrorPathLookup.Tag, pathLookup: Dropbox.FilesLookupError) {
            self.tag = tag
            self.pathLookup = pathLookup
        }
    }
}

extension Dropbox.FilesDeleteErrorPathLookup.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesDeleteErrorPathLookup {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pathLookup = "path_lookup"
    }
}
