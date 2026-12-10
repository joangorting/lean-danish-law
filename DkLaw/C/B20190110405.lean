import DkLaw.Basic
import DkLaw.D.A20240028929
import DkLaw.D.A20260038729

namespace DkLaw.C.B20190110405
open DkLaw

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20240028929", "11", 0⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := []
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

def extRefs_A20260038729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038729", "15 e", 4⟩]
def expectedExtFaults_A20260038729_0 : List ParaFault := []
theorem ext_verified_A20260038729_0 : checkExtParaRefsTo DkLaw.D.A20260038729.law extRefs_A20260038729_0 = expectedExtFaults_A20260038729_0 := by decide +kernel

end DkLaw.C.B20190110405
