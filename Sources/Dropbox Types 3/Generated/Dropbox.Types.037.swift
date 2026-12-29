import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberSpaceLimitsChangeStatus: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeStatus.Tag

        public init() {
            self.tag = .memberSpaceLimitsChangeStatus
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeStatus.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeStatus.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeStatus {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsChangeStatus = "member_space_limits_change_status"
    }
}
