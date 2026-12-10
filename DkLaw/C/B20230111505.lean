import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20260064129

namespace DkLaw.C.B20230111505
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 5", "A20260064129", "82", 0⟩, ⟨"§ 5", "A20260064129", "104", 0⟩, ⟨"§ 5", "A20260064129", "107", 0⟩, ⟨"§ 5", "A20260064129", "110", 0⟩, ⟨"§ 6, stk. 1", "A20260064129", "82", 0⟩, ⟨"§ 6, stk. 1", "A20260064129", "104", 0⟩, ⟨"§ 6, stk. 1", "A20260064129", "107", 0⟩, ⟨"§ 6, stk. 1", "A20260064129", "110", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20230111505
