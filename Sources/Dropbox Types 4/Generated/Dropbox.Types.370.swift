import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLoginMethodPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLoginMethodPassword.Tag

        public init() {
            self.tag = .password
        }

        private init(tag: Dropbox.TeamLogLoginMethodPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLoginMethodPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLoginMethodPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case password
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLoginMethodQrCode: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLoginMethodQrCode.Tag

        public init() {
            self.tag = .qrCode
        }

        private init(tag: Dropbox.TeamLogLoginMethodQrCode.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLoginMethodQrCode.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLoginMethodQrCode {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case qrCode = "qr_code"
    }
}
