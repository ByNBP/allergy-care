import { AllergyViewModel } from '../viewmodel/AllergyViewModel';

@Component
export struct SymptomsSection {
  @ObjectLink vm: AllergyViewModel;

  build() {
    Column({ space: $r('app.float.standard_spacing') }) {
      Text($r('app.string.symptoms_label'))
        .fontColor($r('app.color.section_title_color'))
        .fontSize($r('app.float.section_title_font_size'))
        .fontWeight(FontWeight.Medium)

      Slider({
        value: this.vm.symptomLevel,
        min: 0,
        max: 10,
        step: 1,
        style: SliderStyle.InSet
      })
        .width('90%')
        .height($r('app.float.min_touch_target'))
        .blockColor($r('app.color.white'))
        .trackColor($r('app.color.inactive_pollen_color'))
        .selectedColor($r('app.color.success_color'))
        .onChange(v => this.vm.setSymptomLevel(v))

      Text($r('app.string.level_label', this.vm.symptomLevel))
        .fontSize($r('app.float.body_font_size'))
        .fontWeight(FontWeight.Medium)
        .fontColor(this.vm.symptomColor())
    }
    .width('100%')
    .padding({ top: 10, bottom: 10 })
  }
}
