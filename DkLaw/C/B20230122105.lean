import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20220070030

namespace DkLaw.C.B20230122105
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 14", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20220070030_0 : List ExtParaRef := [⟨"§ 12, stk. 4", "A20220070030", "10", 0⟩]
def expectedExtFaults_A20220070030_0 : List ParaFault := []
theorem ext_verified_A20220070030_0 : checkExtParaRefsTo DkLaw.D.A20220070030.law extRefs_A20220070030_0 = expectedExtFaults_A20220070030_0 := by decide +kernel

end DkLaw.C.B20230122105
