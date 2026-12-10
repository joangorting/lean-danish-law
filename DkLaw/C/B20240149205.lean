import DkLaw.Basic
import DkLaw.D.A20240104529
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029

namespace DkLaw.C.B20240149205
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20240104529", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20240104529", "41 a", 0⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1", "A20250129429", "68", 0⟩, ⟨"§ 1", "A20250129429", "69", 0⟩, ⟨"§ 1", "A20250129429", "73", 0⟩, ⟨"§ 2", "A20250129429", "68", 0⟩, ⟨"§ 2", "A20250129429", "69", 0⟩, ⟨"§ 2", "A20250129429", "73", 0⟩, ⟨"§ 3", "A20250129429", "68", 0⟩, ⟨"§ 3", "A20250129429", "69", 0⟩, ⟨"§ 3", "A20250129429", "73", 0⟩, ⟨"§ 5", "A20250129429", "68", 0⟩, ⟨"§ 5", "A20250129429", "69", 0⟩, ⟨"§ 5", "A20250129429", "73", 0⟩, ⟨"§ 6, stk. 1", "A20250129429", "68", 0⟩, ⟨"§ 6, stk. 1", "A20250129429", "69", 0⟩, ⟨"§ 6, stk. 1", "A20250129429", "73", 0⟩, ⟨"§ 8", "A20250129429", "74 a", 0⟩, ⟨"§ 10", "A20250129429", "74 a", 0⟩, ⟨"§ 10", "A20250129429", "8", 0⟩, ⟨"§ 17, stk. 2", "A20250129429", "68", 0⟩, ⟨"§ 17, stk. 2", "A20250129429", "69", 0⟩, ⟨"§ 17, stk. 2", "A20250129429", "73", 0⟩, ⟨"§ 17, stk. 3", "A20250129429", "68", 0⟩, ⟨"§ 17, stk. 3", "A20250129429", "69", 0⟩, ⟨"§ 17, stk. 3", "A20250129429", "73", 0⟩, ⟨"§ 17, stk. 3", "A20250129429", "74 a", 0⟩, ⟨"§ 17, stk. 4", "A20250129429", "68", 0⟩, ⟨"§ 17, stk. 4", "A20250129429", "69", 0⟩, ⟨"§ 17, stk. 4", "A20250129429", "73", 0⟩, ⟨"Indledning (hjemmel)", "A20250129429", "73 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250129429", "74 a", 4⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 14", "A20250129829", "809", 2⟩, ⟨"§ 17, stk. 2", "A20250129829", "741 g", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "765", 6⟩, ⟨"Indledning (hjemmel)", "A20250129829", "811", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 18", "A20260064129", "108", 1⟩, ⟨"§ 19, stk. 2", "A20260064129", "108", 1⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 20", "A20260064229", "43", 1⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 2", "A20260068029", "9", 0⟩, ⟨"§ 3", "A20260068029", "9", 0⟩, ⟨"§ 18", "A20260068029", "9", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20240149205
