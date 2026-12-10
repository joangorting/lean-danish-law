import DkLaw.Basic
import DkLaw.D.A20260042729
import DkLaw.D.B20190001305

namespace DkLaw.C.B20190001005
open DkLaw

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 2", "A20260042729", "59", 0⟩, ⟨"§ 24", "A20260042729", "5", 3⟩, ⟨"§ 24", "A20260042729", "6", 0⟩, ⟨"§ 70", "A20260042729", "64", 3⟩, ⟨"§ 96", "A20260042729", "14", 0⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

def extRefs_B20190001305_0 : List ExtParaRef := [⟨"§ 51, stk. 5", "B20190001305", "4", 2⟩]
def expectedExtFaults_B20190001305_0 : List ParaFault := []
theorem ext_verified_B20190001305_0 : checkExtParaRefsTo DkLaw.D.B20190001305.law extRefs_B20190001305_0 = expectedExtFaults_B20190001305_0 := by decide +kernel

end DkLaw.C.B20190001005
