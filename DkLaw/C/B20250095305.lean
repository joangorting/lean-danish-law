import DkLaw.Basic
import DkLaw.D.A20250011629
import DkLaw.D.A20260020729

namespace DkLaw.C.B20250095305
open DkLaw

def extRefs_A20250011629_0 : List ExtParaRef := [⟨"§ 30, stk. 1", "A20250011629", "119", 0⟩, ⟨"§ 30, stk. 1", "A20250011629", "122", 0⟩]
def expectedExtFaults_A20250011629_0 : List ParaFault := []
theorem ext_verified_A20250011629_0 : checkExtParaRefsTo DkLaw.D.A20250011629.law extRefs_A20250011629_0 = expectedExtFaults_A20250011629_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260020729", "6", 2⟩, ⟨"§ 6, stk. 1", "A20260020729", "6", 1⟩, ⟨"§ 8, stk. 1", "A20260020729", "182", 3⟩, ⟨"§ 8, stk. 1", "A20260020729", "61 a", 1⟩, ⟨"§ 19, stk. 3", "A20260020729", "5", 7⟩, ⟨"§ 19, stk. 4", "A20260020729", "5", 7⟩, ⟨"§ 26", "A20260020729", "9", 3⟩, ⟨"§ 27, stk. 1", "A20260020729", "168 a", 0⟩, ⟨"§ 32, stk. 3", "A20260020729", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20260020729", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20260020729", "185", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20250095305
