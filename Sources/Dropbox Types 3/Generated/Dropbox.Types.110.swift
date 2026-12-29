import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectTrustedCollaboratorsListCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListCreated.Tag

        public init() {
            self.tag = .protectTrustedCollaboratorsListCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListCreated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectTrustedCollaboratorsListCreated = "protect_trusted_collaborators_list_created"
    }
}
