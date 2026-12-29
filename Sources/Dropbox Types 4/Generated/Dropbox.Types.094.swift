import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectTrustedCollaboratorsListDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListDeleted.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectTrustedCollaboratorsListDeleted
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListDeleted.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectTrustedCollaboratorsListDeleted = "protect_trusted_collaborators_list_deleted"
    }
}
