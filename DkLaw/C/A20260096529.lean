import DkLaw.Basic
import DkLaw.D.A20190069229
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20260096529
open DkLaw

def extRefs_A20190069229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20190069229", "32", 1⟩]
def expectedExtFaults_A20190069229_0 : List ParaFault := []
theorem ext_verified_A20190069229_0 : checkExtParaRefsTo DkLaw.D.A20190069229.law extRefs_A20190069229_0 = expectedExtFaults_A20190069229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250129429", "119", 1⟩, ⟨"§ 2, stk. 1", "A20250129429", "121", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "133", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "134 a", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "134 b", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "260", 1⟩, ⟨"§ 2, stk. 1", "A20250129429", "264", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "266", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "266 b", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "288", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "291", 0⟩, ⟨"§ 2, stk. 2", "A20250129429", "79 a", 0⟩, ⟨"§ 2, stk. 2", "A20250129429", "81 a", 0⟩, ⟨"§ 2, stk. 2", "A20250129429", "245", 0⟩, ⟨"§ 2, stk. 2", "A20250129429", "246", 0⟩, ⟨"§ 4, stk. 2", "A20250129429", "78", 2⟩, ⟨"§ 6, stk. 5", "A20250129429", "152", 0⟩, ⟨"§ 6, stk. 5", "A20250129429", "152 c", 0⟩, ⟨"§ 6, stk. 5", "A20250129429", "152 f", 0⟩, ⟨"§ 6 a", "A20250129429", "152", 0⟩, ⟨"§ 6 a", "A20250129429", "152 c", 0⟩, ⟨"§ 6 a", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 3, stk. 7", "A20250129829", "1018 h", 0⟩, ⟨"§ 8 b, stk. 7", "A20250129829", "1018 h", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20260096529
