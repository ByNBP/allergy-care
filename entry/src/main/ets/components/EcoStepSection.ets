import { AllergyViewModel } from '../viewmodel/AllergyViewModel';

@Component
export struct EcoStepSection {
  @ObjectLink vm: AllergyViewModel;

  build() {
    Column({ space: 8 }) {
      Text($r('app.string.eco_steps_label'))
        .fontColor($r('app.color.section_title_color'))
        .fontSize(16)

      Row({ space: 20 }) {
        Column() {
          Text(this.vm.steps.toString())
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.White)
          Text($r('app.string.steps_label'))
            .fontSize(14)
            .fontColor(Color.Gray)
        }

        Column() {
          Text(this.vm.getCarbonSaved())
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.success_color'))
          Text($r('app.string.co2_saved_label'))
            .fontSize(14)
            .fontColor(Color.Gray)
        }
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)
    }
    .width('100%')
    .padding({ left: 12, right: 12 })
  }
}
