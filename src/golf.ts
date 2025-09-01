/**
 * Golf scoring utilities for handicap calculations and scorecard formatting
 * This module provides comprehensive golf scoring functionality for tracking player performance.
 */

export interface HoleInfo {
  par: number;
  handicap: number;
  score?: number;
}

export interface ScorecardLine {
  holeNumber: number;
  par: number;
  handicap: number;
  score: number;
  strokeIndex: number;
  netScore: number;
}

/**
 * Computes the stroke index for a specific hole based on player handicap
 * @param holePar - Par value for the hole (3, 4, or 5)
 * @param holeHcp - Hole handicap rating (1-18, where 1 is hardest)
 * @param playerHcp - Player's course handicap
 * @returns Number of strokes the player receives on this hole
 */
export function computeStrokeIndex(
  holePar: number, 
  holeHcp: number, 
  playerHcp: number
): number {
  // Validate inputs
  if (holePar < 3 || holePar > 5) {
    throw new Error('Hole par must be between 3 and 5');
  }
  if (holeHcp < 1 || holeHcp > 18) {
    throw new Error('Hole handicap must be between 1 and 18');
  }
  if (playerHcp < 0) {
    throw new Error('Player handicap cannot be negative');
  }

  // Calculate strokes given based on handicap system
  const strokesGiven = Math.floor(playerHcp / 18);
  const extraStrokes = playerHcp % 18;
  
  // Player gets extra stroke if hole handicap is within the remainder
  const extraStroke = holeHcp <= extraStrokes ? 1 : 0;
  
  return strokesGiven + extraStroke;
}

/**
 * Formats a scorecard line for display with net score calculation
 * @param holeNumber - Hole number (1-18)
 * @param holeInfo - Hole information including par, handicap, and score
 * @param playerHcp - Player's course handicap
 * @returns Formatted scorecard line object
 */
export function formatScorecardLine(
  holeNumber: number,
  holeInfo: HoleInfo,
  playerHcp: number
): ScorecardLine {
  if (holeNumber < 1 || holeNumber > 18) {
    throw new Error('Hole number must be between 1 and 18');
  }
  
  if (!holeInfo.score) {
    throw new Error('Score is required for scorecard formatting');
  }

  const strokeIndex = computeStrokeIndex(holeInfo.par, holeInfo.handicap, playerHcp);
  const netScore = holeInfo.score - strokeIndex;

  return {
    holeNumber,
    par: holeInfo.par,
    handicap: holeInfo.handicap,
    score: holeInfo.score,
    strokeIndex,
    netScore
  };
}

/**
 * Calculates total gross and net scores for a round
 * @param holes - Array of hole information with scores
 * @param playerHcp - Player's course handicap
 * @returns Object with gross total, net total, and par total
 */
export function calculateRoundTotals(
  holes: HoleInfo[],
  playerHcp: number
): { grossTotal: number; netTotal: number; parTotal: number } {
  if (holes.length !== 18) {
    throw new Error('A complete round must have exactly 18 holes');
  }

  let grossTotal = 0;
  let netTotal = 0;
  let parTotal = 0;

  holes.forEach((hole, index) => {
    if (!hole.score) {
      throw new Error(`Score missing for hole ${index + 1}`);
    }
    
    const strokeIndex = computeStrokeIndex(hole.par, hole.handicap, playerHcp);
    
    grossTotal += hole.score;
    netTotal += hole.score - strokeIndex;
    parTotal += hole.par;
  });

  return { grossTotal, netTotal, parTotal };
}
