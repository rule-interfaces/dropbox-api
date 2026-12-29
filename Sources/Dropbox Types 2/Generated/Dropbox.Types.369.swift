import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSecondaryEmailVerifiedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSecondaryEmailVerifiedDetails.Tag
        public var secondaryEmail: String

        public init(secondaryEmail: String) {
            self.secondaryEmail = secondaryEmail
            self.tag = .secondaryEmailVerifiedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSecondaryEmailVerifiedDetails.Tag, secondaryEmail: String) {
            self.tag = tag
            self.secondaryEmail = secondaryEmail
        }
    }
}

extension Dropbox.TeamLogEventDetailsSecondaryEmailVerifiedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSecondaryEmailVerifiedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secondaryEmailVerifiedDetails = "secondary_email_verified_details"
    }
}
