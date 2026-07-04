import struct
import numpy as np
import matplotlib.pyplot as plt
from array import array


def read_mnist_images(filename):
    """读取MNIST图像文件"""
    with open(filename, 'rb') as f:
        # 读取文件头
        magic, size, rows, cols = struct.unpack(">IIII", f.read(16))
        print(f"图像文件信息: 魔数={magic}, 图像数量={size}, 尺寸={rows}x{cols}")

        # 读取所有图像数据
        image_data = array("B", f.read())
        images = []

        for i in range(size):
            # 提取单张图像并转换为numpy数组
            img = np.array(image_data[i * rows * cols:(i + 1) * rows * cols])
            img = img.reshape(rows, cols)
            images.append(img)

        return images


def read_mnist_labels(filename):
    """读取MNIST标签文件"""
    with open(filename, 'rb') as f:
        magic, size = struct.unpack(">II", f.read(8))
        print(f"标签文件信息: 魔数={magic}, 标签数量={size}")

        labels = array("B", f.read())
        return labels


# 读取测试集数据
test_images = read_mnist_images('data/MNIST/raw/t10k-images-idx3-ubyte')
test_labels = read_mnist_labels('data/MNIST/raw/t10k-labels-idx1-ubyte')

# 显示前50张图片
plt.figure(figsize=(15, 10))
for i in range(50):
    plt.subplot(5, 10, i + 1)
    plt.imshow(test_images[i], cmap='gray')
    plt.title(f'Label: {test_labels[i]}')
    plt.axis('off')

plt.tight_layout()
plt.show()

# 打印前50个标签
print("前50张图片的标签:")
print([test_labels[i] for i in range(50)])