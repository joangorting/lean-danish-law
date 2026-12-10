import DkLaw.Basic
import DkLaw.D.A20220002929
import DkLaw.D.A20240020929
import DkLaw.D.A20250129429
import DkLaw.D.A20250150029

namespace DkLaw.C.A20210114829
open DkLaw

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20220002929", "29", 0⟩, ⟨"§ 1, stk. 8", "A20220002929", "4", 0⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20240020929", "47", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 4 a, stk. 1", "A20250150029", "8 a", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.A20210114829
