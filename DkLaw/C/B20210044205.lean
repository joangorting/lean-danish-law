import DkLaw.Basic
import DkLaw.D.A20190127029
import DkLaw.D.A20250129429
import DkLaw.D.A20260040229

namespace DkLaw.C.B20210044205
open DkLaw

def extRefs_A20190127029_0 : List ExtParaRef := [⟨"§ 1 a", "A20190127029", "2 a", 1⟩]
def expectedExtFaults_A20190127029_0 : List ParaFault := []
theorem ext_verified_A20190127029_0 : checkExtParaRefsTo DkLaw.D.A20190127029.law extRefs_A20190127029_0 = expectedExtFaults_A20190127029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20250129429", "68", 0⟩, ⟨"§ 11, stk. 2", "A20250129429", "70", 0⟩, ⟨"§ 11, stk. 2", "A20250129429", "74 a", 0⟩, ⟨"§ 22, stk. 1", "A20250129429", "78", 0⟩, ⟨"§ 22, stk. 3", "A20250129429", "74 a", 0⟩, ⟨"§ 22, stk. 3", "A20250129429", "68", 0⟩, ⟨"§ 22, stk. 3", "A20250129429", "70", 0⟩, ⟨"§ 36, stk. 1", "A20250129429", "114", 0⟩, ⟨"§ 36, stk. 1", "A20250129429", "114 h", 0⟩, ⟨"§ 36, stk. 1", "A20250129429", "128", 0⟩, ⟨"§ 36, stk. 1", "A20250129429", "136", 2⟩, ⟨"§ 36, stk. 1", "A20250129429", "216", 2⟩, ⟨"§ 36, stk. 1", "A20250129429", "222", 0⟩, ⟨"§ 36, stk. 2", "A20250129429", "222", 0⟩, ⟨"§ 36, stk. 2", "A20250129429", "224", 0⟩, ⟨"§ 36, stk. 2", "A20250129429", "225", 0⟩, ⟨"§ 36, stk. 2", "A20250129429", "235", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 31", "A20260040229", "135", 7⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20210044205
