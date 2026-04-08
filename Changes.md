# Modernization Changes

## Technical Debt Resolved
- **MVVM Architecture**: Transitioned from a monolithic `Index.ets` to a clean MVVM structure. Business logic and state management are now handled by `AllergyViewModel`.
- **Componentization**: Split the UI into reusable components (`PollenSection`, `MedicationSection`, `SymptomsSection`, `BreathingSection`) for better maintainability.
- **Memory Management**: Added explicit timer cleanup in `aboutToDisappear` to prevent memory leaks and background processing.
- **Hardcoded Styles**: Replaced inline styles and hardcoded dimensions with resource references (`color.json`, `float.json`).

## Architectural Choice
- **MVVM (Model-View-ViewModel)**: Chosen to separate the UI declaration from the business logic. `AllergyViewModel` uses `@Observed` and `@ObjectLink` for efficient state synchronization with UI components.

## Feature Log
- **Data Persistence**: Implemented `@kit.ArkData` preferences to save and restore the user's pollen risk level and symptom intensity.
- **Enhanced Haptics**: Integrated refined haptic feedback patterns (`watch_soft_heavy`, `watch_soft_light`) for the breathing exercise.
- **Modernized UI**: Refreshed the color palette and typography for a premium, high-contrast look suitable for OLED wearable screens.

## UI/UX Specs
- **Background**: True Black (#000000) for power efficiency and seamless blending with watch bezels.
- **Safe Zone**: Implemented a 40vp top margin to prevent content clipping on circular displays.
- **Interactions**:
  - Minimum touch target size of 48vp for all buttons.
  - Large, glanceable font sizes (28fp for titles, 20fp for section headers).
  - List-based layout for smooth Digital Crown scrolling and edge-fade effects.
