import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsResellerSupportSessionStartDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsResellerSupportSessionStartDetails.Tag

        public init() {
            self.tag = .resellerSupportSessionStartDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsResellerSupportSessionStartDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsResellerSupportSessionStartDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsResellerSupportSessionStartDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resellerSupportSessionStartDetails = "reseller_support_session_start_details"
    }
}
