import DkLaw.Basic
import DkLaw.D.A20220002929
import DkLaw.D.A20240001229
import DkLaw.D.A20240104029
import DkLaw.D.A20250129429
import DkLaw.D.A20260040229

namespace DkLaw.C.A20250034429
open DkLaw

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 11", "A20220002929", "4", 0⟩, ⟨"§ 18, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 18, stk. 2", "A20220002929", "19", 0⟩, ⟨"§ 20, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 20, stk. 2", "A20220002929", "19", 1⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 26, stk. 1", "A20240001229", "69", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 26, stk. 1", "A20240104029", "11", 2⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 34, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20260040229", "15", 2⟩, ⟨"§ 12, stk. 6", "A20260040229", "15", 2⟩, ⟨"§ 19, stk. 6", "A20260040229", "15", 2⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.A20250034429
