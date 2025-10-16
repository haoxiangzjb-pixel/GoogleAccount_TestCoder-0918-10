from PIL import Image, ImageDraw

# Create a simple colored image
img = Image.new('RGB', (300, 300), color='red')
draw = ImageDraw.Draw(img)
draw.rectangle([50, 50, 250, 250], fill='blue')
draw.ellipse([100, 100, 200, 200], fill='yellow')

# Save the image
img.save('/workspace/sample_image.png')
print("Sample image created successfully!")