import { AllergyViewModel } from '../viewmodel/AllergyViewModel';

@Component
export struct MedicationSection {
  @ObjectLink vm: AllergyViewModel;

  build() {
    Column({ space: 8 }) {
      Text($r('app.string.medication_reminder_label'))
        .fontColor($r('app.color.section_title_color'))
        .fontSize(16)

      if (!this.vm.medActive) {
        Button($r('app.string.medication_set_timer'))
          .borderRadius(20)
          .backgroundColor($r('app.color.success_color'))
          .width(140)
          .height($r('app.float.touch_target_min'))
          .onClick(() => this.vm.startMedication())
      } else {
        Text(`${Math.floor(this.vm.medRemaining / 60)}m ${this.vm.medRemaining % 60}s`)
          .fontSize($r('app.float.content_font_size'))
          .fontWeight(FontWeight.Medium)
          .fontColor(Color.White)
      }
    }
    .width('100%')
    .padding({ left: 12, right: 12 })
  }
}
