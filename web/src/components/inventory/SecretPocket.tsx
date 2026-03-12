import InventorySlot from './InventorySlot';
import { useAppSelector } from '../../store';
import { selectLeftInventory, selectSecretInventory } from '../../store/inventory';

const SecretPocket: React.FC = () => {
  const leftInventory = useAppSelector(selectLeftInventory);
  const secretInventory = useAppSelector(selectSecretInventory);
  const isSecretPocketInventory =
    secretInventory.type === 'secretpocket' || secretInventory.id?.startsWith('secretpocket:');

  if (leftInventory.type !== 'player' || !isSecretPocketInventory) {
    return null;
  }

  const secretSlot = secretInventory.items[0] ?? { slot: 1 };

  return (
    <div className="secret-pocket-wrapper">
      <div className="secret-pocket-card">
        <div className="secret-pocket-container">
          <InventorySlot
            key={`${secretInventory.type}-${secretInventory.id}-${secretSlot.slot}`}
            item={secretSlot}
            inventoryType={secretInventory.type}
            inventoryGroups={secretInventory.groups}
            inventoryId={secretInventory.id}
          />
        </div>
      </div>
    </div>
  );
};

export default SecretPocket;
