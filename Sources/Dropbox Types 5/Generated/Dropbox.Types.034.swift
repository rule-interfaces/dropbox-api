public import Coder
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNamespacesTeamNamespacesListArg: Hashable, Sendable, JSON.Coded {
        public var limit: UInt32?

        public init(limit: UInt32? = nil) {
            self.limit = limit
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamReportsDateRange: Hashable, Sendable, JSON.Coded {
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.endDate = endDate
            self.startDate = startDate
        }
    }
}
