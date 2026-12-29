public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperListPaperDocsArgs: Hashable, Sendable, JSON.Coded {
        public var filterBy: Dropbox.PaperListPaperDocsFilterBy?
        public var limit: Int32?
        public var sortBy: Dropbox.PaperListPaperDocsSortBy?
        public var sortOrder: Dropbox.PaperListPaperDocsSortOrder?
        public var stopAtDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            filterBy: Dropbox.PaperListPaperDocsFilterBy? = nil,
            limit: Int32? = nil,
            sortBy: Dropbox.PaperListPaperDocsSortBy? = nil,
            sortOrder: Dropbox.PaperListPaperDocsSortOrder? = nil,
            stopAtDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.filterBy = filterBy
            self.limit = limit
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.stopAtDate = stopAtDate
        }
    }
}
