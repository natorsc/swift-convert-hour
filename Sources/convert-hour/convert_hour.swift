// The Swift Programming Language
// https://docs.swift.org/swift-book

import ArgumentParser
import Foundation

enum OutputUnit: String, ExpressibleByArgument, CaseIterable {
    case days
    case minutes
    case seconds

    var unitDuration: UnitDuration {
        switch self {
        // tratado manualmente (UnitDuration não tem .days)
        case .days: return .hours
        case .minutes: return .minutes
        case .seconds: return .seconds
        }
    }

    var label: String {
        switch self {
        case .days: return "dias"
        case .minutes: return "minutos"
        case .seconds: return "segundos"
        }
    }
}

@main
struct TimeConverter: ParsableCommand {

    static let configuration = CommandConfiguration(
        abstract: "Converte horas para dias, minutos ou segundos usando Measurement.",
        discussion: """
            Exemplos:
              time-converter 2               → 120.0 minutos  (padrão)
              time-converter 2 -u seconds    → 7200.0 segundos
              time-converter 2 -u days       → 0.0833... dias
              time-converter 48 -u days -r   → 2 dias
              time-converter 1.5 -r          → 90 minutos
            """
    )

    @Argument(help: "Valor em horas a ser convertido.")
    var hours: Double

    @Option(
        name: .shortAndLong,
        help: "Unidade de saída: minutes (padrão), seconds, days."
    )
    var unit: OutputUnit = .minutes

    @Flag(
        name: .shortAndLong,
        help: "Arredonda o resultado para o inteiro mais próximo."
    )
    var round: Bool = false

    func run() throws {
        guard hours >= 0 else {
            throw ValidationError("O valor de horas não pode ser negativo.")
        }

        let converted = convert(hours: hours, to: unit)
        let formatted = formatResult(converted)

        print("\(formatHours(hours)) = \(formatted) \(unit.label)")
    }

    private func convert(hours: Double, to unit: OutputUnit) -> Double {
        let measurement = Measurement(value: hours, unit: UnitDuration.hours)

        switch unit {
        case .days:
            // UnitDuration não possui .days nativamente; 1 dia = 24 horas
            return measurement.value / 24.0
        case .minutes:
            return measurement.converted(to: .minutes).value
        case .seconds:
            return measurement.converted(to: .seconds).value
        }
    }

    private func formatResult(_ value: Double) -> String {
        if round {
            return "\(Int(value.rounded()))"
        }
        // Remove zeros desnecessários para números inteiros exatos
        return value.truncatingRemainder(dividingBy: 1) == 0
            ? String(format: "%.0f", value)
            : String(value)
    }

    private func formatHours(_ hours: Double) -> String {
        let label = hours == 1.0 ? "hora" : "horas"
        let value =
            hours.truncatingRemainder(dividingBy: 1) == 0
            ? String(format: "%.0f", hours)
            : String(hours)
        return "\(value) \(label)"
    }
}
