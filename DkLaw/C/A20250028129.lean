import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20240046029
import DkLaw.D.A20250122829
import DkLaw.D.A20250129829
import DkLaw.D.A20250150029
import DkLaw.D.A20260043229
import DkLaw.D.A20260084929

namespace DkLaw.C.A20250028129
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 16, stk. 1", "A20240046029", "2", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 27, stk. 3", "A20250122829", "35 b", 3⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "A20250129829", "752", 1⟩, ⟨"§ 30, stk. 3", "A20250129829", "834", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250150029", "16 i", 1⟩, ⟨"§ 16, stk. 1", "A20250150029", "16 a", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260043229", "30", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260084929", "4", 0⟩, ⟨"§ 5, stk. 1", "A20260084929", "17", 0⟩, ⟨"§ 5, stk. 1", "A20260084929", "18", 0⟩, ⟨"§ 5, stk. 1", "A20260084929", "19 c", 0⟩, ⟨"§ 5, stk. 1", "A20260084929", "22", 0⟩, ⟨"§ 5, stk. 1", "A20260084929", "20", 2⟩, ⟨"§ 5, stk. 1", "A20260084929", "21", 0⟩, ⟨"§ 5, stk. 1", "A20260084929", "19 b", 0⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

end DkLaw.C.A20250028129
