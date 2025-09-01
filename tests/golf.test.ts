import {
  computeStrokeIndex,
  formatScorecardLine,
  calculateRoundTotals,
  HoleInfo
} from '../src/golf';

describe('Golf Scoring Functions', () => {
  describe('computeStrokeIndex', () => {
    it('should calculate strokes correctly for scratch golfer', () => {
      expect(computeStrokeIndex(4, 1, 0)).toBe(0);
      expect(computeStrokeIndex(4, 18, 0)).toBe(0);
    });

    it('should calculate strokes correctly for 18 handicap player', () => {
      expect(computeStrokeIndex(4, 1, 18)).toBe(1);
      expect(computeStrokeIndex(4, 18, 18)).toBe(1);
    });

    it('should calculate strokes correctly for 36 handicap player', () => {
      expect(computeStrokeIndex(4, 1, 36)).toBe(2);
      expect(computeStrokeIndex(4, 18, 36)).toBe(2);
    });

    it('should handle partial handicap distribution', () => {
      // 10 handicap: gets stroke on holes 1-10 (handicap 1-10)
      expect(computeStrokeIndex(4, 5, 10)).toBe(1);
      expect(computeStrokeIndex(4, 15, 10)).toBe(0);
    });

    it('should handle complex handicap scenarios', () => {
      // 25 handicap: 1 stroke on all holes + extra on holes 1-7
      expect(computeStrokeIndex(4, 3, 25)).toBe(2); // hole hcp 3 ≤ 7, so extra stroke
      expect(computeStrokeIndex(4, 10, 25)).toBe(1); // hole hcp 10 > 7, so no extra
    });

    it('should throw error for invalid par values', () => {
      expect(() => computeStrokeIndex(2, 1, 10)).toThrow('Hole par must be between 3 and 5');
      expect(() => computeStrokeIndex(6, 1, 10)).toThrow('Hole par must be between 3 and 5');
    });

    it('should throw error for invalid hole handicap', () => {
      expect(() => computeStrokeIndex(4, 0, 10)).toThrow('Hole handicap must be between 1 and 18');
      expect(() => computeStrokeIndex(4, 19, 10)).toThrow('Hole handicap must be between 1 and 18');
    });

    it('should throw error for negative player handicap', () => {
      expect(() => computeStrokeIndex(4, 1, -5)).toThrow('Player handicap cannot be negative');
    });

    it('should handle edge case of very high handicap', () => {
      // 54 handicap: 3 strokes on all holes
      expect(computeStrokeIndex(4, 1, 54)).toBe(3);
      expect(computeStrokeIndex(4, 18, 54)).toBe(3);
    });
  });

  describe('formatScorecardLine', () => {
    const testHole: HoleInfo = {
      par: 4,
      handicap: 5,
      score: 6
    };

    it('should format scorecard line correctly for 10 handicap player', () => {
      const result = formatScorecardLine(3, testHole, 10);
      
      expect(result).toEqual({
        holeNumber: 3,
        par: 4,
        handicap: 5,
        score: 6,
        strokeIndex: 1, // 10 hcp gets stroke on hole hcp 5
        netScore: 5 // 6 - 1
      });
    });

    it('should format scorecard line for scratch player', () => {
      const result = formatScorecardLine(1, testHole, 0);
      
      expect(result).toEqual({
        holeNumber: 1,
        par: 4,
        handicap: 5,
        score: 6,
        strokeIndex: 0,
        netScore: 6
      });
    });

    it('should throw error for invalid hole number', () => {
      expect(() => formatScorecardLine(0, testHole, 10)).toThrow('Hole number must be between 1 and 18');
      expect(() => formatScorecardLine(19, testHole, 10)).toThrow('Hole number must be between 1 and 18');
    });

    it('should throw error when score is missing', () => {
      const holeWithoutScore: HoleInfo = { par: 4, handicap: 5 };
      expect(() => formatScorecardLine(1, holeWithoutScore, 10))
        .toThrow('Score is required for scorecard formatting');
    });
  });

  describe('calculateRoundTotals', () => {
    const createTestRound = (playerScore: number = 90): HoleInfo[] => {
      return Array.from({ length: 18 }, (_, i) => ({
        par: i % 3 === 0 ? 5 : i % 2 === 0 ? 4 : 3, // Mix of pars
        handicap: (i % 18) + 1, // Handicaps 1-18
        score: Math.floor(playerScore / 18) + (i < playerScore % 18 ? 1 : 0) // Distribute score evenly
      }));
    };

    it('should calculate totals correctly for 18 handicap shooting 90', () => {
      const round = createTestRound(90);
      const result = calculateRoundTotals(round, 18);
      
      expect(result.grossTotal).toBe(90);
      expect(result.netTotal).toBe(72); // 90 - 18 strokes
      expect(result.parTotal).toBe(72); // Typical par 72 course
    });

    it('should calculate totals for scratch golfer shooting par', () => {
      const round = createTestRound(72);
      const result = calculateRoundTotals(round, 0);
      
      expect(result.grossTotal).toBe(72);
      expect(result.netTotal).toBe(72); // No handicap strokes
      expect(result.parTotal).toBe(72);
    });

    it('should throw error for incomplete round', () => {
      const incompleteRound = createTestRound(90).slice(0, 17);
      expect(() => calculateRoundTotals(incompleteRound, 18))
        .toThrow('A complete round must have exactly 18 holes');
    });

    it('should throw error when any hole is missing a score', () => {
      const round = createTestRound(90);
      delete round[5].score; // Remove score from hole 6
      
      expect(() => calculateRoundTotals(round, 18))
        .toThrow('Score missing for hole 6');
    });

    // TODO: Copilot can extend this test to include net eagle, birdie, par, bogey counting
    it('should handle various scoring scenarios', () => {
      const round = createTestRound(85);
      const result = calculateRoundTotals(round, 12);
      
      expect(result.grossTotal).toBe(85);
      expect(result.netTotal).toBe(73); // 85 - 12 strokes
      expect(result.parTotal).toBe(72);
    });
  });
});
