import { AllergyViewModel } from '../viewmodel/AllergyViewModel';
import { PollenSection } from '../components/PollenSection';
import { MedicationSection } from '../components/MedicationSection';
import { SymptomSection } from '../components/SymptomSection';
import { BreathingSection } from '../components/BreathingSection';
import { EcoStepSection } from '../components/EcoStepSection';
import { PersistenceManager } from '../model/PersistenceManager';

@Entry
@Component
struct AllergyHealthPage {
  @State vm: AllergyViewModel = new AllergyViewModel();

  async aboutToAppear() {
    await PersistenceManager.getInstance().init(getContext(this));
    await this.vm.initialize();
  }

  build() {
    Column() {
      List({ space: 16 }) {
        ListItem() {
          Column({ space: 8 }) {
            Text($r('app.string.app_title'))
              .fontSize($r('app.float.title_font_size'))
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.title_color'))
              .margin({ top: $r('app.float.safe_zone_top') })
          }
          .width('100%')
        }

        // Eco-Step Tracker Section
        ListItem() {
          EcoStepSection({ vm: this.vm })
        }

        ListItem() { Divider().strokeWidth(1).color($r('app.color.divider_color')) }

        // Pollen Section
        ListItem() {
          PollenSection({ vm: this.vm })
        }

        ListItem() { Divider().strokeWidth(1).color($r('app.color.divider_color')) }

        // Medication Section
        ListItem() {
          MedicationSection({ vm: this.vm })
        }

        ListItem() { Divider().strokeWidth(1).color($r('app.color.divider_color')) }

        // Symptoms Section
        ListItem() {
          SymptomSection({ vm: this.vm })
        }

        ListItem() { Divider().strokeWidth(1).color($r('app.color.divider_color')) }

        // Breathing Section
        ListItem() {
          BreathingSection({ vm: this.vm })
        }
      }
      .width('100%')
      .height('100%')
      .edgeEffect(EdgeEffect.Fade)
      .alignListItem(ListItemAlign.Center)
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.background_color'))
  }
}
