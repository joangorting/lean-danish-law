import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20170051129

namespace DkLaw.C.A20190077929
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 36, stk. 2", "A20120010129", "2", 1⟩, ⟨"§ 36, stk. 3", "A20120010129", "9", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 33, stk. 2", "A20170051129", "10", 0⟩, ⟨"§ 33, stk. 2", "A20170051129", "19", 0⟩, ⟨"§ 33, stk. 2", "A20170051129", "25", 0⟩, ⟨"§ 33, stk. 2", "A20170051129", "21", 4⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.A20190077929
