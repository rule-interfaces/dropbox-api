import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsResellerSupportSessionEndDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsResellerSupportSessionEndDetails.Tag

        public init() {
            self.tag = .resellerSupportSessionEndDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsResellerSupportSessionEndDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsResellerSupportSessionEndDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsResellerSupportSessionEndDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resellerSupportSessionEndDetails = "reseller_support_session_end_details"
    }
}
