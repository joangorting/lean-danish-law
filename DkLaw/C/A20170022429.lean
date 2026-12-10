import DkLaw.Basic
import DkLaw.D.A20200215329
import DkLaw.D.A20250037029

namespace DkLaw.C.A20170022429
open DkLaw

def extRefs_A20200215329_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20200215329", "2", 1⟩]
def expectedExtFaults_A20200215329_0 : List ParaFault := []
theorem ext_verified_A20200215329_0 : checkExtParaRefsTo DkLaw.D.A20200215329.law extRefs_A20200215329_0 = expectedExtFaults_A20200215329_0 := by decide +kernel

def extRefs_A20250037029_0 : List ExtParaRef := [⟨"§ 6, stk. 5", "A20250037029", "7 b", 0⟩]
def expectedExtFaults_A20250037029_0 : List ParaFault := []
theorem ext_verified_A20250037029_0 : checkExtParaRefsTo DkLaw.D.A20250037029.law extRefs_A20250037029_0 = expectedExtFaults_A20250037029_0 := by decide +kernel

end DkLaw.C.A20170022429
