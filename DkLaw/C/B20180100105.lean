import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20180100105
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20260084229", "19", 0⟩, ⟨"§ 6, stk. 1", "A20260084229", "19", 0⟩, ⟨"§ 16, stk. 1", "A20260084229", "19", 0⟩, ⟨"§ 16, stk. 2", "A20260084229", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20180100105
