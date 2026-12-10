import DkLaw.Basic
import DkLaw.D.A20260065829

namespace DkLaw.C.B20230031305
open DkLaw

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260065829", "5", 1⟩, ⟨"§ 5, stk. 1", "A20260065829", "9", 3⟩, ⟨"§ 5, stk. 2", "A20260065829", "2", 3⟩, ⟨"§ 6", "A20260065829", "11", 3⟩, ⟨"§ 6", "A20260065829", "11", 4⟩, ⟨"§ 7, stk. 1", "A20260065829", "2", 4⟩, ⟨"§ 7, stk. 2", "A20260065829", "2", 4⟩, ⟨"§ 7, stk. 3", "A20260065829", "54", 1⟩, ⟨"Indledning (hjemmel)", "A20260065829", "2", 5⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

end DkLaw.C.B20230031305
