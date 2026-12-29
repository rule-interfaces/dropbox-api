import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDirectoryRestrictionsAddMembersDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDirectoryRestrictionsAddMembersDetails.Tag

        public init() {
            self.tag = .directoryRestrictionsAddMembersDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDirectoryRestrictionsAddMembersDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDirectoryRestrictionsAddMembersDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDirectoryRestrictionsAddMembersDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryRestrictionsAddMembersDetails = "directory_restrictions_add_members_details"
    }
}
