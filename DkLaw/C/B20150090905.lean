import DkLaw.Basic
import DkLaw.D.A20240014729
import DkLaw.D.A20260079429

namespace DkLaw.C.B20150090905
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20240014729", "34 b", 0⟩, ⟨"§ 23", "A20240014729", "45 d", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "34 a", 3⟩, ⟨"Indledning (hjemmel)", "A20240014729", "34 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 26, stk. 2", "A20260079429", "28 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "45 b", 3⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20150090905
