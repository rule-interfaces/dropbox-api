import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberSpaceLimitsChangeStatus: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeStatus.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberSpaceLimitsChangeStatus
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeStatus.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeStatus.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeStatus {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsChangeStatus = "member_space_limits_change_status"
    }
}
