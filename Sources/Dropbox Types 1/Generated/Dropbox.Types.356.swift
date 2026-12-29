import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDirectoryRestrictionsRemoveMembersDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDirectoryRestrictionsRemoveMembersDetails.Tag

        public init() {
            self.tag = .directoryRestrictionsRemoveMembersDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDirectoryRestrictionsRemoveMembersDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDirectoryRestrictionsRemoveMembersDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDirectoryRestrictionsRemoveMembersDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryRestrictionsRemoveMembersDetails = "directory_restrictions_remove_members_details"
    }
}
