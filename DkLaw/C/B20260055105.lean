import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20260055105
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20260011829", "66", 1⟩, ⟨"§ 9, stk. 1", "A20260011829", "66 a", 1⟩, ⟨"§ 9, stk. 1", "A20260011829", "66 a", 5⟩, ⟨"§ 21, stk. 4", "A20260011829", "66", 3⟩, ⟨"§ 22", "A20260011829", "66", 3⟩, ⟨"§ 22", "A20260011829", "66 a", 1⟩, ⟨"§ 24, stk. 1", "A20260011829", "66", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "56 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "66", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "66", 6⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 15⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20260055105
