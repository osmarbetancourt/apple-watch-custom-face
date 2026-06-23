import Foundation
import CoreLocation

// MARK: - Weather Manager
// One-shot CoreLocation fix → Open-Meteo (free, no API key) → current temp +
// a P4G weather condition. No WeatherKit (that needs a paid account).
@MainActor
final class WeatherManager: NSObject, ObservableObject {
    enum Condition {
        case sunny, cloudy, rain, storm, snow, fog, unknown
    }

    @Published var tempC: Int? = nil
    @Published var condition: Condition = .unknown
    @Published var city: String? = nil
    @Published var country: String? = nil

    private let locationManager = CLLocationManager()
    private var lastLat: Double? = nil
    private var lastLon: Double? = nil
    private var refreshTimer: Timer? = nil
    private let geocoder = CLGeocoder()

    private static let refreshInterval: TimeInterval = 30 * 60 // 30 min

    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyHundredMeters
    }

    func start() {
        locationManager.requestWhenInUseAuthorization()
        locationManager.requestLocation()
        // Periodic refresh — re-fetches with cached coords every 30 min.
        refreshTimer = Timer.scheduledTimer(withTimeInterval: Self.refreshInterval, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.refresh() }
        }
    }

    private func refresh() {
        if let lat = lastLat, let lon = lastLon {
            fetch(lat: lat, lon: lon)
        } else {
            locationManager.requestLocation()
        }
    }

    private func fetch(lat: Double, lon: Double) {
        let urlStr = "https://api.open-meteo.com/v1/forecast?latitude=\(lat)&longitude=\(lon)&current=temperature_2m,weather_code"
        guard let url = URL(string: urlStr) else { return }
        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let current = json["current"] as? [String: Any] else { return }
            let temp = current["temperature_2m"] as? Double
            let code = current["weather_code"] as? Int ?? -1
            Task { @MainActor in
                if let temp { self?.tempC = Int(temp.rounded()) }
                self?.condition = Self.map(code)
            }
        }.resume()
    }

    // WMO weather codes → P4G icon buckets.
    private static func map(_ code: Int) -> Condition {
        switch code {
        case 0, 1:        return .sunny           // clear / mainly clear
        case 2, 3:        return .cloudy           // partly cloudy / overcast
        case 45, 48:      return .fog
        case 51...67, 80...82: return .rain        // drizzle / rain / showers
        case 71...77, 85, 86:  return .snow
        case 95...99:     return .storm            // thunderstorm
        default:          return .unknown
        }
    }
}

extension WeatherManager: CLLocationManagerDelegate {
    nonisolated func locationManager(_ manager: CLLocationManager,
                                     didUpdateLocations locations: [CLLocation]) {
        guard let loc = locations.last else { return }
        let lat = loc.coordinate.latitude, lon = loc.coordinate.longitude
        Task { @MainActor in
            self.lastLat = lat
            self.lastLon = lon
            self.fetch(lat: lat, lon: lon)
            self.reverseGeocode(loc)
        }
    }

    nonisolated func locationManager(_ manager: CLLocationManager,
                                     didChangeAuthorization status: CLAuthorizationStatus) {
        if status == .authorizedWhenInUse || status == .authorizedAlways {
            Task { @MainActor in manager.requestLocation() }
        }
    }

    nonisolated func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("[WeatherManager] location failed: \(error)")
    }
}

// MARK: - Private helpers
private extension WeatherManager {
    func reverseGeocode(_ location: CLLocation) {
        geocoder.reverseGeocodeLocation(location) { [weak self] placemarks, error in
            guard let self, let p = placemarks?.first else {
                print("[Geocoder] failed: \(error?.localizedDescription ?? "no placemarks")")
                return
            }
            print("[Geocoder] locality=\(p.locality ?? "nil") subLocality=\(p.subLocality ?? "nil") thoroughfare=\(p.thoroughfare ?? "nil") adminArea=\(p.administrativeArea ?? "nil")")
            let rawCity = p.locality ?? p.administrativeArea ?? ""
            let rawCountry = p.isoCountryCode ?? ""
            let city = String(rawCity.uppercased().prefix(14))
            let country = rawCountry.uppercased()
            print("[Geocoder] → city=\(city) country=\(country)")
            Task { @MainActor in
                self.city = city.isEmpty ? nil : city
                self.country = country.isEmpty ? nil : country
            }
        }
    }
}
