import { AllergyViewModel } from '../viewmodel/AllergyViewModel';

@Component
export struct SymptomSection {
  @ObjectLink vm: AllergyViewModel;

  build() {
    Column({ space: 8 }) {
      Text($r('app.string.symptoms_label'))
        .fontColor($r('app.color.section_title_color'))
        .fontSize(16)

      Slider({
        value: this.vm.symptomLevel,
        min: 0,
        max: 10,
        step: 1
      })
        .width('90%')
        .height($r('app.float.touch_target_min'))
        .onChange(v => this.vm.setSymptomLevel(v))

      Text($r('app.string.level_label', this.vm.symptomLevel))
        .fontSize($r('app.float.section_title_font_size'))
        .fontColor(this.vm.symptomColor())
    }
    .width('100%')
    .padding({ left: 12, right: 12 })
  }
}
