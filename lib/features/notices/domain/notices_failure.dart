/// The only error the UI ever sees from the repository. No raw errors leak out.
class NoticesFailure implements Exception {
  const NoticesFailure();
}
