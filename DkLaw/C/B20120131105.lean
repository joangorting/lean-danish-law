import DkLaw.Basic
import DkLaw.D.A20230001229

namespace DkLaw.C.B20120131105
open DkLaw

def extRefs_A20230001229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230001229", "31", 2⟩, ⟨"§ 1, stk. 1", "A20230001229", "1", 1⟩, ⟨"§ 1, stk. 1", "A20230001229", "1", 3⟩, ⟨"§ 1, stk. 3", "A20230001229", "1", 1⟩, ⟨"§ 1, stk. 3", "A20230001229", "1", 3⟩, ⟨"§ 3", "A20230001229", "1", 1⟩, ⟨"§ 3", "A20230001229", "1", 3⟩, ⟨"§ 4", "A20230001229", "1", 1⟩, ⟨"§ 4", "A20230001229", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20230001229", "31", 2⟩, ⟨"Indledning (hjemmel)", "A20230001229", "32", 3⟩]
def expectedExtFaults_A20230001229_0 : List ParaFault := []
theorem ext_verified_A20230001229_0 : checkExtParaRefsTo DkLaw.D.A20230001229.law extRefs_A20230001229_0 = expectedExtFaults_A20230001229_0 := by decide +kernel

end DkLaw.C.B20120131105
