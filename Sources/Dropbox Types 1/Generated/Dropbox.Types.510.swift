import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDispositionActionTypeAutomaticPermanentlyDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDispositionActionTypeAutomaticPermanentlyDelete.Tag

        public init() {
            self.tag = .automaticPermanentlyDelete
        }

        private init(tag: Dropbox.TeamLogDispositionActionTypeAutomaticPermanentlyDelete.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDispositionActionTypeAutomaticPermanentlyDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDispositionActionTypeAutomaticPermanentlyDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automaticPermanentlyDelete = "automatic_permanently_delete"
    }
}
