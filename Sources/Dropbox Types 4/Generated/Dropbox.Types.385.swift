import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSecondaryMailsPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSecondaryMailsPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogSecondaryMailsPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSecondaryMailsPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSecondaryMailsPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
