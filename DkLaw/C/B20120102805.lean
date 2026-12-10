import DkLaw.Basic
import DkLaw.D.A20120015130

namespace DkLaw.C.B20120102805
open DkLaw

def extRefs_A20120015130_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20120015130", "8", 1⟩, ⟨"§ 1, stk. 1", "A20120015130", "8", 2⟩, ⟨"§ 1, stk. 1", "A20120015130", "8", 6⟩, ⟨"§ 2, stk. 1", "A20120015130", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20120015130", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20120015130", "12", 2⟩]
def expectedExtFaults_A20120015130_0 : List ParaFault := []
theorem ext_verified_A20120015130_0 : checkExtParaRefsTo DkLaw.D.A20120015130.law extRefs_A20120015130_0 = expectedExtFaults_A20120015130_0 := by decide +kernel

end DkLaw.C.B20120102805
