import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectTrustedCollaboratorsListDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListDeleted.Tag

        public init() {
            self.tag = .protectTrustedCollaboratorsListDeleted
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListDeleted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectTrustedCollaboratorsListDeleted = "protect_trusted_collaborators_list_deleted"
    }
}
