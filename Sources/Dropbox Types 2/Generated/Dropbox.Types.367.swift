import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPendingSecondaryEmailAddedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPendingSecondaryEmailAddedDetails.Tag
        public var secondaryEmail: String

        public init(secondaryEmail: String) {
            self.secondaryEmail = secondaryEmail
            self.tag = .pendingSecondaryEmailAddedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPendingSecondaryEmailAddedDetails.Tag, secondaryEmail: String) {
            self.tag = tag
            self.secondaryEmail = secondaryEmail
        }
    }
}

extension Dropbox.TeamLogEventDetailsPendingSecondaryEmailAddedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPendingSecondaryEmailAddedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pendingSecondaryEmailAddedDetails = "pending_secondary_email_added_details"
    }
}
