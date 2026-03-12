import React, { useState, useEffect, useMemo } from 'react';
import { fetchNui } from '../../utils/fetchNui';
import useNuiEvent from '../../hooks/useNuiEvent';
import { isEnvBrowser, isEnvFiveM } from '../../utils/misc';
var dogtagAsset = "nui://ox_inventory/web/images/dogtag.png";


interface GangFooterConfig {
  showFooter: boolean;
  adminOnlyMode: boolean;
  isAdmin: boolean;
  isGangMember: boolean;
  gangName?: string;
}

interface PersonalTag {
  victim_name: string;
  victim_gang: string;
  victim_rank: number;
  victim_tags_collected: number;
  victim_kills?: number;
  is_personal: boolean;
}

const normalizePersonalTag = (raw: unknown): PersonalTag | null => {
  if (!raw || typeof raw !== 'object') return null;

  const tag = raw as Record<string, unknown>;
  const metadata = (tag.metadata && typeof tag.metadata === 'object' ? tag.metadata : tag) as Record<string, unknown>;

  const victimName = metadata.victim_name ?? metadata.name;
  const victimGang = metadata.victim_gang ?? metadata.gang;

  if (!victimName || !victimGang) return null;

  return {
    victim_name: String(victimName),
    victim_gang: String(victimGang),
    victim_rank: Number(metadata.victim_rank ?? metadata.rank ?? 0),
    victim_tags_collected: Number(metadata.victim_tags_collected ?? metadata.tags_collected ?? 0),
    victim_kills: metadata.victim_kills !== undefined ? Number(metadata.victim_kills) : undefined,
    is_personal: Boolean(metadata.is_personal ?? true),
  };
};

const normalizeGangName = (gangName?: string | null) => {
  if (typeof gangName !== 'string') return '';
  return gangName.trim().toLowerCase();
};

const GangFooter: React.FC = () => {
  // Enable local mode automatically in a normal browser (Vite dev), but disable it in FiveM NUI.
  const localMode = isEnvBrowser() && !isEnvFiveM();
  if (localMode === true) {
    dogtagAsset = "./images/dogtag.png";
  }
  // ======================================
  // DUMMY PLAYER: Used when localMode is true for testing
  // ======================================
  const dummyPlayer: PersonalTag = {
    victim_name: "John Doe",
    victim_gang: "BALLAS",
    victim_rank: 15,
    victim_tags_collected: 42,
    victim_kills: 17,
    is_personal: true
  };
  
  const [config, setConfig] = useState<GangFooterConfig>({
    showFooter: false,
    adminOnlyMode: false,
    isAdmin: false,
    isGangMember: false,
    gangName: undefined,
  });
  const [personalTag, setPersonalTag] = useState<PersonalTag | null>(null);
  const [debugMode] = useState<boolean>(false);
  const [tooltipPos, setTooltipPos] = useState({ x: 0, y: 0 });
  const [showTooltip, setShowTooltip] = useState(false);

  // Listen for config updates from the Lua client side
  useNuiEvent<GangFooterConfig>('setGangFooterConfig', (data) => {
    if (debugMode) {
      console.log('[Gang Footer] Config received:', data);
    }
    setConfig(data);
  });

  // Listen for personal tag updates
  useNuiEvent<unknown>('setPersonalTag', (data) => {
    if (debugMode) {
      console.log('[Gang Footer] Personal tag received:', data);
    }
    setPersonalTag(normalizePersonalTag(data));
  });

  // Request config and personal tag when component mounts
  useEffect(() => {
    fetchNui('og-gangwar:requestGangFooterConfig').catch(() => {
      if (debugMode) {
        console.log('[Gang Footer] Failed to request config');
      }
    });

    fetchNui('og-gangwar:requestPersonalTag').catch(() => {
      if (debugMode) {
        console.log('[Gang Footer] Failed to request personal tag');
      }
    });
  }, [debugMode]);

  const displayTag = useMemo(() => (localMode ? dummyPlayer : personalTag), [localMode, personalTag]);

  // LOCAL MODE BYPASS: If localMode is true, always show footer
  if (localMode) {
    if (debugMode) {
      console.log('[Gang Footer] LOCAL MODE ENABLED - Bypassing all checks');
    }
    // Continue to render (skip the normal check)
  } else {
    // Normal mode - check config
    const normalizedGangName = normalizeGangName(config.gangName);
    const isNoneGang = normalizedGangName === 'none';
    const shouldShowForGangMember = config.isGangMember && !isNoneGang;

    if (!config.showFooter && !shouldShowForGangMember) {
      return null;
    }
  }

  const handleViewRankings = async () => {
    if (debugMode) {
      console.log('[Gang Footer] View rankings clicked');
    }
    
    try {
      await fetchNui('ox_inventory:closeInventory', {});
      await new Promise(resolve => setTimeout(resolve, 100));
      await fetchNui('gangwar:viewRankings', {});
      
      if (debugMode) {
        console.log('[Gang Footer] View rankings triggered successfully');
      }
    } catch (error) {
      if (debugMode) {
        console.error('[Gang Footer] Failed to trigger viewRankings:', error);
      }
    }
  };

  const handleOpenTagBag = async () => {
    
    try {
      await fetchNui('ox_inventory:closeInventory', {});
      
      console.log('[Gang Footer] Step 2: Waiting 100ms...');
      await new Promise(resolve => setTimeout(resolve, 100));
      
      const response = await fetchNui('gangwar:openTagBag', {});
      
    } catch (error) {

      console.error('[Gang Footer] Error details:', error);
    }
  };

  // Handle mouse move to update tooltip position
  const handleMouseMove = (e: React.MouseEvent) => {
    setTooltipPos({ x: e.clientX, y: e.clientY });
  };

  const handleMouseEnter = () => {
    setShowTooltip(true);
  };

  const handleMouseLeave = () => {
    setShowTooltip(false);
  };

  const handleInspectPersonalTag = async () => {
    if (!displayTag) return;

    try {
      await fetchNui('gangwar:inspectPersonalTag', {
        tag: displayTag,
      });
    } catch (error) {
      if (debugMode) {
        console.error('[Gang Footer] Failed to inspect personal tag:', error);
      }
    }
  };

  const tagName = String(displayTag?.victim_name || 'UNASSIGNED').toUpperCase().slice(0, 18);
  const tagGang = String(displayTag?.victim_gang || 'NONE').toUpperCase().slice(0, 16);

  return (
    <div className="gang-dominance-footer">
      <div className="dominance-header">
        GANG DOMINANCE
        {localMode && (
          <span className="dominance-mode-label local-mode-label">
            (LOCAL MODE)
          </span>
        )}
        {config.adminOnlyMode && config.isAdmin && !localMode && (
          <span className="dominance-mode-label">
            (Admin View)
          </span>
        )}
      </div>
      <div className="dominance-body">
        <div className="active-tag-section">
          <span className="label">ACTIVE DOG TAG</span>
          <div className={`tag-slot-visual ${displayTag ? 'has-tag' : 'empty'}`}>
            {displayTag ? (
              <div 
                className="personal-tag-container"
                onMouseMove={handleMouseMove}
                onMouseEnter={handleMouseEnter}
                onMouseLeave={handleMouseLeave}
              >
                <div
                  role="img"
                  aria-label="Dog Tag"
                  className="dogtag-image"
                  style={{ backgroundImage: `url(${dogtagAsset})` }}
                  onClick={handleInspectPersonalTag}
                >
                  <span className="dogtag-text dogtag-name">{tagName}</span>
                  <span className="dogtag-text dogtag-gang">{tagGang}</span>
                </div>
              </div>
            ) : (
              <div 
                className="personal-tag-container empty"
                onMouseMove={handleMouseMove}
                onMouseEnter={handleMouseEnter}
                onMouseLeave={handleMouseLeave}
              >
              </div>
            )}
          </div>
        </div>
        <div className="dominance-actions">
          <button 
            className="gold-btn" 
            onClick={handleViewRankings}
          >
            <span>TAG DOMINANCE</span>
            <small>View Global Rankings</small>
          </button>
          <button 
            className="gold-btn" 
            onClick={handleOpenTagBag}
          >
            <span>TAG BAG</span>
            <small>Stored Rival Tags</small>
          </button>
        </div>
      </div>

      {/* Cursor-following tooltip */}
      {showTooltip && displayTag && (
        <div 
          className="dogtag-tooltip cursor-tooltip"
          style={{
            left: `${tooltipPos.x + 15}px`,
            top: `${tooltipPos.y + 15}px`,
          }}
        >
          <div className="tooltip-name">{displayTag.victim_name}</div>
          <div className="tooltip-gang">{displayTag.victim_gang}</div>
        </div>
      )}

      {showTooltip && !displayTag && (
        <div 
          className="dogtag-tooltip cursor-tooltip"
          style={{
            left: `${tooltipPos.x + 15}px`,
            top: `${tooltipPos.y + 15}px`,
          }}
        >
          <div className="tooltip-name">No Active Tag</div>
        </div>
      )}
    </div>
  );
};

export default GangFooter;
