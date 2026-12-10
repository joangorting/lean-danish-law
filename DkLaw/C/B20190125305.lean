import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20190125305
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 3", "A20260084229", "37 b", 4⟩, ⟨"§ 5, stk. 1", "A20260084229", "33", 1⟩, ⟨"§ 5, stk. 6", "A20260084229", "50", 1⟩, ⟨"§ 12, stk. 1", "A20260084229", "69", 0⟩, ⟨"§ 12, stk. 1", "A20260084229", "70", 0⟩, ⟨"§ 15, stk. 5", "A20260084229", "41", 1⟩, ⟨"§ 30, stk. 1", "A20260084229", "41", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "37 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "37 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "37 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "39 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "90", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "90", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20190125305
