import DkLaw.Basic
import DkLaw.D.A20060041930

namespace DkLaw.C.B20230172005
open DkLaw

def extRefs_A20060041930_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20060041930", "2", 4⟩, ⟨"§ 3, stk. 3", "A20060041930", "2", 5⟩, ⟨"§ 6, stk. 1", "A20060041930", "2", 7⟩, ⟨"§ 9, stk. 1", "A20060041930", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20060041930", "2", 8⟩]
def expectedExtFaults_A20060041930_0 : List ParaFault := []
theorem ext_verified_A20060041930_0 : checkExtParaRefsTo DkLaw.D.A20060041930.law extRefs_A20060041930_0 = expectedExtFaults_A20060041930_0 := by decide +kernel

end DkLaw.C.B20230172005
