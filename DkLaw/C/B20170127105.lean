import DkLaw.Basic
import DkLaw.D.A20250026529
import DkLaw.D.A20260084229

namespace DkLaw.C.B20170127105
open DkLaw

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 4", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 5", "A20260084229", "33", 1⟩, ⟨"§ 8, stk. 1", "A20260084229", "33", 0⟩, ⟨"§ 8, stk. 1", "A20260084229", "41", 0⟩, ⟨"§ 8, stk. 2", "A20260084229", "28", 3⟩, ⟨"§ 9, stk. 1", "A20260084229", "33", 0⟩, ⟨"§ 9, stk. 1", "A20260084229", "41", 0⟩, ⟨"§ 9, stk. 4", "A20260084229", "28", 3⟩, ⟨"§ 10", "A20260084229", "41", 0⟩, ⟨"§ 19, stk. 1", "A20260084229", "33", 0⟩, ⟨"§ 19, stk. 2", "A20260084229", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "39", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "39", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20170127105
