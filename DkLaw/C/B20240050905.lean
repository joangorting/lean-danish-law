import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260020629
import DkLaw.D.A20260079329

namespace DkLaw.C.B20240050905
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240028029", "133", 1⟩, ⟨"§ 1, stk. 1", "A20240028029", "133", 3⟩, ⟨"§ 1, stk. 1", "A20240028029", "159", 0⟩, ⟨"§ 1, stk. 1", "A20240028029", "136", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 5, stk. 6", "A20260020629", "1", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079329", "69 t", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20240050905
