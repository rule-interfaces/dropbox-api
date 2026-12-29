import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperDesktopPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperDesktopPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogPaperDesktopPolicy
        public var previousValue: Dropbox.TeamLogPaperDesktopPolicy

        public init(newValue: Dropbox.TeamLogPaperDesktopPolicy, previousValue: Dropbox.TeamLogPaperDesktopPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .paperDesktopPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperDesktopPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogPaperDesktopPolicy, previousValue: Dropbox.TeamLogPaperDesktopPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperDesktopPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperDesktopPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDesktopPolicyChangedDetails = "paper_desktop_policy_changed_details"
    }
}
