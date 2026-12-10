import DkLaw.Basic
import DkLaw.D.A20260002229

namespace DkLaw.C.B20260095605
open DkLaw

def extRefs_A20260002229_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20260002229", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20260002229", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20260002229", "26", 2⟩, ⟨"Indledning (hjemmel)", "A20260002229", "31", 1⟩, ⟨"Indledning (hjemmel)", "A20260002229", "31", 2⟩, ⟨"Indledning (hjemmel)", "A20260002229", "37", 3⟩, ⟨"Indledning (hjemmel)", "A20260002229", "37", 4⟩]
def expectedExtFaults_A20260002229_0 : List ParaFault := []
theorem ext_verified_A20260002229_0 : checkExtParaRefsTo DkLaw.D.A20260002229.law extRefs_A20260002229_0 = expectedExtFaults_A20260002229_0 := by decide +kernel

end DkLaw.C.B20260095605
