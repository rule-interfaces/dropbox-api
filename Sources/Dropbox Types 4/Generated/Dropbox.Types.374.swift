import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLoginMethodMicrosoftOauth: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLoginMethodMicrosoftOauth.Tag

        public init() {
            self.tag = .microsoftOauth
        }

        private init(tag: Dropbox.TeamLogLoginMethodMicrosoftOauth.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLoginMethodMicrosoftOauth.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLoginMethodMicrosoftOauth {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case microsoftOauth = "microsoft_oauth"
    }
}
