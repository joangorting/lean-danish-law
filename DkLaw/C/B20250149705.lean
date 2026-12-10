import DkLaw.Basic
import DkLaw.D.A20240025429
import DkLaw.D.A20240028029
import DkLaw.D.A20250122129
import DkLaw.D.A20260079329

namespace DkLaw.C.B20250149705
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240025429", "55", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20240028029", "69", 1⟩, ⟨"§ 5, stk. 2", "A20240028029", "151", 1⟩, ⟨"§ 6, stk. 2", "A20240028029", "114", 1⟩, ⟨"§ 7, stk. 1", "A20240028029", "6", 0⟩, ⟨"§ 7, stk. 2", "A20240028029", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "192", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250122129", "80", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260079329", "74 c", 0⟩, ⟨"§ 7, stk. 3", "A20260079329", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20260079329", "110", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20250149705
