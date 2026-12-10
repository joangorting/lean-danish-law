import DkLaw.Basic
import DkLaw.D.A20150073730

namespace DkLaw.C.B20170110505
open DkLaw

def extRefs_A20150073730_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20150073730", "1", 0⟩, ⟨"§ 3, stk. 2", "A20150073730", "6", 0⟩, ⟨"§ 3, stk. 2", "A20150073730", "7", 0⟩, ⟨"§ 4, stk. 1", "A20150073730", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20150073730", "3", 5⟩, ⟨"Indledning (hjemmel)", "A20150073730", "4", 6⟩]
def expectedExtFaults_A20150073730_0 : List ParaFault := []
theorem ext_verified_A20150073730_0 : checkExtParaRefsTo DkLaw.D.A20150073730.law extRefs_A20150073730_0 = expectedExtFaults_A20150073730_0 := by decide +kernel

end DkLaw.C.B20170110505
