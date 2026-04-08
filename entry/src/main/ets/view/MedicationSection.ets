import { AllergyViewModel } from '../viewmodel/AllergyViewModel';

@Component
export struct MedicationSection {
  @ObjectLink vm: AllergyViewModel;

  build() {
    Column({ space: $r('app.float.standard_spacing') }) {
      Text($r('app.string.medication_reminder_label'))
        .fontColor($r('app.color.section_title_color'))
        .fontSize($r('app.float.section_title_font_size'))
        .fontWeight(FontWeight.Medium)

      if (!this.vm.medActive) {
        Button($r('app.string.medication_set_timer'))
          .borderRadius($r('app.float.button_border_radius'))
          .backgroundColor($r('app.color.success_color'))
          .width(140)
          .height($r('app.float.min_touch_target'))
          .fontSize($r('app.float.small_font_size'))
          .onClick(() => this.vm.startMedication())
      } else {
        Text(`${Math.floor(this.vm.medRemaining / 60)}m ${this.vm.medRemaining % 60}s`)
          .fontSize($r('app.float.timer_font_size'))
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.white'))
      }
    }
    .width('100%')
    .padding({ top: 10, bottom: 10 })
  }
}
