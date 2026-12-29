import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDispositionActionTypeAutomaticDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDispositionActionTypeAutomaticDelete.Tag

        public init() {
            self.tag = .automaticDelete
        }

        private init(tag: Dropbox.TeamLogDispositionActionTypeAutomaticDelete.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDispositionActionTypeAutomaticDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDispositionActionTypeAutomaticDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automaticDelete = "automatic_delete"
    }
}
