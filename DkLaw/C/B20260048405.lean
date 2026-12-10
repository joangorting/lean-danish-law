import DkLaw.Basic
import DkLaw.D.A20260002229

namespace DkLaw.C.B20260048405
open DkLaw

def extRefs_A20260002229_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20260002229", "5", 3⟩, ⟨"§ 16, stk. 3", "A20260002229", "5", 3⟩, ⟨"§ 38, stk. 2", "A20260002229", "14", 0⟩, ⟨"§ 38, stk. 2", "A20260002229", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20260002229", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20260002229", "26", 2⟩, ⟨"Indledning (hjemmel)", "A20260002229", "31", 1⟩, ⟨"Indledning (hjemmel)", "A20260002229", "31", 2⟩, ⟨"Indledning (hjemmel)", "A20260002229", "37", 3⟩]
def expectedExtFaults_A20260002229_0 : List ParaFault := []
theorem ext_verified_A20260002229_0 : checkExtParaRefsTo DkLaw.D.A20260002229.law extRefs_A20260002229_0 = expectedExtFaults_A20260002229_0 := by decide +kernel

end DkLaw.C.B20260048405
