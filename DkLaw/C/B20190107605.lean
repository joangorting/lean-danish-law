import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20240104529

namespace DkLaw.C.B20190107605
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 15", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 1", "A20240104529", "38", 1⟩, ⟨"§ 2", "A20240104529", "38 a", 1⟩, ⟨"§ 3, stk. 1", "A20240104529", "38", 2⟩, ⟨"§ 4, stk. 1", "A20240104529", "38 a", 3⟩, ⟨"§ 14, stk. 1", "A20240104529", "38 a", 1⟩, ⟨"§ 14, stk. 2", "A20240104529", "38", 3⟩, ⟨"Indledning (hjemmel)", "A20240104529", "38 a", 4⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

end DkLaw.C.B20190107605
