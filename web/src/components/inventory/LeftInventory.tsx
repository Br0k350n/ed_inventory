import InventoryGrid from './InventoryGrid';
import { useAppSelector } from '../../store';
import { selectLeftInventory } from '../../store/inventory';

const LeftInventory: React.FC = () => {
  const leftInventory = useAppSelector(selectLeftInventory);

  return (
    <div className="left-inventory-panel">
      <InventoryGrid inventory={leftInventory} side="left" />
    </div>
  );
};

export default LeftInventory;
