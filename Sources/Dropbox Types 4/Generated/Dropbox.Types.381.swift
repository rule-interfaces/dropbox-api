import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberStatusSuspended: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberStatusSuspended.Tag

        public init() {
            self.tag = .suspended
        }

        private init(tag: Dropbox.TeamLogMemberStatusSuspended.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberStatusSuspended.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberStatusSuspended {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case suspended
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSpaceLimitsStatusNearQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSpaceLimitsStatusNearQuota.Tag

        public init() {
            self.tag = .nearQuota
        }

        private init(tag: Dropbox.TeamLogSpaceLimitsStatusNearQuota.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSpaceLimitsStatusNearQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSpaceLimitsStatusNearQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nearQuota = "near_quota"
    }
}
