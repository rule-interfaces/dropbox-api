import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsApplyNamingConventionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsApplyNamingConventionDetails.Tag

        public init() {
            self.tag = .applyNamingConventionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsApplyNamingConventionDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsApplyNamingConventionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsApplyNamingConventionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyNamingConventionDetails = "apply_naming_convention_details"
    }
}
