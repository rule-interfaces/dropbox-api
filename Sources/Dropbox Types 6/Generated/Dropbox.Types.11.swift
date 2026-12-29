public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogLoginMethod: Hashable, Sendable, JSON.Coded {
        indirect case appleOauth(Dropbox.TeamLogLoginMethodAppleOauth)
        indirect case firstPartyTokenExchange(Dropbox.TeamLogLoginMethodFirstPartyTokenExchange)
        indirect case googleOauth(Dropbox.TeamLogLoginMethodGoogleOauth)
        indirect case kakaoOauth(Dropbox.TeamLogLoginMethodKakaoOauth)
        indirect case lenovoOauth(Dropbox.TeamLogLoginMethodLenovoOauth)
        indirect case passkey(Dropbox.TeamLogLoginMethodPasskey)
        indirect case password(Dropbox.TeamLogLoginMethodPassword)
        indirect case qrCode(Dropbox.TeamLogLoginMethodQrCode)
        indirect case saml(Dropbox.TeamLogLoginMethodSaml)
        indirect case twoFactorAuthentication(Dropbox.TeamLogLoginMethodTwoFactorAuthentication)
        indirect case webSession(Dropbox.TeamLogLoginMethodWebSession)
        indirect case microsoftOauth(Dropbox.TeamLogLoginMethodMicrosoftOauth)
        case other(JSON)
    }
}

extension Dropbox.TeamLogLoginMethod {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("apple_oauth") { return .appleOauth(try Dropbox.TeamLogLoginMethodAppleOauth.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("first_party_token_exchange") {
                    return .firstPartyTokenExchange(try Dropbox.TeamLogLoginMethodFirstPartyTokenExchange.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("google_oauth") { return .googleOauth(try Dropbox.TeamLogLoginMethodGoogleOauth.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("kakao_oauth") { return .kakaoOauth(try Dropbox.TeamLogLoginMethodKakaoOauth.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("lenovo_oauth") { return .lenovoOauth(try Dropbox.TeamLogLoginMethodLenovoOauth.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("passkey") { return .passkey(try Dropbox.TeamLogLoginMethodPasskey.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password") { return .password(try Dropbox.TeamLogLoginMethodPassword.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("qr_code") { return .qrCode(try Dropbox.TeamLogLoginMethodQrCode.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("saml") { return .saml(try Dropbox.TeamLogLoginMethodSaml.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("two_factor_authentication") {
                    return .twoFactorAuthentication(try Dropbox.TeamLogLoginMethodTwoFactorAuthentication.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("web_session") { return .webSession(try Dropbox.TeamLogLoginMethodWebSession.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("microsoft_oauth") { return .microsoftOauth(try Dropbox.TeamLogLoginMethodMicrosoftOauth.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appleOauth(let value): try Dropbox.TeamLogLoginMethodAppleOauth.coder.json(value)
                case .firstPartyTokenExchange(let value): try Dropbox.TeamLogLoginMethodFirstPartyTokenExchange.coder.json(value)
                case .googleOauth(let value): try Dropbox.TeamLogLoginMethodGoogleOauth.coder.json(value)
                case .kakaoOauth(let value): try Dropbox.TeamLogLoginMethodKakaoOauth.coder.json(value)
                case .lenovoOauth(let value): try Dropbox.TeamLogLoginMethodLenovoOauth.coder.json(value)
                case .passkey(let value): try Dropbox.TeamLogLoginMethodPasskey.coder.json(value)
                case .password(let value): try Dropbox.TeamLogLoginMethodPassword.coder.json(value)
                case .qrCode(let value): try Dropbox.TeamLogLoginMethodQrCode.coder.json(value)
                case .saml(let value): try Dropbox.TeamLogLoginMethodSaml.coder.json(value)
                case .twoFactorAuthentication(let value): try Dropbox.TeamLogLoginMethodTwoFactorAuthentication.coder.json(value)
                case .webSession(let value): try Dropbox.TeamLogLoginMethodWebSession.coder.json(value)
                case .microsoftOauth(let value): try Dropbox.TeamLogLoginMethodMicrosoftOauth.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
