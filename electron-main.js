const { app, BrowserWindow, Menu, nativeImage } = require('electron');
const path = require('path');

const appIcon = nativeImage.createFromPath(path.join(__dirname, 'build/icon.png'));

function createWindow() {
  const win = new BrowserWindow({
    width: 1280,
    height: 900,
    minWidth: 900,
    minHeight: 700,
    backgroundColor: '#060615',
    title: 'Trò Chơi Bài Ma Thuật',
    icon: appIcon,
    autoHideMenuBar: true,
    webPreferences: {
      contextIsolation: true,
      nodeIntegration: false,
    },
  });

  win.setIcon(appIcon);
  win.once('ready-to-show', () => win.setIcon(appIcon));
  Menu.setApplicationMenu(null);
  win.loadFile(path.join(__dirname, 'index.html'));
}

app.whenReady().then(() => {
  createWindow();
  app.on('activate', () => {
    if (BrowserWindow.getAllWindows().length === 0) createWindow();
  });
});

app.on('window-all-closed', () => {
  if (process.platform !== 'darwin') app.quit();
});
