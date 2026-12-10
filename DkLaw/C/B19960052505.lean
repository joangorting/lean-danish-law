import DkLaw.Basic
import DkLaw.D.A20200090830
import DkLaw.D.A20240114929

namespace DkLaw.C.B19960052505
open DkLaw

def extRefs_A20200090830_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20200090830", "4", 1⟩]
def expectedExtFaults_A20200090830_0 : List ParaFault := []
theorem ext_verified_A20200090830_0 : checkExtParaRefsTo DkLaw.D.A20200090830.law extRefs_A20200090830_0 = expectedExtFaults_A20200090830_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240114929", "3", 3⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.B19960052505
