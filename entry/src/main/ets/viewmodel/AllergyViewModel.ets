import { vibrator } from '@kit.SensorServiceKit';
import { PollenLevel } from '../model/PollenLevel';
import { preferences } from '@kit.ArkData';
import { common } from '@kit.AbilityKit';

@Observed
export class AllergyViewModel {
  // Pollen
  public pollenLevel: PollenLevel = PollenLevel.LOW;

  // Medication
  public medRemaining: number = 0;
  public medActive: boolean = false;
  private medTimer?: number;

  // Symptom
  public symptomLevel: number = 0;

  // Breathing
  public breathingText: Resource = $r('app.string.ready_label');
  public isBreathing: boolean = false;
  public breathScale: number = 0.6;
  public pulseScale: number = 0.6;

  private breathTimer?: number;
  private pulseTimer?: number;
  private breathStep: number = 0;

  private pref?: preferences.Preferences;
  private readonly PREF_NAME = 'allergy_prefs';

  constructor(context?: common.Context) {
    if (context) {
      this.initPreferences(context);
    }
  }

  async initPreferences(context: common.Context) {
    try {
      this.pref = await preferences.getPreferences(context, this.PREF_NAME);
      this.loadData();
    } catch (err) {
      console.error(`Failed to get preferences. Code: ${err.code}, message: ${err.message}`);
    }
  }

  async loadData() {
    if (!this.pref) return;
    try {
      const pollen = await this.pref.get('pollenLevel', PollenLevel.LOW) as PollenLevel;
      const symptom = await this.pref.get('symptomLevel', 0) as number;
      this.pollenLevel = pollen;
      this.symptomLevel = symptom;
    } catch (err) {
      console.error(`Failed to load data. Code: ${err.code}, message: ${err.message}`);
    }
  }

  async saveData() {
    if (!this.pref) return;
    try {
      await this.pref.put('pollenLevel', this.pollenLevel);
      await this.pref.put('symptomLevel', this.symptomLevel);
      await this.pref.flush();
    } catch (err) {
      console.error(`Failed to save data. Code: ${err.code}, message: ${err.message}`);
    }
  }

  setPollenLevel(level: PollenLevel) {
    this.pollenLevel = level;
    this.saveData();
  }

  setSymptomLevel(level: number) {
    this.symptomLevel = level;
    this.saveData();
  }

  startMedication() {
    if (this.medActive) return;

    this.medRemaining = 30 * 60;
    this.medActive = true;
    this.clearMedTimer();

    this.medTimer = setInterval(() => {
      if (this.medRemaining > 0) {
        this.medRemaining--;
      } else {
        this.clearMedTimer();
        this.medActive = false;
        console.info('Take your medication');
      }
    }, 1000);
  }

  clearMedTimer() {
    if (this.medTimer) {
      clearInterval(this.medTimer);
      this.medTimer = undefined;
    }
  }

  symptomColor(): Resource {
    if (this.symptomLevel <= 3) {
      return $r('app.color.success_color');
    }
    if (this.symptomLevel <= 6) {
      return $r('app.color.warning_color');
    }
    return $r('app.color.error_color');
  }

  startBreathing() {
    if (this.isBreathing) {
      return;
    }

    this.isBreathing = true;
    this.breathingText = $r('app.string.inhale_label');
    this.breathScale = 1.0;

    this.clearBreathingTimers();

    this.breathStep = 0;

    // Breathing cycle
    this.breathTimer = setInterval(() => {
      switch (this.breathStep % 3) {
        case 0:
          this.breathingText = $r('app.string.inhale_label');
          this.breathScale = 1.0;
          this.triggerHaptic('watch_soft_heavy');
          break;
        case 1:
          this.breathingText = $r('app.string.hold_label');
          this.breathScale = 1.0;
          break;
        case 2:
          this.breathingText = $r('app.string.exhale_label');
          this.breathScale = 0.6;
          this.triggerHaptic('watch_soft_light');
          break;
      }
      this.breathStep++;
    }, 4000);

    // Pulse effect
    this.pulseTimer = setInterval(() => {
      this.pulseScale = 1.2;
      setTimeout(() => {
        this.pulseScale = this.breathScale;
      }, 300);
    }, 1500);
  }

  stopBreathing() {
    this.isBreathing = false;
    this.clearBreathingTimers();
    this.breathingText = $r('app.string.ready_label');
    this.breathScale = 0.6;
    this.pulseScale = 0.6;
  }

  clearBreathingTimers() {
    if (this.breathTimer) {
      clearInterval(this.breathTimer);
      this.breathTimer = undefined;
    }
    if (this.pulseTimer) {
      clearInterval(this.pulseTimer);
      this.pulseTimer = undefined;
    }
  }

  triggerHaptic(effect: string) {
    try {
      vibrator.startVibration({
        type: 'preset',
        effectId: effect,
        count: 1,
      }, {
        usage: 'alarm',
        intensity: 100
      }, (error) => {
        if (error) {
          console.error(`Vibration failed. Code: ${error.code}, message: ${error.message}`);
          return;
        }
        console.info('Vibration succeeded.');
      });
    } catch (err) {
      console.error(`An unexpected error occurred. Code: ${err.code}, message: ${err.message}`);
    }
  }

  cleanup() {
    this.clearMedTimer();
    this.clearBreathingTimers();
  }
}
