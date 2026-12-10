import DkLaw.Basic
import DkLaw.D.A20220002929
import DkLaw.D.A20240001229
import DkLaw.D.A20240104029
import DkLaw.D.A20260040229

namespace DkLaw.C.A20250035529
open DkLaw

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 8", "A20220002929", "4", 0⟩, ⟨"§ 17, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 17, stk. 2", "A20220002929", "18", 0⟩, ⟨"§ 19, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 19, stk. 2", "A20220002929", "18", 1⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "A20240001229", "69", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "A20240104029", "11", 2⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20260040229", "15", 2⟩, ⟨"§ 11, stk. 4", "A20260040229", "15", 2⟩, ⟨"§ 18, stk. 6", "A20260040229", "15", 2⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.A20250035529
