import DkLaw.Basic
import DkLaw.D.A20170051029
import DkLaw.D.A20250113529
import DkLaw.D.A20260001329
import DkLaw.D.A20260064229
import DkLaw.D.A20260097029

namespace DkLaw.C.B20250132605
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 20, stk. 4", "A20170051029", "6", 3⟩, ⟨"§ 21, stk. 4", "A20170051029", "12", 2⟩, ⟨"§ 21, stk. 4", "A20170051029", "12", 3⟩, ⟨"§ 24, stk. 2", "A20170051029", "6", 3⟩, ⟨"§ 24, stk. 4", "A20170051029", "12", 2⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20250113529", "91", 0⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260001329", "16 a", 2⟩, ⟨"§ 4, stk. 1", "A20260001329", "16 a", 4⟩, ⟨"§ 4, stk. 1", "A20260001329", "16", 1⟩, ⟨"§ 5, stk. 1", "A20260001329", "16", 5⟩, ⟨"§ 5, stk. 1", "A20260001329", "16", 6⟩, ⟨"§ 5, stk. 1", "A20260001329", "16", 7⟩, ⟨"§ 5, stk. 2", "A20260001329", "16 a", 3⟩, ⟨"§ 5, stk. 2", "A20260001329", "16 a", 4⟩, ⟨"§ 5, stk. 2", "A20260001329", "16", 1⟩, ⟨"§ 5, stk. 2", "A20260001329", "16 a", 5⟩, ⟨"§ 7, stk. 1", "A20260001329", "14", 3⟩, ⟨"§ 7, stk. 1", "A20260001329", "15", 1⟩, ⟨"§ 7, stk. 1", "A20260001329", "15", 2⟩, ⟨"§ 9, stk. 1", "A20260001329", "17", 4⟩, ⟨"§ 10", "A20260001329", "28", 2⟩, ⟨"§ 13", "A20260001329", "15", 5⟩, ⟨"§ 14, stk. 1", "A20260001329", "17", 4⟩, ⟨"§ 14, stk. 3", "A20260001329", "17", 4⟩, ⟨"§ 15, stk. 1", "A20260001329", "7", 3⟩, ⟨"§ 15, stk. 1", "A20260001329", "66 a", 4⟩, ⟨"§ 15, stk. 1", "A20260001329", "66 b", 4⟩, ⟨"§ 15, stk. 1", "A20260001329", "66 c", 5⟩, ⟨"§ 15, stk. 3", "A20260001329", "15", 5⟩, ⟨"§ 15, stk. 3", "A20260001329", "66 b", 3⟩, ⟨"§ 15, stk. 3", "A20260001329", "34", 6⟩, ⟨"§ 15, stk. 3", "A20260001329", "34", 4⟩, ⟨"§ 15, stk. 5", "A20260001329", "8 a", 0⟩, ⟨"§ 15, stk. 5", "A20260001329", "16", 11⟩, ⟨"§ 15, stk. 5", "A20260001329", "16", 12⟩, ⟨"§ 15, stk. 6", "A20260001329", "15", 5⟩, ⟨"§ 15, stk. 6", "A20260001329", "66 b", 3⟩, ⟨"§ 18, stk. 2", "A20260001329", "7", 3⟩, ⟨"§ 18, stk. 2", "A20260001329", "66 a", 4⟩, ⟨"§ 18, stk. 2", "A20260001329", "66 b", 4⟩, ⟨"§ 18, stk. 2", "A20260001329", "66 c", 5⟩, ⟨"§ 18, stk. 2", "A20260001329", "15", 5⟩, ⟨"§ 18, stk. 2", "A20260001329", "66 b", 3⟩, ⟨"§ 26, stk. 5", "A20260001329", "66 a", 5⟩, ⟨"§ 26, stk. 5", "A20260001329", "66 a", 6⟩, ⟨"§ 26, stk. 5", "A20260001329", "66 b", 7⟩, ⟨"§ 26, stk. 5", "A20260001329", "66 b", 8⟩, ⟨"§ 26, stk. 5", "A20260001329", "66 c", 8⟩, ⟨"§ 26, stk. 5", "A20260001329", "66 c", 9⟩, ⟨"§ 27, stk. 3", "A20260001329", "15", 2⟩, ⟨"Indledning (hjemmel)", "A20260001329", "34", 1⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260064229", "55", 0⟩, ⟨"§ 3, stk. 3", "A20260064229", "57", 0⟩, ⟨"§ 3, stk. 3", "A20260064229", "59", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 20, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 20, stk. 2", "A20260097029", "1 a", 0⟩, ⟨"§ 20, stk. 4", "A20260097029", "1 a", 0⟩, ⟨"§ 21, stk. 4", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20250132605
