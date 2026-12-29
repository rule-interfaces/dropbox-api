import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamDeleteSecondaryEmailResultCannotRemovePrimary: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamDeleteSecondaryEmailResultCannotRemovePrimary.Tag
        public var cannotRemovePrimary: String?

        public init(cannotRemovePrimary: String? = nil) {
            self.cannotRemovePrimary = cannotRemovePrimary
            self.tag = .cannotRemovePrimary
        }

        private init(tag: Dropbox.TeamDeleteSecondaryEmailResultCannotRemovePrimary.Tag, cannotRemovePrimary: String?) {
            self.tag = tag
            self.cannotRemovePrimary = cannotRemovePrimary
        }
    }
}

extension Dropbox.TeamDeleteSecondaryEmailResultCannotRemovePrimary.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamDeleteSecondaryEmailResultCannotRemovePrimary {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cannotRemovePrimary = "cannot_remove_primary"
    }
}
