import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorFromLookup: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorFromLookup.Tag
        public var fromLookup: Dropbox.FilesLookupError

        public init(fromLookup: Dropbox.FilesLookupError) {
            self.fromLookup = fromLookup
            self.tag = .fromLookup
        }

        private init(tag: Dropbox.FilesRelocationErrorFromLookup.Tag, fromLookup: Dropbox.FilesLookupError) {
            self.tag = tag
            self.fromLookup = fromLookup
        }
    }
}

extension Dropbox.FilesRelocationErrorFromLookup.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorFromLookup {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fromLookup = "from_lookup"
    }
}
