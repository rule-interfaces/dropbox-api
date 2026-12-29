public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DropboxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var token: DropboxContracts1.Auth.Token { get }
        }
    }
}

extension DropboxContracts1.Auth: HTTP.Interface {}
