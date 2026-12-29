import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLoginMethodGoogleOauth: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLoginMethodGoogleOauth.Tag

        public init() {
            self.tag = .googleOauth
        }

        private init(tag: Dropbox.TeamLogLoginMethodGoogleOauth.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLoginMethodGoogleOauth.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLoginMethodGoogleOauth {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleOauth = "google_oauth"
    }
}
