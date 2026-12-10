import DkLaw.Basic
import DkLaw.D.A20210079429
import DkLaw.D.A20250125429
import DkLaw.D.A20260020729

namespace DkLaw.C.B20200213905
open DkLaw

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210079429", "100", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250125429", "25", 3⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260020729", "151 b", 1⟩, ⟨"§ 1, stk. 1", "A20260020729", "151", 0⟩, ⟨"§ 1, stk. 1", "A20260020729", "90", 0⟩, ⟨"§ 1, stk. 1", "A20260020729", "91", 0⟩, ⟨"§ 1, stk. 1", "A20260020729", "92", 1⟩, ⟨"§ 1, stk. 1", "A20260020729", "92", 3⟩, ⟨"§ 1, stk. 1", "A20260020729", "100", 1⟩, ⟨"§ 1, stk. 1", "A20260020729", "100", 2⟩, ⟨"§ 1, stk. 1", "A20260020729", "100", 3⟩, ⟨"§ 1, stk. 1", "A20260020729", "100", 4⟩, ⟨"§ 1, stk. 1", "A20260020729", "100", 5⟩, ⟨"§ 1, stk. 1", "A20260020729", "100", 6⟩, ⟨"§ 1, stk. 1", "A20260020729", "100", 7⟩, ⟨"§ 1, stk. 1", "A20260020729", "151 b", 2⟩, ⟨"§ 1, stk. 1", "A20260020729", "151 a", 0⟩, ⟨"§ 1, stk. 1", "A20260020729", "151", 1⟩, ⟨"§ 1, stk. 1", "A20260020729", "151 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260020729", "113", 0⟩, ⟨"Indledning (hjemmel)", "A20260020729", "160", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20200213905
