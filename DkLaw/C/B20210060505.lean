import DkLaw.Basic
import DkLaw.D.A20240046029
import DkLaw.D.A20240124329
import DkLaw.D.B20260003805

namespace DkLaw.C.B20210060505
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2", "A20240046029", "48 e", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 2", "A20240124329", "19", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_B20260003805_0 : List ExtParaRef := [⟨"§ 2", "B20260003805", "10", 0⟩]
def expectedExtFaults_B20260003805_0 : List ParaFault := []
theorem ext_verified_B20260003805_0 : checkExtParaRefsTo DkLaw.D.B20260003805.law extRefs_B20260003805_0 = expectedExtFaults_B20260003805_0 := by decide +kernel

end DkLaw.C.B20210060505
