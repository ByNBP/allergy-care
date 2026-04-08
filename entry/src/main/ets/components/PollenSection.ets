import { AllergyViewModel } from '../viewmodel/AllergyViewModel';

@Component
export struct PollenSection {
  @ObjectLink vm: AllergyViewModel;

  build() {
    Column({ space: 8 }) {
      Text($r('app.string.pollen_label'))
        .fontSize(16)
        .fontColor($r('app.color.section_title_color'))

      Row({ space: 10 }) {
        this.pollenButton('Low', $r('app.string.pollen_low'))
        this.pollenButton('Mid', $r('app.string.pollen_mid'))
        this.pollenButton('High', $r('app.string.pollen_high'))
      }

      if (this.vm.pollenLevel === 'High') {
        Text($r('app.string.pollen_warning_high'))
          .fontSize(14)
          .fontColor($r('app.color.error_color'))
          .textAlign(TextAlign.Center)
      }
    }
    .width('100%')
    .padding({ left: 12, right: 12 })
  }

  @Builder
  pollenButton(level: string, label: Resource) {
    Button(label)
      .width(50)
      .height(40)
      .borderRadius(16)
      .fontSize(14)
      .backgroundColor(this.vm.pollenLevel === level ? $r('app.color.active_pollen_color') : $r('app.color.inactive_pollen_color'))
      .onClick(() => this.vm.setPollenLevel(level))
  }
}
