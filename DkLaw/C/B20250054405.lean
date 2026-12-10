import DkLaw.Basic
import DkLaw.D.A20240092729
import DkLaw.D.A20260084229

namespace DkLaw.C.B20250054405
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 18, stk. 4", "A20260084229", "88", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "90", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20250054405
