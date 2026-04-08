import { PollenLevel } from '../model/PollenLevel';
import { AllergyViewModel } from '../viewmodel/AllergyViewModel';

@Component
export struct PollenSection {
  @ObjectLink vm: AllergyViewModel;

  build() {
    Column({ space: $r('app.float.standard_spacing') }) {
      Text($r('app.string.pollen_label'))
        .fontSize($r('app.float.section_title_font_size'))
        .fontColor($r('app.color.section_title_color'))
        .fontWeight(FontWeight.Medium)

      Row({ space: 10 }) {
        this.pollenButton(PollenLevel.LOW, $r('app.string.pollen_low'))
        this.pollenButton(PollenLevel.MID, $r('app.string.pollen_mid'))
        this.pollenButton(PollenLevel.HIGH, $r('app.string.pollen_high'))
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)

      if (this.vm.pollenLevel === PollenLevel.HIGH) {
        Text($r('app.string.pollen_warning_high'))
          .fontSize($r('app.float.small_font_size'))
          .fontColor($r('app.color.error_color'))
          .textAlign(TextAlign.Center)
          .padding({ left: 10, right: 10 })
      }
    }
    .width('100%')
    .padding({ top: 10, bottom: 10 })
  }

  @Builder
  pollenButton(level: PollenLevel, label: Resource) {
    Button(label)
      .width(64)
      .height($r('app.float.min_touch_target'))
      .borderRadius($r('app.float.button_border_radius'))
      .fontSize($r('app.float.small_font_size'))
      .backgroundColor(this.vm.pollenLevel === level ? $r('app.color.active_pollen_color') : $r('app.color.inactive_pollen_color'))
      .onClick(() => this.vm.setPollenLevel(level))
  }
}
