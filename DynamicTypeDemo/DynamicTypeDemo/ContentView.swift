//
//  ContentView.swift
//  DynamicTypeDemo
//
//  Created by Leo Fablo Silalahi on 14/04/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ScrollView {
            BookingCardView()
                .padding(.horizontal, 20)
                .padding(.vertical, 28)
        }
        .background(Color(.systemGroupedBackground))
    }
}

struct BookingCardView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            // MARK: — Level 1: Identity
            Text("Confirmed")
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundStyle(.green)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(Color.green.opacity(0.12))
                .cornerRadius(8)
                .padding(.bottom, 10)

            Text("Ayana Resort Bali")
                .font(.title2)
                .fontWeight(.semibold)
                .padding(.bottom, 3)

            Text("Jl. Karang Mas Sejahtera, Jimbaran, Bali")
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.bottom, 18)

            Divider().padding(.bottom, 14)

            // MARK: — Level 2: Critical details
            Text("YOUR STAY")
                .font(.caption2)
                .fontWeight(.semibold)
                .foregroundStyle(.tertiary)
                .kerning(0.8)
                .padding(.bottom, 8)

            HStack(alignment: .top, spacing: 0) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Check-in")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text("19 May")
                        .font(.title3)
                        .fontWeight(.semibold)
                    Text("Mon, 2025")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }

                Divider()
                    .frame(maxHeight: 56)
                    .padding(.horizontal, 16)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Check-out")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text("22 May")
                        .font(.title3)
                        .fontWeight(.semibold)
                    Text("Thu, 2025 · 3 nights")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }

                Spacer()
            }
            .padding(.bottom, 14)

            Divider().padding(.bottom, 14)

            // MARK: — Level 3: Room info
            Text("ROOM")
                .font(.caption2)
                .fontWeight(.semibold)
                .foregroundStyle(.tertiary)
                .kerning(0.8)
                .padding(.bottom, 8)

            Text("Deluxe Ocean View Room")
                .font(.subheadline)
                .fontWeight(.semibold)
                .padding(.bottom, 2)

            Text("2 adults · Breakfast included")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .padding(.bottom, 3)

            Text("Free cancellation until 18 May 2025")
                .font(.footnote)
                .foregroundStyle(.green)
                .padding(.bottom, 14)

            Divider().padding(.bottom, 14)

            // MARK: — Level 4: Payment
            Text("PAYMENT")
                .font(.caption2)
                .fontWeight(.semibold)
                .foregroundStyle(.tertiary)
                .kerning(0.8)
                .padding(.bottom, 8)

            HStack {
                Text("Rp 3.200.000 × 3 nights")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("Rp 9.600.000")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .padding(.bottom, 5)

            HStack {
                Text("Taxes and fees")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("Rp 960.000")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .padding(.bottom, 8)

            Divider().padding(.bottom, 8)

            HStack {
                Text("Total")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Spacer()
                Text("Rp 10.560.000")
                    .font(.title3)
                    .fontWeight(.semibold)
            }
            .padding(.bottom, 14)

            Divider().padding(.bottom, 14)

            // MARK: — Level 5: Background info
            Text("DETAILS")
                .font(.caption2)
                .fontWeight(.semibold)
                .foregroundStyle(.tertiary)
                .kerning(0.8)
                .padding(.bottom, 8)

            HStack {
                Text("Booking ID")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                Spacer()
                Text("BKG-2025-88341")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.bottom, 4)

            HStack {
                Text("Payment method")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                Spacer()
                Text("Visa ending in 4291")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.bottom, 4)

            HStack {
                Text("Contact hotel")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                Spacer()
                Text("+62 361 702 222")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.bottom, 18)

            // MARK: — Actions
            HStack(spacing: 10) {
                Button("Download receipt") {}
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 11)
                    .background(Color(.systemBackground))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color(.separator), lineWidth: 0.5)
                    )
                    .cornerRadius(10)

                Button("View directions") {}
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 11)
                    .background(Color(.systemBackground))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color(.separator), lineWidth: 0.5)
                    )
                    .cornerRadius(10)
            }

            Button("Cancel booking") {}
                .font(.footnote)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity)
                .padding(.top, 12)
        }
        .padding(20)
        .background(Color(.systemBackground))
        .cornerRadius(16)
    }
}

#Preview {
    ContentView()
}
