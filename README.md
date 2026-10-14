# Senior_Design_2026
Ai Powered Hand w/Tactile Sensing project code

The code itself aims to build an ANN model which received both pregenerated clean and BSS audio training data. The live portion of the project uses BSS to pre-filter input audio while the pre-trained ANN model predicts the live audio input. Valid commands will be sent to the Arduino Duo.

## The basic idea of the project format:

- README
- LISCENCE
- .gitattributes
- Model Training
    - Prepocessed Input:
        - Training_Data/Clean_Inputs
        - Training_Data/Mixed_Inputs
        - Mixed_Inputs -> ../Train_Model/bssICA -> Training_Data/BSS_Outputs
    - Training Model:
        - Train_Model/bssICA                                                 # used for preprocessing Mixed_Inputs
        - Train_Model/SpeechDFTC                                             # used for labeling 
        - Train_Model/SPANN                                                  # used for creating weights
- Live Model
    - Test Files:
        - test/sensor_test                                                   # used to test tactile sensors
        - test/bluetooth_test                                                # used to test Bluetooth feedback
        - test/motor_test                                                    # used to test and calibrate motors for hand gestures
        - 
    - Build Model:
        - buildfile
        - Launch_Model                                                       # used to launch project
