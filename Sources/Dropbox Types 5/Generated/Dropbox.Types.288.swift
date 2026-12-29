public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogUserNameLogInfo: Hashable, Sendable, JSON.Coded {
        public var givenName: String
        public var surname: String
        public var locale: String?

        public init(givenName: String, surname: String, locale: String? = nil) {
            self.givenName = givenName
            self.surname = surname
            self.locale = locale
        }
    }
}
