import React from 'react';
import { createRoot } from 'react-dom/client';
import { Provider } from 'react-redux';
import { DndProvider } from 'react-dnd';
import { TouchBackend } from 'react-dnd-touch-backend';
import { store } from './store';
import App from './App';
import './index.scss';
import { ItemNotificationsProvider } from './components/utils/ItemNotifications';
import { isEnvBrowser } from './utils/misc';

const root = document.getElementById('root');

if (isEnvBrowser()) {
  root!.style.backgroundSize = 'cover';
  root!.style.backgroundRepeat = 'no-repeat';
  root!.style.backgroundPosition = 'center';
}

document.documentElement.style.setProperty(
  '--grunge-texture-url',
  'url("nui://ox_inventory/web/images/dark-grunge-texture.jpg")'
);

createRoot(root!).render(
  <React.StrictMode>
    <Provider store={store}>
      <DndProvider
        backend={TouchBackend}
        options={{
          enableMouseEvents: true,
          getDropTargetElementsAtPoint: (x: number, y: number, dropTargets: HTMLElement[]) => {
            const elementsAtPoint = document.elementsFromPoint(x, y);
            return dropTargets.filter((target: HTMLElement) => elementsAtPoint.includes(target));
          },
        }}
      >
        <ItemNotificationsProvider>
          <App />
        </ItemNotificationsProvider>
      </DndProvider>
    </Provider>
  </React.StrictMode>
);
