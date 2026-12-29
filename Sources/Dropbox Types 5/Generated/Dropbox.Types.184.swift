import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddResultPersistentIdDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddResultPersistentIdDisabled.Tag
        public var persistentIdDisabled: String?

        public init(persistentIdDisabled: String? = nil) {
            self.persistentIdDisabled = persistentIdDisabled
            self.tag = .persistentIdDisabled
        }

        private init(tag: Dropbox.TeamMemberAddResultPersistentIdDisabled.Tag, persistentIdDisabled: String?) {
            self.tag = tag
            self.persistentIdDisabled = persistentIdDisabled
        }
    }
}

extension Dropbox.TeamMemberAddResultPersistentIdDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddResultPersistentIdDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case persistentIdDisabled = "persistent_id_disabled"
    }
}
