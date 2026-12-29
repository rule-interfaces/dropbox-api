import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectTrustedCollaboratorsListCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListCreated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectTrustedCollaboratorsListCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListCreated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectTrustedCollaboratorsListCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectTrustedCollaboratorsListCreated = "protect_trusted_collaborators_list_created"
    }
}
