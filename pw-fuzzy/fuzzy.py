# ==========================================
# Fuzzy Logic Fan Speed Controller (Python)
# Equivalent to MATLAB FIS implementation
# ==========================================

import numpy as np
import skfuzzy as fuzz
from skfuzzy import control as ctrl
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d import Axes3D

# ------------------------------------------
# 1. Define fuzzy variables
# ------------------------------------------

# Inputs
temp = ctrl.Antecedent(np.arange(0, 41, 1), 'Temp')
hum = ctrl.Antecedent(np.arange(0, 101, 1), 'Hum')

# Output
speed = ctrl.Consequent(np.arange(0, 101, 1), 'Speed')

# ------------------------------------------
# 2. Membership functions
# ------------------------------------------

# Temperature
temp['Cold']   = fuzz.trapmf(temp.universe, [0, 0, 10, 15])
temp['Medium'] = fuzz.trimf(temp.universe, [10, 20, 30])
temp['Hot']    = fuzz.trapmf(temp.universe, [25, 30, 40, 40])

# Humidity
hum['Low']    = fuzz.trapmf(hum.universe, [0, 0, 30, 50])
hum['Medium'] = fuzz.trimf(hum.universe, [40, 60, 80])
hum['High']   = fuzz.trapmf(hum.universe, [70, 85, 100, 100])

# Fan Speed
speed['Slow']   = fuzz.trapmf(speed.universe, [0, 0, 20, 40])
speed['Medium'] = fuzz.trimf(speed.universe, [30, 50, 70])
speed['Fast']   = fuzz.trapmf(speed.universe, [60, 80, 100, 100])

# ------------------------------------------
# 3. Define fuzzy rules
# ------------------------------------------

rule1 = ctrl.Rule(temp['Cold'] & hum['Low'], speed['Slow'])
rule2 = ctrl.Rule(temp['Cold'] & hum['High'], speed['Medium'])
rule3 = ctrl.Rule(temp['Medium'] & hum['Medium'], speed['Medium'])
rule4 = ctrl.Rule(temp['Hot'] & hum['Low'], speed['Fast'])
rule5 = ctrl.Rule(temp['Hot'] & hum['High'], speed['Fast'])

# ------------------------------------------
# 4. Create control system
# ------------------------------------------

fan_ctrl = ctrl.ControlSystem([rule1, rule2, rule3, rule4, rule5])
fan_sim = ctrl.ControlSystemSimulation(fan_ctrl)

# ------------------------------------------
# 5. Simulation (equivalent to evalfis)
# ------------------------------------------

fan_sim.input['Temp'] = 25
fan_sim.input['Hum'] = 50

fan_sim.compute()

print("====================================")
print("Input Temperature : 25 °C")
print("Input Humidity    : 50 %")
print("Fan Speed Output  :", fan_sim.output['Speed'])
print("====================================")

# ------------------------------------------
# 6. Membership function plots
# ------------------------------------------

temp.view()
hum.view()
speed.view()
plt.show()

# ------------------------------------------
# 7. Surface plot (Temp vs Hum vs Speed)
# FAST & CORRECT version
# ------------------------------------------

temp_range = np.arange(0, 41, 1)
hum_range = np.arange(0, 101, 1)

X, Y = np.meshgrid(temp_range, hum_range)
Z = np.zeros_like(X, dtype=float)

sim = ctrl.ControlSystemSimulation(fan_ctrl)

for i, t in enumerate(temp_range):
    for j, h in enumerate(hum_range):
        sim.reset()  
        sim.input['Temp'] = t
        sim.input['Hum'] = h

        try:
            sim.compute()
            Z[j, i] = sim.output['Speed']
        except KeyError:
            Z[j, i] = 0.0

fig = plt.figure(figsize=(10, 7))
ax = fig.add_subplot(111, projection='3d')

ax.plot_surface(X, Y, Z, cmap='viridis')
ax.set_xlabel('Temperature (°C)')
ax.set_ylabel('Humidity (%)')
ax.set_zlabel('Fan Speed (%)')
ax.set_title('Fuzzy Control Surface')

plt.show()
