import numpy as np

a = np.array([[1, 2], [3, 4]])
b = np.arange(4).reshape(2, 2)

print("NumPy version:", np.__version__)
print("a + b =\n", a + b)
print("a @ b =\n", a @ b)
print("mean of a:", a.mean())
