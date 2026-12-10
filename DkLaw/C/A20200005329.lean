import DkLaw.Basic
import DkLaw.D.A20240039129
import DkLaw.D.A20250129429
import DkLaw.D.A20260038329
import DkLaw.D.A20260080829
import DkLaw.D.A20260097029
import DkLaw.D.A20260102429

namespace DkLaw.C.A20200005329
open DkLaw

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20240039129", "5", 1⟩, ⟨"§ 8, stk. 2", "A20240039129", "5", 2⟩, ⟨"§ 8, stk. 5", "A20240039129", "5", 1⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := []
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 14 c", "A20250129429", "101 a", 1⟩, ⟨"§ 14 c", "A20250129429", "114 c", 3⟩, ⟨"§ 14 c", "A20250129429", "114 d", 0⟩, ⟨"§ 14 c", "A20250129429", "114 e", 0⟩, ⟨"§ 14 c", "A20250129429", "114 g", 0⟩, ⟨"§ 14 c", "A20250129429", "114 j", 1⟩, ⟨"§ 20 a, stk. 2", "A20250129429", "101 a", 1⟩, ⟨"§ 20 a, stk. 2", "A20250129429", "114 c", 3⟩, ⟨"§ 20 a, stk. 2", "A20250129429", "114 d", 0⟩, ⟨"§ 20 a, stk. 2", "A20250129429", "114 e", 0⟩, ⟨"§ 20 a, stk. 2", "A20250129429", "114 g", 0⟩, ⟨"§ 20 a, stk. 2", "A20250129429", "114 j", 1⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20260038329", "2", 2⟩, ⟨"§ 8, stk. 5", "A20260038329", "2", 1⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20260080829", "47", 2⟩, ⟨"§ 13, stk. 2", "A20260080829", "47", 2⟩, ⟨"§ 13, stk. 3", "A20260080829", "47", 2⟩, ⟨"§ 15, stk. 1", "A20260080829", "61", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 14 b, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 14 b, stk. 2", "A20260102429", "2", 1⟩, ⟨"§ 14 c", "A20260102429", "2 b", 1⟩, ⟨"§ 20 a, stk. 2", "A20260102429", "2", 1⟩, ⟨"§ 20 a, stk. 2", "A20260102429", "2 b", 1⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

end DkLaw.C.A20200005329
