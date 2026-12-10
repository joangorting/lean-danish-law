import DkLaw.Basic
import DkLaw.D.A20170000929

namespace DkLaw.C.B20090022605
open DkLaw

def extRefs_A20170000929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20170000929", "10", 0⟩, ⟨"§ 1, stk. 1", "A20170000929", "14", 1⟩, ⟨"§ 4", "A20170000929", "10", 1⟩, ⟨"§ 9, stk. 1", "A20170000929", "10", 0⟩, ⟨"§ 9, stk. 1", "A20170000929", "8", 0⟩, ⟨"§ 9, stk. 2", "A20170000929", "14", 1⟩, ⟨"§ 9, stk. 2", "A20170000929", "10", 0⟩, ⟨"§ 10", "A20170000929", "10", 0⟩, ⟨"§ 19", "A20170000929", "14", 1⟩, ⟨"Indledning (hjemmel)", "A20170000929", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20170000929", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20170000929", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20170000929", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20170000929", "27", 1⟩, ⟨"Indledning (hjemmel)", "A20170000929", "27", 2⟩, ⟨"Indledning (hjemmel)", "A20170000929", "36", 4⟩, ⟨"Indledning (hjemmel)", "A20170000929", "36", 5⟩]
def expectedExtFaults_A20170000929_0 : List ParaFault := []
theorem ext_verified_A20170000929_0 : checkExtParaRefsTo DkLaw.D.A20170000929.law extRefs_A20170000929_0 = expectedExtFaults_A20170000929_0 := by decide +kernel

end DkLaw.C.B20090022605
