import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929
import DkLaw.D.A20250101729

namespace DkLaw.C.A20240061730
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20240043529", "103", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20240092729", "65", 1⟩, ⟨"§ 7, stk. 1", "A20240092729", "65", 2⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20240114929", "37", 0⟩, ⟨"§ 10, stk. 2", "A20240114929", "38", 0⟩, ⟨"§ 10, stk. 2", "A20240114929", "40", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20250101729", "1", 1⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

end DkLaw.C.A20240061730
