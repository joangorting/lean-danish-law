import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20190004005
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 11", "A20260011829", "53", 0⟩, ⟨"§ 11", "A20260011829", "54", 1⟩, ⟨"§ 11", "A20260011829", "54", 2⟩, ⟨"§ 12, stk. 2", "A20260011829", "105", 0⟩, ⟨"§ 12, stk. 2", "A20260011829", "106", 2⟩, ⟨"§ 15, stk. 2", "A20260011829", "53", 0⟩, ⟨"§ 15, stk. 2", "A20260011829", "54", 1⟩, ⟨"§ 15, stk. 2", "A20260011829", "54", 2⟩, ⟨"§ 15, stk. 2", "A20260011829", "117 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "68", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "68", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "115 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 10⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20190004005
