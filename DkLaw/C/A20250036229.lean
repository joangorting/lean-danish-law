import DkLaw.Basic
import DkLaw.D.A20220002929
import DkLaw.D.A20250129429
import DkLaw.D.A20260084929

namespace DkLaw.C.A20250036229
open DkLaw

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20220002929", "4", 0⟩, ⟨"§ 17, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 17, stk. 2", "A20220002929", "18", 0⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 29, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 9, stk. 7", "A20260084929", "4", 2⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

end DkLaw.C.A20250036229
