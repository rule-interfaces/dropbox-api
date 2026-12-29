public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersName: Hashable, Sendable, JSON.Coded {
        public var abbreviatedName: String
        public var displayName: String
        public var familiarName: String
        public var givenName: String
        public var surname: String

        public init(abbreviatedName: String, displayName: String, familiarName: String, givenName: String, surname: String) {
            self.abbreviatedName = abbreviatedName
            self.displayName = displayName
            self.familiarName = familiarName
            self.givenName = givenName
            self.surname = surname
        }
    }
}
