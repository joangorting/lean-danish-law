import DkLaw.Basic
import DkLaw.D.A20210114829
import DkLaw.D.A20210144529
import DkLaw.D.A20220002929
import DkLaw.D.A20230033929
import DkLaw.D.A20240001229
import DkLaw.D.A20240020929
import DkLaw.D.A20240104029
import DkLaw.D.A20250129429
import DkLaw.D.A20250150029

namespace DkLaw.C.A20250002629
open DkLaw

def extRefs_A20210114829_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20210114829", "3", 0⟩, ⟨"§ 3, stk. 3", "A20210114829", "3", 0⟩, ⟨"§ 9, stk. 5", "A20210114829", "3", 0⟩, ⟨"§ 22, stk. 11", "A20210114829", "3", 0⟩]
def expectedExtFaults_A20210114829_0 : List ParaFault := []
theorem ext_verified_A20210114829_0 : checkExtParaRefsTo DkLaw.D.A20210114829.law extRefs_A20210114829_0 = expectedExtFaults_A20210114829_0 := by decide +kernel

def extRefs_A20210144529_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20210144529", "11", 0⟩]
def expectedExtFaults_A20210144529_0 : List ParaFault := []
theorem ext_verified_A20210144529_0 : checkExtParaRefsTo DkLaw.D.A20210144529.law extRefs_A20210144529_0 = expectedExtFaults_A20210144529_0 := by decide +kernel

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20220002929", "4", 0⟩, ⟨"§ 10, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 10, stk. 2", "A20220002929", "10 a", 0⟩, ⟨"§ 22, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 22, stk. 2", "A20220002929", "10 a", 0⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230033929", "2", 0⟩, ⟨"§ 8, stk. 1", "A20230033929", "2", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 29, stk. 2", "A20240001229", "69", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 12, stk. 5", "A20240020929", "55", 0⟩, ⟨"§ 22, stk. 10", "A20240020929", "36", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 10 a, stk. 3", "A20240104029", "2", 0⟩, ⟨"§ 10 a, stk. 3", "A20240104029", "8", 0⟩, ⟨"§ 10 a, stk. 4", "A20240104029", "9", 1⟩, ⟨"§ 10 a, stk. 4", "A20240104029", "9", 3⟩, ⟨"§ 10 a, stk. 4", "A20240104029", "9", 4⟩, ⟨"§ 29, stk. 2", "A20240104029", "11", 2⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 26, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20250150029", "8 a", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.A20250002629
