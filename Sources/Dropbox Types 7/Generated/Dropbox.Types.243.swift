import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDropboxPasswordsPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDropboxPasswordsPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogDropboxPasswordsPolicy
        public var previousValue: Dropbox.TeamLogDropboxPasswordsPolicy

        public init(newValue: Dropbox.TeamLogDropboxPasswordsPolicy, previousValue: Dropbox.TeamLogDropboxPasswordsPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .dropboxPasswordsPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDropboxPasswordsPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogDropboxPasswordsPolicy, previousValue: Dropbox.TeamLogDropboxPasswordsPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsDropboxPasswordsPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDropboxPasswordsPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dropboxPasswordsPolicyChangedDetails = "dropbox_passwords_policy_changed_details"
    }
}
