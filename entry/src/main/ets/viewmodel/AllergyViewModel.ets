import { vibrator } from '@kit.SensorServiceKit';
import { sensor } from '@kit.SensorServiceKit';
import { PersistenceManager } from '../model/PersistenceManager';

@Observed
export class AllergyViewModel {
  public pollenLevel: string = 'Low';
  public medRemaining: number = 0;
  public medActive: boolean = false;
  public symptomLevel: number = 0;
  public steps: number = 0;

  // Breathing state (UI related but managed here for logic)
  public breathingText: Resource = $r('app.string.ready_label');
  public isBreathing: boolean = false;
  public breathScale: number = 0.6;
  public pulseScale: number = 0.6;

  private medTimer?: number;
  private breathTimer?: number;
  private pulseTimer?: number;
  private breathStep: number = 0;

  constructor() {
  }

  public async initialize() {
    await this.loadPersistedData();
    this.startStepCounting();
  }

  private async loadPersistedData() {
    const pm = PersistenceManager.getInstance();
    this.symptomLevel = await pm.get('symptomLevel', 0) as number;
    this.pollenLevel = await pm.get('pollenLevel', 'Low') as string;
  }

  public setPollenLevel(level: string) {
    this.pollenLevel = level;
    PersistenceManager.getInstance().save('pollenLevel', level);
  }

  public setSymptomLevel(level: number) {
    this.symptomLevel = level;
    PersistenceManager.getInstance().save('symptomLevel', level);
  }

  public startMedication() {
    this.medRemaining = 30 * 60;
    this.medActive = true;
    if (this.medTimer) {
      clearInterval(this.medTimer);
    }

    this.medTimer = setInterval(() => {
      if (this.medRemaining > 0) {
        this.medRemaining--;
      } else {
        this.stopMedication();
        console.info('Take your medication');
      }
    }, 1000);
  }

  public stopMedication() {
    if (this.medTimer) {
      clearInterval(this.medTimer);
      this.medTimer = undefined;
    }
    this.medActive = false;
  }

  public symptomColor(): Resource {
    if (this.symptomLevel <= 3) {
      return $r('app.color.success_color');
    }
    if (this.symptomLevel <= 6) {
      return $r('app.color.warning_color');
    }
    return $r('app.color.error_color');
  }

  public startBreathing() {
    if (this.isBreathing) {
      return;
    }

    this.isBreathing = true;
    this.breathingText = $r('app.string.inhale_label');
    this.breathScale = 1.0;

    if (this.breathTimer) clearInterval(this.breathTimer);
    if (this.pulseTimer) clearInterval(this.pulseTimer);

    this.breathStep = 0;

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

    this.pulseTimer = setInterval(() => {
      this.pulseScale = 1.2;
      setTimeout(() => {
        this.pulseScale = this.breathScale;
      }, 300);
    }, 1500);
  }

  public stopBreathing() {
    this.isBreathing = false;
    if (this.breathTimer) {
      clearInterval(this.breathTimer);
      this.breathTimer = undefined;
    }
    if (this.pulseTimer) {
      clearInterval(this.pulseTimer);
      this.pulseTimer = undefined;
    }

    this.breathingText = $r('app.string.ready_label');
    this.breathScale = 0.6;
    this.pulseScale = 0.6;
  }

  public triggerHaptic(effect: string) {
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

  public updateSteps(steps: number) {
    this.steps = steps;
  }

  private startStepCounting() {
    try {
      sensor.on(sensor.SensorId.PEDOMETER, (data) => {
        this.steps = data.steps;
      });
    } catch (err) {
      console.error('Sensor on failed: ' + JSON.stringify(err));
    }
  }

  public getCarbonSaved(): string {
    // Arbitrary calculation: 0.1g CO2 per step saved compared to driving
    return (this.steps * 0.1).toFixed(1);
  }
}
