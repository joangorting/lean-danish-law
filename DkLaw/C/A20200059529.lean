import DkLaw.Basic
import DkLaw.D.A20220002929
import DkLaw.D.A20240020929
import DkLaw.D.A20250129429

namespace DkLaw.C.A20200059529
open DkLaw

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 14", "A20220002929", "4", 0⟩, ⟨"§ 23, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 23, stk. 2", "A20220002929", "24", 0⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 30", "A20240020929", "47", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 40, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20200059529
