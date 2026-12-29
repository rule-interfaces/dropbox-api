import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberSpaceLimitsAddException: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberSpaceLimitsAddException.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberSpaceLimitsAddException
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberSpaceLimitsAddException.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberSpaceLimitsAddException.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberSpaceLimitsAddException {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsAddException = "member_space_limits_add_exception"
    }
}
