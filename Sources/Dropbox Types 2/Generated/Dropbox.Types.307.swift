import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamEncryptionKeyDeleteKeyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeleteKeyDetails.Tag

        public init() {
            self.tag = .teamEncryptionKeyDeleteKeyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeleteKeyDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeleteKeyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeleteKeyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyDeleteKeyDetails = "team_encryption_key_delete_key_details"
    }
}
