import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20210180729
import DkLaw.D.A20220002929
import DkLaw.D.A20240001229
import DkLaw.D.A20240104029
import DkLaw.D.A20240116229
import DkLaw.D.A20250037029
import DkLaw.D.A20250122829
import DkLaw.D.A20250129429
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229

namespace DkLaw.C.A20240020929
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 45, stk. 13", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 62, stk. 9", "A20210180729", "81", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 66 x, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 66 y, stk. 3", "A20220002929", "32", 0⟩, ⟨"§ 66 y, stk. 3", "A20220002929", "33", 0⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 46, stk. 11", "A20240001229", "69", 0⟩, ⟨"§ 78 a", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 46, stk. 11", "A20240104029", "11", 2⟩, ⟨"§ 75, stk. 8", "A20240104029", "10 a", 0⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 27, stk. 6", "A20240116229", "96", 0⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20250037029_0 : List ExtParaRef := [⟨"§ 29 a, stk. 2", "A20250037029", "2", 0⟩]
def expectedExtFaults_A20250037029_0 : List ParaFault := []
theorem ext_verified_A20250037029_0 : checkExtParaRefsTo DkLaw.D.A20250037029.law extRefs_A20250037029_0 = expectedExtFaults_A20250037029_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 45, stk. 7", "A20250122829", "31", 0⟩, ⟨"§ 45, stk. 7", "A20250122829", "32", 0⟩, ⟨"§ 45, stk. 8", "A20250122829", "31", 0⟩, ⟨"§ 45, stk. 8", "A20250122829", "32", 0⟩, ⟨"§ 45, stk. 10", "A20250122829", "35 b", 3⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 81, stk. 3", "A20250129429", "289", 0⟩, ⟨"§ 81, stk. 4", "A20250129429", "289", 0⟩, ⟨"§ 81, stk. 5", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20260064129", "83", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20260064229", "90", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.A20240020929
