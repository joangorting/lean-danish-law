import DkLaw.Basic
import DkLaw.D.A20190006329
import DkLaw.D.A20260102429

namespace DkLaw.C.B20170083505
open DkLaw

def extRefs_A20190006329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20190006329", "8", 0⟩, ⟨"§ 1, stk. 3", "A20190006329", "2", 0⟩, ⟨"§ 1, stk. 3", "A20190006329", "4", 0⟩, ⟨"§ 1, stk. 3", "A20190006329", "10 a", 0⟩, ⟨"§ 1, stk. 3", "A20190006329", "8", 0⟩, ⟨"§ 3", "A20190006329", "24", 0⟩, ⟨"§ 6, stk. 1", "A20190006329", "2", 1⟩, ⟨"§ 6, stk. 1", "A20190006329", "3", 0⟩, ⟨"§ 6, stk. 2", "A20190006329", "2", 1⟩, ⟨"§ 6, stk. 2", "A20190006329", "3", 0⟩, ⟨"§ 7, stk. 2", "A20190006329", "2", 2⟩, ⟨"§ 9, stk. 1", "A20190006329", "5", 1⟩, ⟨"§ 9, stk. 2", "A20190006329", "5", 1⟩, ⟨"§ 10", "A20190006329", "12", 2⟩, ⟨"§ 12", "A20190006329", "10 c", 11⟩, ⟨"§ 12", "A20190006329", "10 g", 4⟩, ⟨"§ 13", "A20190006329", "10 c", 0⟩, ⟨"§ 13", "A20190006329", "10 d", 0⟩, ⟨"§ 13", "A20190006329", "10 c", 11⟩, ⟨"§ 13", "A20190006329", "10 g", 4⟩, ⟨"§ 14, stk. 4", "A20190006329", "10 c", 11⟩, ⟨"§ 14, stk. 4", "A20190006329", "10 g", 4⟩]
def expectedExtFaults_A20190006329_0 : List ParaFault := []
theorem ext_verified_A20190006329_0 : checkExtParaRefsTo DkLaw.D.A20190006329.law extRefs_A20190006329_0 = expectedExtFaults_A20190006329_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260102429", "2", 1⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

end DkLaw.C.B20170083505
