import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20160150205
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260011829", "105", 1⟩, ⟨"§ 4, stk. 1", "A20260011829", "105", 2⟩, ⟨"§ 10, stk. 2", "A20260011829", "118", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "83", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "84", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 8⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20160150205
