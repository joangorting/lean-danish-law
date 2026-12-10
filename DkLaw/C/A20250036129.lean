import DkLaw.Basic
import DkLaw.D.A20220002929
import DkLaw.D.A20240001229
import DkLaw.D.A20240020929
import DkLaw.D.A20240104029
import DkLaw.D.A20250129429
import DkLaw.D.A20260040229

namespace DkLaw.C.A20250036129
open DkLaw

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 7, stk. 2", "A20220002929", "7 a", 0⟩, ⟨"§ 8", "A20220002929", "2", 0⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := [⟨"§ 7, stk. 2", "A20220002929 § 7 a", "missing_para"⟩]
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 20, stk. 1", "A20240001229", "69", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 9, stk. 5", "A20240020929", "55", 0⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 7 a, stk. 3", "A20240104029", "2", 0⟩, ⟨"§ 7 a, stk. 3", "A20240104029", "8", 0⟩, ⟨"§ 7 a, stk. 4", "A20240104029", "9", 1⟩, ⟨"§ 7 a, stk. 4", "A20240104029", "9", 3⟩, ⟨"§ 7 a, stk. 4", "A20240104029", "9", 4⟩, ⟨"§ 20, stk. 1", "A20240104029", "11", 2⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 18, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 3, stk. 8", "A20260040229", "15", 2⟩, ⟨"§ 7 a, stk. 6", "A20260040229", "15", 2⟩, ⟨"§ 9, stk. 11", "A20260040229", "15", 2⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.A20250036129
