import { AllergyViewModel } from '../viewmodel/AllergyViewModel';

@Component
export struct BreathingSection {
  @ObjectLink vm: AllergyViewModel;

  build() {
    Column({ space: 12 }) {
      Text($r('app.string.breathing_label'))
        .fontWeight(FontWeight.Medium)
        .fontColor($r('app.color.section_title_color'))
        .fontSize(16)

      this.BreathingCircle()

      Text(this.vm.breathingText)
        .fontSize($r('app.float.content_font_size'))
        .fontWeight(FontWeight.Medium)
        .fontColor(Color.White)

      Row({ space: 12 }) {
        Button($r('app.string.start_label'))
          .width(90)
          .height($r('app.float.touch_target_min'))
          .onClick(() => this.vm.startBreathing())

        Button($r('app.string.stop_label'))
          .width(90)
          .height($r('app.float.touch_target_min'))
          .backgroundColor($r('app.color.stop_button_color'))
          .onClick(() => this.vm.stopBreathing())
      }
      .margin({ bottom: 40 })
    }
    .width('100%')
    .padding({ left: 12, right: 12 })
  }

  @Builder
  BreathingCircle() {
    Stack() {
      // Pulse ring
      Circle()
        .width(110)
        .height(110)
        .stroke($r('app.color.pulse_color'))
        .strokeWidth(3)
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
  }
}
