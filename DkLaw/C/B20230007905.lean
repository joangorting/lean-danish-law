import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.B20230098905

namespace DkLaw.C.B20230007905
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20140043329", "19", 0⟩, ⟨"§ 13, stk. 2", "A20140043329", "19", 0⟩, ⟨"§ 14, stk. 1", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_B20230098905_0 : List ExtParaRef := [⟨"§ 7", "B20230098905", "13", 0⟩]
def expectedExtFaults_B20230098905_0 : List ParaFault := []
theorem ext_verified_B20230098905_0 : checkExtParaRefsTo DkLaw.D.B20230098905.law extRefs_B20230098905_0 = expectedExtFaults_B20230098905_0 := by decide +kernel

end DkLaw.C.B20230007905
