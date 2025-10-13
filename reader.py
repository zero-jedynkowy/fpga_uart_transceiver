import serial

ser = serial.Serial(
    'COM4',
    baudrate=1200000,
    bytesize=serial.EIGHTBITS,
    parity=serial.PARITY_NONE,
    stopbits=serial.STOPBITS_ONE,
    timeout=1
)


while True:
    data = ser.read(1)  # odczytaj 1 bajt (8 bitów)
    print(data)
