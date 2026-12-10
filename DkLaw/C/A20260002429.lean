import DkLaw.Basic
import DkLaw.D.A20190013229
import DkLaw.D.A20190042629
import DkLaw.D.A20210128429
import DkLaw.D.A20210183629
import DkLaw.D.A20240046029
import DkLaw.D.A20250117629
import DkLaw.D.A20250150029
import DkLaw.D.A20260084929
import DkLaw.D.A20260098429

namespace DkLaw.C.A20260002429
open DkLaw

def extRefs_A20190013229_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20190013229", "6", 3⟩]
def expectedExtFaults_A20190013229_0 : List ParaFault := []
theorem ext_verified_A20190013229_0 : checkExtParaRefsTo DkLaw.D.A20190013229.law extRefs_A20190013229_0 = expectedExtFaults_A20190013229_0 := by decide +kernel

def extRefs_A20190042629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20190042629", "1", 2⟩]
def expectedExtFaults_A20190042629_0 : List ParaFault := []
theorem ext_verified_A20190042629_0 : checkExtParaRefsTo DkLaw.D.A20190042629.law extRefs_A20190042629_0 = expectedExtFaults_A20190042629_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20210128429", "4", 1⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20210183629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210183629", "16", 2⟩, ⟨"§ 2, stk. 1", "A20210183629", "16 a", 4⟩, ⟨"§ 4, stk. 4", "A20210183629", "16", 1⟩, ⟨"§ 4, stk. 4", "A20210183629", "16 a", 3⟩]
def expectedExtFaults_A20210183629_0 : List ParaFault := []
theorem ext_verified_A20210183629_0 : checkExtParaRefsTo DkLaw.D.A20210183629.law extRefs_A20210183629_0 = expectedExtFaults_A20210183629_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20250117629", "32", 3⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20250150029", "16 b", 0⟩, ⟨"§ 4, stk. 4", "A20250150029", "16 a", 0⟩, ⟨"§ 5, stk. 1", "A20250150029", "33", 1⟩, ⟨"§ 5, stk. 1", "A20250150029", "33", 2⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20260084929", "13 a", 2⟩, ⟨"§ 8, stk. 2", "A20260084929", "13 a", 3⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098429", "1", 6⟩, ⟨"§ 1, stk. 1", "A20260098429", "2", 1⟩, ⟨"§ 5, stk. 1", "A20260098429", "32", 0⟩, ⟨"§ 5, stk. 2", "A20260098429", "2", 1⟩, ⟨"§ 6, stk. 5", "A20260098429", "2", 1⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20260002429
