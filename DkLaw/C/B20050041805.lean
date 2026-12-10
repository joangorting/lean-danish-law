import DkLaw.Basic
import DkLaw.D.A20240124329
import DkLaw.D.A20250001729

namespace DkLaw.C.B20050041805
open DkLaw

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20240124329", "30", 0⟩, ⟨"§ 3, stk. 3", "A20240124329", "41", 0⟩, ⟨"§ 7, stk. 2", "A20240124329", "14 a", 0⟩, ⟨"§ 7, stk. 2", "A20240124329", "41", 0⟩, ⟨"§ 7, stk. 2", "A20240124329", "30", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250001729", "6 g", 0⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20250001729 § 6 g", "repealed_para"⟩]
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

end DkLaw.C.B20050041805
