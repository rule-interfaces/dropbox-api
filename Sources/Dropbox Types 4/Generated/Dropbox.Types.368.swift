import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLoginMethodKakaoOauth: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLoginMethodKakaoOauth.Tag

        public init() {
            self.tag = .kakaoOauth
        }

        private init(tag: Dropbox.TeamLogLoginMethodKakaoOauth.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLoginMethodKakaoOauth.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLoginMethodKakaoOauth {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kakaoOauth = "kakao_oauth"
    }
}
