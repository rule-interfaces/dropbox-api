import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFlexibleFileNamesPolicyRequired: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFlexibleFileNamesPolicyRequired.Tag

        public init() {
            self.tag = .required
        }

        private init(tag: Dropbox.TeamLogFlexibleFileNamesPolicyRequired.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFlexibleFileNamesPolicyRequired.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFlexibleFileNamesPolicyRequired {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case required
    }
}
