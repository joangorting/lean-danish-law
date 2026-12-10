import DkLaw.Basic
import DkLaw.D.A20260064129

namespace DkLaw.C.B20230148505
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "176", 0⟩, ⟨"§ 3, stk. 1", "A20260064129", "176", 1⟩, ⟨"§ 4, stk. 1", "A20260064129", "176", 3⟩, ⟨"§ 4, stk. 2", "A20260064129", "176", 1⟩, ⟨"Indledning (hjemmel)", "A20260064129", "176", 4⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20230148505
