public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchV2Result: Hashable, Sendable, JSON.Coded {
        public var hasMore: Bool
        public var matches: [Dropbox.FilesSearchMatchV2]
        public var cursor: String?

        public init(hasMore: Bool, matches: [Dropbox.FilesSearchMatchV2], cursor: String? = nil) {
            self.hasMore = hasMore
            self.matches = matches
            self.cursor = cursor
        }
    }
}
