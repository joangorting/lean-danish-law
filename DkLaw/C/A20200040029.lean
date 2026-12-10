import DkLaw.Basic
import DkLaw.D.A20220022129
import DkLaw.D.A20240057229

namespace DkLaw.C.A20200040029
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20220022129", "6", 0⟩, ⟨"§ 16, stk. 1", "A20220022129", "8", 0⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240057229", "11 a", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.A20200040029
