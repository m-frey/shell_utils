#! /home/a11bmofr/miniforge3/envs/meshpy/bin/python3
import os

# dsfklajfds
"""
skjflasdfjlk
"""


class SampleClass:
    def __init__(self, value):
        self.value = value

    def get_value(self):
        return self.value


def main():
    x = 10
    y = "Hello, World!"
    lst = [1, 2, 3, 4, 5]

    for i in lst:
        print(f"List item: {i}")

    if x > 5:
        print("x is greater than 5")

    while x > 0:
        print(f"Countdown: {x}")
        x -= 1

    try:
        result = 10 / 0
    except ZeroDivisionError as e:
        print(f"Error: {e}")

    with open("test.txt", "w") as f:
        f.write("This is a test file.")

    obj = SampleClass(42)
    print(obj.get_value())


if __name__ == "__main__":
    main()
