/*
 * Copyright (C) 2026 OpenUI Project
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package vendor.openui.displayfeature;

/**
 * Hardware panel feature control (HBM, DC dimming, panel color profile, and
 * doze backlight) backed by DRM connector sysfs nodes.
 */
@VintfStability
interface IDisplayFeature {
    /** High Brightness Mode (0 = off, 1 = on). */
    const int FEATURE_HBM = 1;
    /** DC Dimming / Anti-Flicker (0 = off, 1 = on). */
    const int FEATURE_DC_DIMMING = 2;
    /** Panel color profile (0 = default/CRC off, 1 = normal, 2 = P3, 3 = sRGB). */
    const int FEATURE_COLOR_MODE = 3;
    /** Doze/AOD brightness mode (0 = off, 1 = LBM, 2 = HBM). */
    const int FEATURE_DOZE_MODE = 4;

    const int COLOR_MODE_DEFAULT = 0;
    const int COLOR_MODE_NORMAL = 1;
    const int COLOR_MODE_P3 = 2;
    const int COLOR_MODE_SRGB = 3;

    const int DOZE_MODE_OFF = 0;
    const int DOZE_MODE_LBM = 1;
    const int DOZE_MODE_HBM = 2;

    boolean isFeatureSupported(int feature);
    int getFeature(int feature);
    void setFeature(int feature, int value);
    void setDozeBacklight(int level);
    int getDozeBacklight();
    String getPanelInfo();
}
