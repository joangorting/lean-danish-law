import DkLaw.Basic
import DkLaw.D.A20240142029
import DkLaw.D.A20260042729

namespace DkLaw.C.B20190000905
open DkLaw

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"§ 2", "A20240142029", "2", 1⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := []
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 1", "A20260042729", "89", 0⟩, ⟨"§ 2", "A20260042729", "3", 1⟩, ⟨"§ 15, stk. 1", "A20260042729", "58", 0⟩, ⟨"§ 19", "A20260042729", "58", 0⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

end DkLaw.C.B20190000905
