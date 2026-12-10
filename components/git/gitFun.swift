func gitLogEntry(_ timestamp: String, _ uuid: String) -> String {
    "\(timestamp) uuid-\(uuid.lowercased())\n"
}
