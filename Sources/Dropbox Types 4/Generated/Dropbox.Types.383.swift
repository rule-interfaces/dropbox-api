import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSpaceLimitsStatusWithinQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSpaceLimitsStatusWithinQuota.Tag

        public init() {
            self.tag = .withinQuota
        }

        private init(tag: Dropbox.TeamLogSpaceLimitsStatusWithinQuota.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSpaceLimitsStatusWithinQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSpaceLimitsStatusWithinQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case withinQuota = "within_quota"
    }
}
