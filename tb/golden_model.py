
# Golden Model Countdown Timer
# Referensi perilaku FSM berdasarkan siklus clock

START_VALUE = 3
TICK_CYCLES = 2

IDLE = 0
RUNNING = 1
PAUSED = 2
FINISHED = 3

state = IDLE
count = START_VALUE
divider_count = 0


def update(reset, start, pause, resume):
    global state, count, divider_count

    if reset:
        state = IDLE
        count = START_VALUE
        divider_count = 0

    else:
        old_state = state
        next_state = state

        # Logika perpindahan state
        if old_state == IDLE:
            if start:
                next_state = RUNNING

        elif old_state == RUNNING:
            if count == 0:
                next_state = FINISHED
            elif pause:
                next_state = PAUSED

        elif old_state == PAUSED:
            if resume:
                next_state = RUNNING

        elif old_state == FINISHED:
            next_state = FINISHED

        # Logika countdown
        if old_state == RUNNING:
            if divider_count == TICK_CYCLES - 1:
                divider_count = 0
                if count > 0:
                    count -= 1
            else:
                divider_count += 1
        else:
            divider_count = 0

        state = next_state

    alarm = int(state == FINISHED)

    return state, count, alarm


# Urutan masukan pengujian
test_inputs = [
    (1, 0, 0, 0),  # Reset
    (1, 0, 0, 0),  # Reset
    (0, 1, 0, 0),  # Start
    (0, 0, 0, 0),  # Running
    (0, 0, 0, 0),  # Running
    (0, 0, 1, 0),  # Pause
    (0, 0, 0, 0),  # Tetap pause
    (0, 0, 0, 1),  # Resume
]

# Lanjutkan sampai timer selesai
test_inputs += [(0, 0, 0, 0)] * 12

# Reset saat timer sudah FINISHED
test_inputs += [
    (1, 0, 0, 0)
]

# Start kembali
test_inputs += [
    (0, 1, 0, 0)
]

# Reset saat timer RUNNING
test_inputs += [
    (1, 0, 0, 0)
]

# Start dan pause
test_inputs += [
    (0, 1, 0, 0),
    (0, 0, 1, 0)
]

# Resume saat timer masih IDLE
test_inputs += [
    (0, 0, 0, 1)
]

# Start kemudian Pause
test_inputs += [
    (0, 1, 0, 0),
    (0, 0, 1, 0)
]

# Start saat timer PAUSED (seharusnya tetap PAUSED)
test_inputs += [
    (0, 1, 0, 0)
]

# Resume kembali
test_inputs += [
    (0, 0, 0, 1)
]

# Lanjutkan countdown sampai FINISHED
test_inputs += [(0, 0, 0, 0)] * 7

# Pause dan Resume saat FINISHED
test_inputs += [
    (0, 0, 1, 0),
    (0, 0, 0, 1)
]

# Buat file hasil acuan
with open("tb/golden_expected.txt", "w") as file:
    for inputs in test_inputs:
        result = update(*inputs)
        file.write(
            f"{inputs[0]} {inputs[1]} {inputs[2]} {inputs[3]} "
            f"{result[0]} {result[1]} {result[2]}\n"
        )

print("Golden Model selesai dijalankan.")
print("File acuan tersimpan di tb/golden_expected.txt")
print("Format: reset start pause resume state count alarm")
