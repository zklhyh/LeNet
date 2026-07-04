import torch
import numpy as np
import os


def export_parameters(pth_file_path, output_dir):
    # 创建输出目录
    os.makedirs(output_dir, exist_ok=True)

    # 加载模型
    model_data = torch.load(pth_file_path, map_location=torch.device('cpu'))

    # 打印所有键名以便调试
    print("Keys in state_dict:", model_data.keys())

    # 根据您的模型结构定义参数
    layers = {
        'conv1.weight': {'name': 'conv1_weights', 'shape': [6, 1, 5, 5]},
        'conv1.bias': {'name': 'conv1_bias', 'shape': [6]},
        'conv2.weight': {'name': 'conv2_weights', 'shape': [16, 6, 5, 5]},
        'conv2.bias': {'name': 'conv2_bias', 'shape': [16]},
        'fc.weight': {'name': 'fc1_weights', 'shape': [120, 400]},  # 全连接层 fc
        'fc.bias': {'name': 'fc1_bias', 'shape': [120]},
        'fc1.weight': {'name': 'fc2_weights', 'shape': [84, 120]},  # 全连接层 fc1
        'fc1.bias': {'name': 'fc2_bias', 'shape': [84]},
        'fc2.weight': {'name': 'fc3_weights', 'shape': [10, 84]},  # 全连接层 fc2（输出层）
        'fc2.bias': {'name': 'fc3_bias', 'shape': [10]}
    }

    for param_name, param_info in layers.items():
        if param_name in model_data:
            param_data = model_data[param_name].numpy()

            # 生成头文件内容
            if 'weight' in param_name:
                header_content = generate_weight_header(param_info['name'], param_data, param_info['shape'])
            else:
                header_content = generate_bias_header(param_info['name'], param_data, param_info['shape'])

            # 写入文件
            filename = f"{param_info['name']}.h"
            filepath = os.path.join(output_dir, filename)
            with open(filepath, 'w') as f:
                f.write(header_content)
            print(f"Exported {filename}")
        else:
            print(f"Warning: {param_name} not found in state_dict")


def generate_weight_header(name, data, shape):
    # 生成多维数组声明
    shape_str = ''.join(f'[{dim}]' for dim in shape)
    header = f"""#ifndef _{name.upper()}_
#define _{name.upper()}_
#include "../op.h"
mylenet::WEIGHT {name}{shape_str} = {{\n"""

    # 展平数据并格式化
    flat_data = data.flatten()
    for i in range(0, len(flat_data), 5):
        line = "\t"
        for j in range(5):
            if i + j < len(flat_data):
                line += f"{flat_data[i + j]:.18e}, "
        header += line + "\n"

    header += "};\n\n#endif"
    return header


def generate_bias_header(name, data, shape):
    # 生成一维数组声明
    shape_str = ''.join(f'[{dim}]' for dim in shape)
    header = f"""#ifndef _{name.upper()}_ 
#define _{name.upper()}_
#include "../op.h"
mylenet::BIAS {name}{shape_str} = {{\n"""

    # 格式化偏置数据
    for i in range(0, len(data), 5):
        line = "\t"
        for j in range(5):
            if i + j < len(data):
                line += f"{data[i + j]:.18e}, "
        header += line + "\n"

    header += "};\n\n#endif"
    return header


if __name__ == "__main__":
    pth_file = "lenet5_m.pth"  # 您的.pth文件路径
    output_directory = "param"  # 输出目录
    export_parameters(pth_file, output_directory)