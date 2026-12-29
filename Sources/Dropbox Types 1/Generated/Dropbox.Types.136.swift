public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCommonTimeRange: Hashable, Sendable, JSON.Coded {
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.endTime = endTime
            self.startTime = startTime
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsGracePeriodOneDay: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FileRequestsGracePeriodOneDay.Tag

        public init() {
            self.tag = .oneDay
        }

        private init(tag: Dropbox.FileRequestsGracePeriodOneDay.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FileRequestsGracePeriodOneDay.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FileRequestsGracePeriodOneDay {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oneDay = "one_day"
    }
}
