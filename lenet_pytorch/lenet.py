import torch
import torch.nn as nn
import torchvision
import torchvision.transforms as transforms

batch_size = 64
num_classes = 10
learning_rate = 0.0001
num_epochs = 10

device = torch.device('cuda' if torch.cuda.is_available() else 'cpu')

train_dataset = torchvision.datasets.MNIST(root='./data',train=True,
                                           transform=transforms.Compose([
                                               transforms.Resize((32,32)),
                                               transforms.ToTensor(),
                                           ]),download=True)
test_dataset = torchvision.datasets.MNIST(root='./data',train=False,
                                           transform=transforms.Compose([
                                               transforms.Resize((32,32)),
                                               transforms.ToTensor(),
                                           ]),download=True)
train_loader = torch.utils.data.DataLoader(dataset=train_dataset,
                                           batch_size=batch_size,
                                           shuffle=False)
test_loader = torch.utils.data.DataLoader(dataset=test_dataset,
                                          batch_size=batch_size,
                                          shuffle=False)

class LeNet5(nn.Module):
    def __init__(self,num_classes):
        super().__init__()
        self.conv1 = nn.Conv2d(1,6,kernel_size=5,stride=1,padding=0)
        self.relu1 = nn.ReLU()
        self.pool1 = nn.MaxPool2d(2,2)
        self.conv2 = nn.Conv2d(6,16,kernel_size=5,stride=1,padding=0)
        self.relu2 = nn.ReLU()
        self.pool2 = nn.MaxPool2d(2,2)
        self.fc = nn.Linear(400,120)
        self.relu3 = nn.ReLU()
        self.fc1 = nn.Linear(120,84)
        self.relu4 = nn.ReLU()
        self.fc2 = nn.Linear(84, num_classes)
    def forward(self,x):
        out = self.conv1(x)
        out = self.relu1(out)
        out = self.pool1(out)
        out = self.conv2(out)
        out = self.relu2(out)
        out = self.pool2(out)
        out = out.view(out.size(0), -1)
        out = self.fc(out)
        out = self.relu3(out)
        out = self.fc1(out)
        out = self.relu4(out)
        out = self.fc2(out)
        return out


model = LeNet5(num_classes).to(device)
criterion = nn.CrossEntropyLoss()
optimizer = torch.optim.Adam(model.parameters(),lr=learning_rate)
total_step = len(train_loader)

if __name__ == '__main__':
    print("training....")
    for epoch in range(num_epochs):
        for i,(images,labels) in enumerate(train_loader):
            images = images.to(device)
            labels = labels.to(device)

            outputs = model(images)
            loss = criterion(outputs,labels)

            optimizer.zero_grad()
            loss.backward()
            optimizer.step()

            if (i+1)%400 == 0:
                print('Epoch [{}/{}],Step [{}/{}],Loss:{:.4f}'.format(epoch+1,num_epochs,i+1,total_step,loss.item()))

    torch.save(model.state_dict(),"lenet5_m.pth")
    print("model have been save")

    with torch.no_grad():
        correct = 0
        total = 0
        for images,labels in test_loader:
            images = images.to(device)
            labels = labels.to(device)
            outputs = model(images)
            _,predicted = torch.max(outputs.data,1)
            total += labels.size(0)
            correct += (predicted == labels).sum().item()

    print("Accuracy of the notebook on the 10000 test images: {:.2f} %".format(100*correct/total))













