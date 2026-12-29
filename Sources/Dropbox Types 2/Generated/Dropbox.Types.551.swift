import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberSpaceLimitsRemoveExceptionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveExceptionDetails.Tag

        public init() {
            self.tag = .memberSpaceLimitsRemoveExceptionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveExceptionDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveExceptionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveExceptionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsRemoveExceptionDetails = "member_space_limits_remove_exception_details"
    }
}
