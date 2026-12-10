import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20240028029
import DkLaw.D.A20250122129
import DkLaw.D.A20260079329

namespace DkLaw.C.B20240051005
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "32 a", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240028029", "133", 1⟩, ⟨"§ 1, stk. 2", "A20240028029", "133", 3⟩, ⟨"§ 1, stk. 2", "A20240028029", "159", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250122129", "69", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260079329", "69 t", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20240051005
