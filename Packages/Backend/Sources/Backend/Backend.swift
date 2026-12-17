import Foundation
import Supabase


final public class Backend: Sendable {
    public let client: SupabaseClient

    public init(url: URL, key: String) {
        self.client = SupabaseClient(
            supabaseURL: url,
            supabaseKey: key,
            options: .init(auth: .init(emitLocalSessionAsInitialSession: true))
        )
    }
}
