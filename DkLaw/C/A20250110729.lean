import DkLaw.Basic
import DkLaw.D.A20250113529
import DkLaw.D.A20250116529
import DkLaw.D.A20260080529

namespace DkLaw.C.A20250110729
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 2 a, stk. 3", "A20250113529", "19", 0⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

def extRefs_A20250116529_0 : List ExtParaRef := [⟨"§ 2 b, stk. 1", "A20250116529", "3", 0⟩, ⟨"§ 2 b, stk. 2", "A20250116529", "4", 0⟩]
def expectedExtFaults_A20250116529_0 : List ParaFault := []
theorem ext_verified_A20250116529_0 : checkExtParaRefsTo DkLaw.D.A20250116529.law extRefs_A20250116529_0 = expectedExtFaults_A20250116529_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 2 a, stk. 4", "A20260080529", "32", 0⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.A20250110729
