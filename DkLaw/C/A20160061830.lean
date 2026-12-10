import DkLaw.Basic
import DkLaw.D.A20160019329

namespace DkLaw.C.A20160061830
open DkLaw

def extRefs_A20160019329_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20160019329", "11", 1⟩, ⟨"§ 9, stk. 2", "A20160019329", "20", 0⟩, ⟨"§ 9, stk. 2", "A20160019329", "23", 0⟩, ⟨"§ 9, stk. 2", "A20160019329", "25", 0⟩, ⟨"§ 9, stk. 2", "A20160019329", "26", 0⟩, ⟨"§ 9, stk. 2", "A20160019329", "27", 1⟩]
def expectedExtFaults_A20160019329_0 : List ParaFault := []
theorem ext_verified_A20160019329_0 : checkExtParaRefsTo DkLaw.D.A20160019329.law extRefs_A20160019329_0 = expectedExtFaults_A20160019329_0 := by decide +kernel

end DkLaw.C.A20160061830
