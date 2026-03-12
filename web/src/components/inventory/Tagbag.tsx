import React, { useState, useEffect } from 'react';
import { fetchNui } from '../../utils/fetchNui';
import useNuiEvent from '../../hooks/useNuiEvent';
import TagDetailModal from './TagDetailModal';
import './TagBag.css';

interface TagMetadata {
  victim_cid: string;
  victim_name: string;
  victim_gang: string;
  victim_rank: number;
  victim_tags_collected: number;
  victim_kills: number;
  killer_cid?: string;
  killer_name?: string;
  killer_gang: string;
  timestamp: number;
  zone_id: string;
  weapon_used?: string;
  distance?: number;
  headshot?: boolean;
  is_personal: boolean;
  description: string;
}

interface DogTag {
  id: string;
  slot: number;
  metadata: TagMetadata;
  secured: boolean;
}

interface TagBagData {
  unsecuredTags: DogTag[];
  securedTags: DogTag[];
  personalTag: DogTag | null;
}

type TabType = 'bag' | 'bank';

const TagBag: React.FC = () => {
  const [isOpen, setIsOpen] = useState(false);
  const [activeTab, setActiveTab] = useState<TabType>('bag');
  const [tagData, setTagData] = useState<TagBagData>({
    unsecuredTags: [],
    securedTags: [],
    personalTag: null,
  });
  const [selectedTag, setSelectedTag] = useState<DogTag | null>(null);
  const [debugMode] = useState<boolean>(false);

  // Listen for tag bag open/close events
  useNuiEvent<TagBagData>('openTagBag', (data) => {
    if (debugMode) {
      console.log('[Tag Bag] Opening with data:', data);
    }
    setTagData(data);
    setIsOpen(true);
    setActiveTab('bag'); // Always start on the bag tab
  });

  useNuiEvent('closeTagBag', () => {
    if (debugMode) {
      console.log('[Tag Bag] Closing');
    }
    setIsOpen(false);
    setSelectedTag(null);
  });

  // Listen for tag updates
  useNuiEvent<TagBagData>('updateTagBagData', (data) => {
    if (debugMode) {
      console.log('[Tag Bag] Data updated:', data);
    }
    setTagData(data);
  });

  // Handle escape key to close
  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape' && isOpen) {
        handleClose();
      }
    };

    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [isOpen]);

  const handleClose = async () => {
    setIsOpen(false);
    setSelectedTag(null);
    
    try {
      await fetchNui('gangwar:closeTagBag', {});
    } catch (error) {
      if (debugMode) {
        console.error('[Tag Bag] Failed to notify close:', error);
      }
    }
  };

  const handleTagClick = (tag: DogTag) => {
    if (debugMode) {
      console.log('[Tag Bag] Tag clicked:', tag);
    }
    setSelectedTag(tag);
  };

  const handleSecureTag = async (tagId: string) => {
    if (debugMode) {
      console.log('[Tag Bag] Securing tag:', tagId);
    }
    
    try {
      await fetchNui('gangwar:secureTag', { tagId });
      setSelectedTag(null);
    } catch (error) {
      if (debugMode) {
        console.error('[Tag Bag] Failed to secure tag:', error);
      }
    }
  };

  const handleDepositTag = async (tagId: string) => {
    if (debugMode) {
      console.log('[Tag Bag] Depositing tag:', tagId);
    }
    
    try {
      await fetchNui('gangwar:depositTag', { tagId });
      setSelectedTag(null);
    } catch (error) {
      if (debugMode) {
        console.error('[Tag Bag] Failed to deposit tag:', error);
      }
    }
  };

  const handleUnsecureTag = async (tagId: string) => {
    if (debugMode) {
      console.log('[Tag Bag] Unsecuring tag:', tagId);
    }
    
    try {
      await fetchNui('gangwar:unsecureTag', { tagId });
      setSelectedTag(null);
    } catch (error) {
      if (debugMode) {
        console.error('[Tag Bag] Failed to unsecure tag:', error);
      }
    }
  };

  if (!isOpen) return null;

  const currentTags = activeTab === 'bag' ? tagData.unsecuredTags : tagData.securedTags;

  return (
    <div className="tag-bag-overlay">
      <div className="tag-bag-container">
        {/* Header */}
        <div className="tag-bag-header">
          <div className="header-title">
            <span className="title-icon">🎒</span>
            <h2>DOG TAG MANAGEMENT</h2>
          </div>
          <button className="close-btn" onClick={handleClose}>
            ✕
          </button>
        </div>

        {/* Tab Navigation */}
        <div className="tab-navigation">
          <button
            className={`tab-btn ${activeTab === 'bag' ? 'active' : ''}`}
            onClick={() => setActiveTab('bag')}
          >
            <div className="tab-content">
              <span className="tab-label">TAG BAG</span>
              <span className="tab-count">{tagData.unsecuredTags.length} Unsecured</span>
            </div>
          </button>
          <button
            className={`tab-btn ${activeTab === 'bank' ? 'active' : ''}`}
            onClick={() => setActiveTab('bank')}
          >
            <div className="tab-content">
              <span className="tab-label">TAG BANK</span>
              <span className="tab-count">{tagData.securedTags.length} Secured</span>
            </div>
          </button>
        </div>

        {/* Info Banner */}
        <div className="info-banner">
          {activeTab === 'bag' ? (
            <>
              <span className="info-icon">⚠️</span>
              <span className="info-text">
                Unsecured tags can be stolen if you're killed. Secure them in the bank!
              </span>
            </>
          ) : (
            <>
              <span className="info-icon">🔒</span>
              <span className="info-text">
                Secured tags are safe from theft. Deposit them for gang points!
              </span>
            </>
          )}
        </div>

        {/* Tag Grid */}
        <div className="tag-grid-container">
          {currentTags.length === 0 ? (
            <div className="empty-state">
              <div className="empty-icon">
                {activeTab === 'bag' ? '🎒' : '🏦'}
              </div>
              <p className="empty-title">
                {activeTab === 'bag' ? 'No Unsecured Tags' : 'No Secured Tags'}
              </p>
              <p className="empty-subtitle">
                {activeTab === 'bag'
                  ? 'Kill rival gang members to collect their dog tags'
                  : 'Move tags from your bag to the bank to secure them'}
              </p>
            </div>
          ) : (
            <div className="tag-grid">
              {currentTags.map((tag) => (
                <div
                  key={tag.id}
                  className={`tag-card ${tag.metadata.is_personal ? 'personal' : 'rival'}`}
                  onClick={() => handleTagClick(tag)}
                >
                  <div className="tag-card-header">
                    <span className="tag-type-icon">
                      {tag.metadata.is_personal ? '🏷️' : '☠️'}
                    </span>
                    <span className="tag-type-label">
                      {tag.metadata.is_personal ? 'PERSONAL' : 'RIVAL'}
                    </span>
                  </div>
                  
                  <div className="tag-card-body">
                    <div className="victim-name">{tag.metadata.victim_name}</div>
                    <div className="victim-gang">{tag.metadata.victim_gang}</div>
                    
                    <div className="tag-stats-mini">
                      <div className="stat">
                        <span className="stat-label">Rank</span>
                        <span className="stat-value">{tag.metadata.victim_rank}</span>
                      </div>
                      <div className="stat">
                        <span className="stat-label">Tags</span>
                        <span className="stat-value">{tag.metadata.victim_tags_collected}</span>
                      </div>
                      <div className="stat">
                        <span className="stat-label">Kills</span>
                        <span className="stat-value">{tag.metadata.victim_kills}</span>
                      </div>
                    </div>

                    {tag.metadata.headshot && (
                      <div className="headshot-badge">💀 HEADSHOT</div>
                    )}
                  </div>

                  <div className="tag-card-footer">
                    <span className="view-details">Click to view details</span>
                  </div>
                </div>
              ))}
            </div>
          )}
        </div>

        {/* Footer Stats */}
        <div className="tag-bag-footer">
          <div className="footer-stat">
            <span className="footer-label">Total Tags:</span>
            <span className="footer-value">
              {tagData.unsecuredTags.length + tagData.securedTags.length}
            </span>
          </div>
          <div className="footer-stat">
            <span className="footer-label">Unsecured:</span>
            <span className="footer-value danger">{tagData.unsecuredTags.length}</span>
          </div>
          <div className="footer-stat">
            <span className="footer-label">Secured:</span>
            <span className="footer-value success">{tagData.securedTags.length}</span>
          </div>
        </div>
      </div>

      {/* Tag Detail Modal */}
      {selectedTag && (
        <TagDetailModal
          tag={selectedTag}
          isSecured={activeTab === 'bank'}
          onClose={() => setSelectedTag(null)}
          onSecure={handleSecureTag}
          onDeposit={handleDepositTag}
          onUnsecure={handleUnsecureTag}
        />
      )}
    </div>
  );
};

export default TagBag;
