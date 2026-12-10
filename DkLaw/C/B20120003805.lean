import DkLaw.Basic
import DkLaw.D.A20170000929

namespace DkLaw.C.B20120003805
open DkLaw

def extRefs_A20170000929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20170000929", "8", 0⟩, ⟨"§ 1, stk. 1", "A20170000929", "9", 1⟩, ⟨"§ 1, stk. 1", "A20170000929", "9", 2⟩, ⟨"§ 1, stk. 1", "A20170000929", "10", 1⟩, ⟨"§ 2, stk. 1", "A20170000929", "21", 0⟩, ⟨"§ 4, stk. 3", "A20170000929", "9", 1⟩, ⟨"§ 4, stk. 3", "A20170000929", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20170000929", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20170000929", "27", 0⟩]
def expectedExtFaults_A20170000929_0 : List ParaFault := []
theorem ext_verified_A20170000929_0 : checkExtParaRefsTo DkLaw.D.A20170000929.law extRefs_A20170000929_0 = expectedExtFaults_A20170000929_0 := by decide +kernel

end DkLaw.C.B20120003805
