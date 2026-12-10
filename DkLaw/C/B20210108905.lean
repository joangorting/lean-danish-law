import DkLaw.Basic
import DkLaw.D.A20260040229

namespace DkLaw.C.B20210108905
open DkLaw

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260040229", "7", 1⟩, ⟨"§ 1, stk. 4", "A20260040229", "134 a", 3⟩, ⟨"§ 1, stk. 5", "A20260040229", "134 a", 4⟩, ⟨"§ 5, stk. 3", "A20260040229", "51", 0⟩, ⟨"§ 10", "A20260040229", "8", 0⟩, ⟨"§ 10", "A20260040229", "9", 1⟩, ⟨"§ 10", "A20260040229", "9", 2⟩, ⟨"§ 10", "A20260040229", "9", 3⟩, ⟨"§ 10", "A20260040229", "9", 4⟩, ⟨"§ 10", "A20260040229", "9", 5⟩, ⟨"§ 10", "A20260040229", "9", 7⟩, ⟨"§ 10", "A20260040229", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20260040229", "134 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260040229", "134 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260040229", "164", 4⟩, ⟨"Indledning (hjemmel)", "A20260040229", "164", 5⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20210108905
