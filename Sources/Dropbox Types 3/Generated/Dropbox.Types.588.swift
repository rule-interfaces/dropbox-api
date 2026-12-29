import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberSpaceLimitsChangeCapsTypePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeCapsTypePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberSpaceLimitsChangeCapsTypePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeCapsTypePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeCapsTypePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberSpaceLimitsChangeCapsTypePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsChangeCapsTypePolicy = "member_space_limits_change_caps_type_policy"
    }
}
