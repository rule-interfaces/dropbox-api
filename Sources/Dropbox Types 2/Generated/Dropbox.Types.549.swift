import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberSpaceLimitsAddExceptionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddExceptionDetails.Tag

        public init() {
            self.tag = .memberSpaceLimitsAddExceptionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddExceptionDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddExceptionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddExceptionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsAddExceptionDetails = "member_space_limits_add_exception_details"
    }
}
