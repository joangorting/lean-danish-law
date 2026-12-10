import DkLaw.Basic
import DkLaw.D.A20250105429
import DkLaw.D.A20250105929
import DkLaw.D.A20250129829

namespace DkLaw.C.A20240040029
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 10 a, stk. 4", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20250105929", "43", 0⟩, ⟨"§ 5, stk. 3", "A20250105929", "43", 0⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 10 c, stk. 2", "A20250129829", "834", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20240040029
