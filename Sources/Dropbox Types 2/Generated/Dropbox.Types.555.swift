import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamSharingWhitelistSubjectsChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamSharingWhitelistSubjectsChangedDetails.Tag
        public var addedWhitelistSubjects: [String]
        public var removedWhitelistSubjects: [String]

        public init(addedWhitelistSubjects: [String], removedWhitelistSubjects: [String]) {
            self.addedWhitelistSubjects = addedWhitelistSubjects
            self.removedWhitelistSubjects = removedWhitelistSubjects
            self.tag = .teamSharingWhitelistSubjectsChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamSharingWhitelistSubjectsChangedDetails.Tag, addedWhitelistSubjects: [String], removedWhitelistSubjects: [String]) {
            self.tag = tag
            self.addedWhitelistSubjects = addedWhitelistSubjects
            self.removedWhitelistSubjects = removedWhitelistSubjects
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamSharingWhitelistSubjectsChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamSharingWhitelistSubjectsChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSharingWhitelistSubjectsChangedDetails = "team_sharing_whitelist_subjects_changed_details"
    }
}
