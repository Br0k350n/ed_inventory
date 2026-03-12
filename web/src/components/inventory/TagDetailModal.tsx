import React from 'react';
import './TagDetailModal.css';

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

interface TagDetailModalProps {
  tag: DogTag;
  isSecured: boolean;
  onClose: () => void;
  onSecure: (tagId: string) => void;
  onDeposit: (tagId: string) => void;
  onUnsecure: (tagId: string) => void;
}

const TagDetailModal: React.FC<TagDetailModalProps> = ({
  tag,
  isSecured,
  onClose,
  onSecure,
  onDeposit,
  onUnsecure,
}) => {
  const { metadata } = tag;

  const formatDate = (timestamp: number) => {
    const date = new Date(timestamp * 1000);
    return date.toLocaleString('en-US', {
      month: 'short',
      day: 'numeric',
      year: 'numeric',
      hour: '2-digit',
      minute: '2-digit',
    });
  };

  const getThreatLevel = () => {
    const totalStats = metadata.victim_tags_collected + metadata.victim_kills;
    if (totalStats > 100) return { label: 'EXTREME', color: '#ff0000' };
    if (totalStats > 50) return { label: 'HIGH', color: '#ff6600' };
    if (totalStats > 20) return { label: 'MEDIUM', color: '#ffaa00' };
    return { label: 'LOW', color: '#00ff00' };
  };

  const threatLevel = getThreatLevel();

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="tag-detail-modal" onClick={(e) => e.stopPropagation()}>
        {/* Header */}
        <div className={`modal-header ${metadata.is_personal ? 'personal' : 'rival'}`}>
          <div className="header-content">
            <span className="header-icon">
              {metadata.is_personal ? '🏷️' : '☠️'}
            </span>
            <div className="header-text">
              <h3>{metadata.is_personal ? 'PERSONAL DOG TAG' : 'RIVAL DOG TAG'}</h3>
              <p className="header-subtitle">
                {metadata.is_personal
                  ? 'Your personal identification tag'
                  : 'Collected from a rival gang member'}
              </p>
            </div>
          </div>
          <button className="modal-close-btn" onClick={onClose}>
            ✕
          </button>
        </div>

        {/* Body */}
        <div className="modal-body">
          {/* Victim Information Section */}
          <div className="info-section">
            <div className="section-header">
              <span className="section-icon">📋</span>
              <h4>VICTIM INFORMATION</h4>
            </div>
            <div className="info-grid">
              <div className="info-item">
                <span className="info-label">Name:</span>
                <span className="info-value">{metadata.victim_name}</span>
              </div>
              <div className="info-item">
                <span className="info-label">Gang:</span>
                <span className="info-value gang-badge">{metadata.victim_gang}</span>
              </div>
              <div className="info-item">
                <span className="info-label">Rank:</span>
                <span className="info-value">Level {metadata.victim_rank}</span>
              </div>
            </div>
          </div>

          {/* Combat Statistics Section */}
          <div className="info-section">
            <div className="section-header">
              <span className="section-icon">⚔️</span>
              <h4>COMBAT STATISTICS</h4>
            </div>
            <div className="stats-grid">
              <div className="stat-box">
                <div className="stat-icon">🏷️</div>
                <div className="stat-content">
                  <span className="stat-label">Tags Collected</span>
                  <span className="stat-number">{metadata.victim_tags_collected}</span>
                </div>
              </div>
              <div className="stat-box">
                <div className="stat-icon">💀</div>
                <div className="stat-content">
                  <span className="stat-label">Total Kills</span>
                  <span className="stat-number">{metadata.victim_kills}</span>
                </div>
              </div>
              <div className="stat-box">
                <div className="stat-icon">⚠️</div>
                <div className="stat-content">
                  <span className="stat-label">Threat Level</span>
                  <span className="stat-number" style={{ color: threatLevel.color }}>
                    {threatLevel.label}
                  </span>
                </div>
              </div>
            </div>
          </div>

          {/* Elimination Details Section (only for rival tags) */}
          {!metadata.is_personal && (
            <div className="info-section">
              <div className="section-header">
                <span className="section-icon">🎯</span>
                <h4>ELIMINATION DETAILS</h4>
              </div>
              <div className="info-grid">
                <div className="info-item">
                  <span className="info-label">Killer Gang:</span>
                  <span className="info-value">{metadata.killer_gang}</span>
                </div>
                <div className="info-item">
                  <span className="info-label">Location:</span>
                  <span className="info-value">{metadata.zone_id}</span>
                </div>
                <div className="info-item">
                  <span className="info-label">Time:</span>
                  <span className="info-value">{formatDate(metadata.timestamp)}</span>
                </div>
                {metadata.weapon_used && (
                  <div className="info-item">
                    <span className="info-label">Weapon:</span>
                    <span className="info-value">{metadata.weapon_used}</span>
                  </div>
                )}
                {metadata.distance !== undefined && (
                  <div className="info-item">
                    <span className="info-label">Distance:</span>
                    <span className="info-value">{metadata.distance.toFixed(1)}m</span>
                  </div>
                )}
                {metadata.headshot && (
                  <div className="info-item full-width">
                    <div className="headshot-highlight">
                      <span className="headshot-icon">💀</span>
                      <span className="headshot-text">HEADSHOT ELIMINATION</span>
                    </div>
                  </div>
                )}
              </div>
            </div>
          )}

          {/* Warning for Personal Tags */}
          {metadata.is_personal && (
            <div className="warning-box">
              <span className="warning-icon">⚠️</span>
              <div className="warning-text">
                <strong>DO NOT LOSE THIS TAG!</strong>
                <p>This is your personal identification. If you lose it, you'll need to reclaim it.</p>
              </div>
            </div>
          )}
        </div>

        {/* Footer Actions */}
        <div className="modal-footer">
          {!metadata.is_personal && (
            <>
              {!isSecured ? (
                <>
                  <button
                    className="action-btn secure-btn"
                    onClick={() => onSecure(tag.id)}
                  >
                    <div className="btn-content">
                      <span className="btn-label">Secure Tag</span>
                      <small>Move to bank (safe from theft)</small>
                    </div>
                  </button>
                  <button
                    className="action-btn deposit-btn"
                    onClick={() => onDeposit(tag.id)}
                  >
                    <div className="btn-content">
                      <span className="btn-label">Deposit Tag</span>
                      <small>Exchange for gang points</small>
                    </div>
                  </button>
                </>
              ) : (
                <>
                  <button
                    className="action-btn unsecure-btn"
                    onClick={() => onUnsecure(tag.id)}
                  >
                    <div className="btn-content">
                      <span className="btn-label">Unsecure Tag</span>
                      <small>Move back to bag</small>
                    </div>
                  </button>
                  <button
                    className="action-btn deposit-btn"
                    onClick={() => onDeposit(tag.id)}
                  >
                    <div className="btn-content">
                      <span className="btn-label">Deposit Tag</span>
                      <small>Exchange for gang points</small>
                    </div>
                  </button>
                </>
              )}
            </>
          )}
          
          <button className="action-btn close-btn-footer" onClick={onClose}>
            Close
          </button>
        </div>
      </div>
    </div>
  );
};

export default TagDetailModal;