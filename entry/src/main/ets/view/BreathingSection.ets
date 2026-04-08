import { AllergyViewModel } from '../viewmodel/AllergyViewModel';

@Component
export struct BreathingSection {
  @ObjectLink vm: AllergyViewModel;

  build() {
    Column({ space: $r('app.float.large_spacing') }) {
      Text($r('app.string.breathing_label'))
        .fontWeight(FontWeight.Medium)
        .fontColor($r('app.color.section_title_color'))
        .fontSize($r('app.float.section_title_font_size'))

      this.BreathingCircle()

      Text(this.vm.breathingText)
        .fontSize($r('app.float.timer_font_size'))
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.white'))

      Row({ space: 12 }) {
        Button($r('app.string.start_label'))
          .width(80)
          .height($r('app.float.min_touch_target'))
          .borderRadius($r('app.float.button_border_radius'))
          .fontSize($r('app.float.small_font_size'))
          .backgroundColor($r('app.color.success_color'))
          .onClick(() => this.vm.startBreathing())

        Button($r('app.string.stop_label'))
          .width(80)
          .height($r('app.float.min_touch_target'))
          .borderRadius($r('app.float.button_border_radius'))
          .fontSize($r('app.float.small_font_size'))
          .backgroundColor($r('app.color.stop_button_color'))
          .onClick(() => this.vm.stopBreathing())
      }
      .margin({ bottom: 20 })
    }
    .width('100%')
    .padding({ top: 10, bottom: 40 })
  }

  @Builder
  BreathingCircle() {
    Stack() {
      // Pulse ring
      Circle()
        .width(110)
        .height(110)
        .stroke($r('app.color.pulse_color'))
        .strokeWidth(4)
        .opacity(0.4)
        .scale({ x: this.vm.pulseScale, y: this.vm.pulseScale })
        .animation({
          duration: 1500,
          curve: Curve.EaseOut
        })

      // Main breathing circle
      Circle()
        .width(120)
        .height(120)
        .fill($r('app.color.success_color'))
        .scale({ x: this.vm.breathScale, y: this.vm.breathScale })
        .animation({
          duration: 4000,
          curve: Curve.EaseInOut
        })
    }
    .margin({ top: 10, bottom: 10 })
  }
}
