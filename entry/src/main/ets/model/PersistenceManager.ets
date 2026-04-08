import { preferences } from '@kit.ArkData';
import { common } from '@kit.AbilityKit';

export class PersistenceManager {
  private static instance: PersistenceManager;
  private pref?: preferences.Preferences;

  private constructor() {}

  public static getInstance(): PersistenceManager {
    if (!PersistenceManager.instance) {
      PersistenceManager.instance = new PersistenceManager();
    }
    return PersistenceManager.instance;
  }

  public async init(context: common.Context) {
    this.pref = await preferences.getPreferences(context, 'allergy_prefs');
  }

  public async save(key: string, value: preferences.ValueType) {
    if (this.pref) {
      await this.pref.put(key, value);
      await this.pref.flush();
    }
  }

  public async get(key: string, defaultValue: preferences.ValueType): Promise<preferences.ValueType> {
    if (this.pref) {
      return await this.pref.get(key, defaultValue);
    }
    return defaultValue;
  }
}
