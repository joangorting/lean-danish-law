import DkLaw.Basic
import DkLaw.D.A20260038129
import DkLaw.D.A20260038729
import DkLaw.D.B20250167105

namespace DkLaw.C.B20240074605
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260038129", "66 y", 0⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260038729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038729", "2 c", 7⟩, ⟨"Indledning (hjemmel)", "A20260038729", "14", 0⟩]
def expectedExtFaults_A20260038729_0 : List ParaFault := []
theorem ext_verified_A20260038729_0 : checkExtParaRefsTo DkLaw.D.A20260038729.law extRefs_A20260038729_0 = expectedExtFaults_A20260038729_0 := by decide +kernel

def extRefs_B20250167105_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "B20250167105", "64", 7⟩]
def expectedExtFaults_B20250167105_0 : List ParaFault := []
theorem ext_verified_B20250167105_0 : checkExtParaRefsTo DkLaw.D.B20250167105.law extRefs_B20250167105_0 = expectedExtFaults_B20250167105_0 := by decide +kernel

end DkLaw.C.B20240074605
