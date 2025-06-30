import cv2
import numpy as np

def rgb_to_rgb332(r, g, b):
    return ((r >> 5) << 5) | ((g >> 5) << 2) | (b >> 6)

# 读取图片并缩放为 640x480
img = cv2.imread('qingwa.jpg')  # BGR 格式
img_resized = cv2.resize(img, (640, 480))

# 将 BGR 转为 RGB
img_rgb = cv2.cvtColor(img_resized, cv2.COLOR_BGR2RGB)

# 提取各通道
r = img_rgb[:, :, 0].astype(np.uint8)
g = img_rgb[:, :, 1].astype(np.uint8)
b = img_rgb[:, :, 2].astype(np.uint8)

# 转换为 RGB332 格式 主要由于DMA格式为[b,g,r]所以下面转换r在最低位
rgb332 = ((b >> 6) << 6)  | ((g >> 5) << 3) | (r >> 5)
print(rgb332)
# 保存为二进制文件
rgb332.astype(np.uint8).tofile("rgb332_changed.bin")
rgb332 = rgb332.astype(np.uint8)

# 从 RGB332 单通道恢复图片
r_out = ((rgb332 & 0x07) << 5).astype(np.uint8)  # 3bit -> 8bit（左移5位）
g_out = ((rgb332 & 0x38) << 2).astype(np.uint8)  # 3bit -> 8bit（左移2位）
b_out = ((rgb332 & 0xC0)).astype(np.uint8)       # 2bit -> 8bit（保持高位）

# 合并为 RGB
rgb_out = cv2.merge([r_out, g_out, b_out])
# 保存为图片
cv2.imwrite("rgb332_restored.jpg", rgb_out)
