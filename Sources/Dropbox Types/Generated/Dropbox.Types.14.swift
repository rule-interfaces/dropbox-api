public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchResult: Hashable, Sendable, JSON.Coded {
        public var matches: [Dropbox.FilesSearchMatch]
        public var more: Bool
        public var start: UInt64

        public init(matches: [Dropbox.FilesSearchMatch], more: Bool, start: UInt64) {
            self.matches = matches
            self.more = more
            self.start = start
        }
    }
}
