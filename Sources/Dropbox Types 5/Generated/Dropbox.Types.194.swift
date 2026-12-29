import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddV2ResultPersistentIdDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddV2ResultPersistentIdDisabled.Tag
        public var persistentIdDisabled: String?

        public init(persistentIdDisabled: String? = nil) {
            self.persistentIdDisabled = persistentIdDisabled
            self.tag = .persistentIdDisabled
        }

        private init(tag: Dropbox.TeamMemberAddV2ResultPersistentIdDisabled.Tag, persistentIdDisabled: String?) {
            self.tag = tag
            self.persistentIdDisabled = persistentIdDisabled
        }
    }
}

extension Dropbox.TeamMemberAddV2ResultPersistentIdDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddV2ResultPersistentIdDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case persistentIdDisabled = "persistent_id_disabled"
    }
}
