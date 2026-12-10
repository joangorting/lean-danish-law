import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260044229

namespace DkLaw.C.B20210129505
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20250129429", "78", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260044229", "41", 0⟩, ⟨"§ 1, stk. 2", "A20260044229", "9", 2⟩, ⟨"§ 19", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "37", 4⟩, ⟨"Indledning (hjemmel)", "A20260044229", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "41 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "41 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "74 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20210129505
