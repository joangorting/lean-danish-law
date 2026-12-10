import DkLaw.Basic
import DkLaw.D.A20220002929
import DkLaw.D.A20240001229
import DkLaw.D.A20240020929
import DkLaw.D.A20240104029
import DkLaw.D.A20250129429
import DkLaw.D.A20260040229

namespace DkLaw.C.A20250030829
open DkLaw

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20220002929", "4", 0⟩, ⟨"§ 12, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 12, stk. 2", "A20220002929", "13", 0⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20240001229", "69", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20240020929", "36", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20240104029", "9", 2⟩, ⟨"§ 12, stk. 1", "A20240104029", "9", 3⟩, ⟨"§ 12, stk. 1", "A20240104029", "9", 4⟩, ⟨"§ 13, stk. 2", "A20240104029", "11", 0⟩, ⟨"§ 14", "A20240104029", "9", 2⟩, ⟨"§ 14", "A20240104029", "9", 3⟩, ⟨"§ 19, stk. 1", "A20240104029", "11", 2⟩, ⟨"§ 19, stk. 4", "A20240104029", "6", 0⟩, ⟨"§ 19, stk. 4", "A20240104029", "7", 0⟩, ⟨"§ 19, stk. 4", "A20240104029", "8", 0⟩, ⟨"§ 20", "A20240104029", "10", 0⟩, ⟨"§ 20", "A20240104029", "13", 1⟩, ⟨"§ 22, stk. 1", "A20240104029", "11", 9⟩, ⟨"§ 23", "A20240104029", "18", 0⟩, ⟨"§ 23", "A20240104029", "19", 0⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 22, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260040229", "15", 2⟩, ⟨"§ 10, stk. 3", "A20260040229", "15", 2⟩, ⟨"§ 13, stk. 3", "A20260040229", "15", 2⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.A20250030829
