import DkLaw.Basic
import DkLaw.D.A20170000929

namespace DkLaw.C.B20120003705
open DkLaw

def extRefs_A20170000929_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20170000929", "16", 0⟩, ⟨"§ 10, stk. 3", "A20170000929", "17", 5⟩, ⟨"§ 10, stk. 3", "A20170000929", "9", 2⟩, ⟨"§ 10, stk. 3", "A20170000929", "9", 5⟩, ⟨"§ 10, stk. 3", "A20170000929", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20170000929", "9 a", 0⟩, ⟨"Indledning (hjemmel)", "A20170000929", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20170000929", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20170000929", "25", 0⟩, ⟨"Indledning (hjemmel)", "A20170000929", "27", 1⟩]
def expectedExtFaults_A20170000929_0 : List ParaFault := []
theorem ext_verified_A20170000929_0 : checkExtParaRefsTo DkLaw.D.A20170000929.law extRefs_A20170000929_0 = expectedExtFaults_A20170000929_0 := by decide +kernel

end DkLaw.C.B20120003705
