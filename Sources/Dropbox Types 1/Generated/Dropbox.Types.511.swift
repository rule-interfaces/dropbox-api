public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDeviceSessionLogInfoOther: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public var tag: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ipAddress: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(tag: String, created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ipAddress: String? = nil, updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.tag = tag
            self.created = created
            self.ipAddress = ipAddress
            self.updated = updated
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDeviceTypeDesktop: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDeviceTypeDesktop.Tag

        public init() {
            self.tag = .desktop
        }

        private init(tag: Dropbox.TeamLogDeviceTypeDesktop.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDeviceTypeDesktop.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDeviceTypeDesktop {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case desktop
    }
}
