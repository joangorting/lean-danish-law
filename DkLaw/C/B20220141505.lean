import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20260064129

namespace DkLaw.C.B20220141505
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 5", "A20260064129", "66", 1⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 5", "A20260064129 § 66", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20220141505
