import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPhotoSourceArgBase64Data: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.AccountPhotoSourceArgBase64Data.Tag
        public var base64Data: String

        public init(base64Data: String) {
            self.base64Data = base64Data
            self.tag = .base64Data
        }

        private init(tag: Dropbox.AccountPhotoSourceArgBase64Data.Tag, base64Data: String) {
            self.tag = tag
            self.base64Data = base64Data
        }
    }
}

extension Dropbox.AccountPhotoSourceArgBase64Data.Tag {
    public var description: String { rawValue }
}

extension Dropbox.AccountPhotoSourceArgBase64Data {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base64Data = "base64_data"
    }
}
