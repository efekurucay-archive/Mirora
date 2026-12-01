import Foundation

extension Date {
    var timeOfDay: TimeOfDay {
        let hour = Calendar.current.component(.hour, from: self)
        return hour >= 6 && hour < 18 ? .morning : .evening
    }

    var shortDisplay: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "tr_TR")
        formatter.dateFormat = "d MMMM · HH:mm"
        return formatter.string(from: self)
    }

    var dayMonth: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "tr_TR")
        formatter.dateFormat = "d MMMM"
        return formatter.string(from: self)
    }
}

enum TimeOfDay {
    case morning, evening
}
