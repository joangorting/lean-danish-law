import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20240001229
import DkLaw.D.A20250122229
import DkLaw.D.A20250122829
import DkLaw.D.A20250150029
import DkLaw.D.A20260098429

namespace DkLaw.C.A20210050029
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 15, stk. 4", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 22, stk. 1", "A20240001229", "6", 0⟩, ⟨"§ 22, stk. 4", "A20240001229", "6", 0⟩, ⟨"§ 23, stk. 2", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 16, stk. 4", "A20250122229", "8", 0⟩, ⟨"§ 17, stk. 2", "A20250122229", "20", 2⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20250122829", "26", 5⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250150029", "2", 2⟩, ⟨"§ 13, stk. 1", "A20250150029", "2", 1⟩, ⟨"§ 13, stk. 1", "A20250150029", "2", 2⟩, ⟨"§ 13, stk. 1", "A20250150029", "2", 3⟩, ⟨"§ 13, stk. 1", "A20250150029", "2", 4⟩, ⟨"§ 13, stk. 1", "A20250150029", "2", 5⟩, ⟨"§ 13, stk. 1", "A20250150029", "2", 6⟩, ⟨"§ 13, stk. 2", "A20250150029", "2", 1⟩, ⟨"§ 13, stk. 3", "A20250150029", "2", 0⟩, ⟨"§ 21, stk. 2", "A20250150029", "33", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098429", "1", 1⟩, ⟨"§ 1, stk. 1", "A20260098429", "2", 1⟩, ⟨"§ 1, stk. 1", "A20260098429", "2 c", 0⟩, ⟨"§ 3, stk. 1", "A20260098429", "31", 0⟩, ⟨"§ 3, stk. 1", "A20260098429", "31 a", 0⟩, ⟨"§ 3, stk. 1", "A20260098429", "32", 0⟩, ⟨"§ 12, stk. 1", "A20260098429", "11 b", 0⟩, ⟨"§ 12, stk. 1", "A20260098429", "11 c", 0⟩, ⟨"§ 20, stk. 2", "A20260098429", "1", 0⟩, ⟨"§ 20, stk. 2", "A20260098429", "4 a", 2⟩, ⟨"§ 21 a, stk. 1", "A20260098429", "1", 1⟩, ⟨"§ 21 a, stk. 1", "A20260098429", "2", 1⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20210050029
