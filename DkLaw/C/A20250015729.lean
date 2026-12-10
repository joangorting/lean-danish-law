import DkLaw.Basic
import DkLaw.D.A20240039129
import DkLaw.D.A20250033129
import DkLaw.D.A20260020729

namespace DkLaw.C.A20250015729
open DkLaw

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 1", "A20240039129", "3 a", 1⟩, ⟨"§ 1", "A20240039129", "20", 3⟩, ⟨"§ 15, stk. 2", "A20240039129", "47", 0⟩, ⟨"§ 15, stk. 2", "A20240039129", "10", 0⟩, ⟨"§ 15, stk. 2", "A20240039129", "12", 0⟩, ⟨"§ 15, stk. 2", "A20240039129", "13", 3⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := [⟨"§ 15, stk. 2", "A20240039129 § 13, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 9", "A20250033129", "4", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20260020729", "53 a", 2⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.A20250015729
