public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperListPaperDocsResponse: Hashable, Sendable, JSON.Coded {
        public var cursor: Dropbox.PaperCursor
        public var docIds: [String]
        public var hasMore: Bool

        public init(cursor: Dropbox.PaperCursor, docIds: [String], hasMore: Bool) {
            self.cursor = cursor
            self.docIds = docIds
            self.hasMore = hasMore
        }
    }
}
