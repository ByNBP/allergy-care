import { AllergyViewModel } from '../viewmodel/AllergyViewModel';
import { PollenSection } from '../view/PollenSection';
import { MedicationSection } from '../view/MedicationSection';
import { SymptomsSection } from '../view/SymptomsSection';
import { BreathingSection } from '../view/BreathingSection';
import { common } from '@kit.AbilityKit';

@Entry
@Component
struct AllergyHealthPage {
  @State vm: AllergyViewModel = new AllergyViewModel(getContext(this) as common.UIAbilityContext);

  aboutToDisappear() {
    this.vm.cleanup();
  }

  build() {
    Column() {
      List({ space: $r('app.float.list_item_spacing') }) {
        ListItem() {
          Column() {
            Text($r('app.string.app_title'))
              .fontSize($r('app.float.title_font_size'))
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.title_color'))
              .textAlign(TextAlign.Center)
          }
          .width('100%')
          .margin({ top: $r('app.float.top_safe_zone'), bottom: 10 })
        }

        ListItem() {
          PollenSection({ vm: this.vm })
        }

        ListItem() {
          Divider().strokeWidth(1).color($r('app.color.divider_color')).width('80%')
        }

        ListItem() {
          MedicationSection({ vm: this.vm })
        }

        ListItem() {
          Divider().strokeWidth(1).color($r('app.color.divider_color')).width('80%')
        }

        ListItem() {
          SymptomsSection({ vm: this.vm })
        }

        ListItem() {
          Divider().strokeWidth(1).color($r('app.color.divider_color')).width('80%')
        }

        ListItem() {
          BreathingSection({ vm: this.vm })
        }
      }
      .width('100%')
      .height('100%')
      .edgeEffect(EdgeEffect.Fade)
      .scrollBar(BarState.Off)
      .alignListItem(ListItemAlign.Center)
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.black'))
  }
}
