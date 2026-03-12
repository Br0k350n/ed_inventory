import React, { useEffect, useMemo, useRef, useState } from 'react';
import { Inventory } from '../../typings';
import WeightBar from '../utils/WeightBar';
import InventorySlot from './InventorySlot';
import { getTotalWeight } from '../../helpers';
import { useAppSelector } from '../../store';
import { useIntersection } from '../../hooks/useIntersection';
import { fetchNui } from '../../utils/fetchNui';
import { HOTBAR_SLOT_COUNT, HOTBAR_VISIBLE_SLOTS } from '../../config/inventory';

const PAGE_SIZE = 30;
const HOTBAR_SECOND_PAGE_START = HOTBAR_SLOT_COUNT - HOTBAR_VISIBLE_SLOTS;

const InventoryGrid: React.FC<{ inventory: Inventory; side: 'left' | 'right' }> = ({ inventory, side }) => {
  const weight = useMemo(
    () =>
      inventory.maxWeight !== undefined
        ? Math.floor(getTotalWeight(inventory.items) * 1000) / 1000
        : 0,
    [inventory.maxWeight, inventory.items]
  );

  const [page, setPage] = useState(0);
  const containerRef = useRef(null);
  const { ref, entry } = useIntersection({ threshold: 0.5 });
  const isBusy = useAppSelector((state) => state.inventory.isBusy);
  const playerInventoryId = useAppSelector((state) => state.inventory.leftInventory.id);
  const isPlayerInventory = inventory.type === 'player';
  const isRivalPlayerInventory =
    side === 'right' && inventory.type === 'otherplayer' && inventory.id !== playerInventoryId && inventory.isGangMember === true;
  const [showSecondHotbarPage, setShowSecondHotbarPage] = useState(false);

  const handleOpenRivalTagBag = async () => {
    if (!isRivalPlayerInventory) return;

    const targetServerId = Number(inventory.id);

    if (!Number.isFinite(targetServerId)) return;

    await fetchNui('gangwar:openTagSack', { targetServerId }).catch(() => {
      // Silent fail when og-gangwar is not present or callback errors.
    });
  };

  useEffect(() => {
    if (entry && entry.isIntersecting) {
      setPage((prev) => ++prev);
    }
  }, [entry]);

  // For player inventories, separate hotbar and main inventory.
  const allHotbarItems = isPlayerInventory ? inventory.items.slice(0, HOTBAR_SLOT_COUNT) : [];
  const hasHotbarOverflow = allHotbarItems.length > HOTBAR_VISIBLE_SLOTS;
  const hotbarStartIndex = hasHotbarOverflow && showSecondHotbarPage ? HOTBAR_SECOND_PAGE_START : 0;
  const hotbarItems = allHotbarItems.slice(hotbarStartIndex, hotbarStartIndex + HOTBAR_VISIBLE_SLOTS);
  const mainInventoryItems = isPlayerInventory ? inventory.items.slice(HOTBAR_SLOT_COUNT) : inventory.items;

  return (
    <div 
      className={`inventory-grid-wrapper ${side}-inventory`} 
      style={{ pointerEvents: isBusy ? 'none' : 'auto' }}
    >
      {/* Header wrapper - NO width: 100% to avoid blocking slots */}
      <div style={{ pointerEvents: 'none' }}>
        <div className="inventory-grid-header-wrapper" style={{ pointerEvents: 'auto' }}>
          {isPlayerInventory ? (
            <div className="inventory-grid-title">
              <h1>Inventory</h1>
              <p>{inventory.label}</p>
            </div>
          ) : (
            <div className="inventory-grid-title">
              <h1>{inventory.type.charAt(0).toUpperCase() + inventory.type.slice(1)}</h1>
              <p>{inventory.label}</p>
            </div>
          )}
          {inventory.maxWeight && (
            <div className="weight-info">
              <p>
                {weight / 1000}/{inventory.maxWeight / 1000}kg
              </p>
              <WeightBar percent={inventory.maxWeight ? (weight / 1000 / inventory.maxWeight) * 100 : 0} />
            </div>
          )}

          {isRivalPlayerInventory && (
            <button
              type="button"
              className="rival-tagbag-button"
              onClick={handleOpenRivalTagBag}
              title="Open rival tag bag"
              aria-label="Open rival tag bag"
            >
              <img src="nui://ox_inventory/web/images/gang_dogtag.png" alt="Dogtag" />
            </button>
          )}
        </div>
      </div>
        
      {/* Main Inventory */}
      {isPlayerInventory && <div className="section-label">Pockets</div>}
      <div className={`inventory-grid-container ${!isPlayerInventory ? 'non-player-inventory-grid' : ''}`} ref={containerRef}>
        {mainInventoryItems.slice(0, (page + 1) * PAGE_SIZE).map((item, index) => (
          <InventorySlot
            key={`${inventory.type}-${inventory.id}-${item.slot}`}
            item={item}
            ref={index === (page + 1) * PAGE_SIZE - 1 ? ref : null}
            inventoryType={inventory.type}
            inventoryGroups={inventory.groups}
            inventoryId={inventory.id}
          />
        ))}
      </div>

      {/* Hotbar Section - Only for player inventories */}
      {isPlayerInventory && <div className="section-label">Hotbar</div>}
      {isPlayerInventory && (
        <div className="hotbar-section">
          {hasHotbarOverflow && (
            <button
              type="button"
              className="hotbar-page-toggle"
              onClick={() => setShowSecondHotbarPage((prev) => !prev)}
            >
              {showSecondHotbarPage ? '←' : '→'}
            </button>
          )}
          <div className="hotbar-slots">
            {hotbarItems.map((item) => (
              <InventorySlot
                key={`${inventory.type}-${inventory.id}-${item.slot}`}
                item={item}
                inventoryType={inventory.type}
                inventoryGroups={inventory.groups}
                inventoryId={inventory.id}
              />
            ))}
          </div>
        </div>
      )}
    </div>
  );
};

export default InventoryGrid;
