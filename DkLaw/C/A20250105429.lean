import DkLaw.Basic
import DkLaw.D.A20240015229
import DkLaw.D.A20240046029
import DkLaw.D.A20240104029
import DkLaw.D.A20250037029
import DkLaw.D.A20250105929
import DkLaw.D.A20250122129
import DkLaw.D.A20260043229
import DkLaw.D.A20260068029
import DkLaw.D.A20260097629

namespace DkLaw.C.A20250105429
open DkLaw

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240015229", "31", 1⟩, ⟨"§ 3, stk. 1", "A20240015229", "31", 4⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240046029", "86 a", 1⟩, ⟨"§ 3, stk. 1", "A20240046029", "91", 4⟩, ⟨"§ 4, stk. 1", "A20240046029", "46", 6⟩, ⟨"§ 4, stk. 2", "A20240046029", "56", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := [⟨"§ 3, stk. 1", "A20240046029 § 91, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20240104029", "2", 6⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250037029_0 : List ExtParaRef := [⟨"§ 7 a, stk. 1", "A20250037029", "14", 0⟩]
def expectedExtFaults_A20250037029_0 : List ParaFault := []
theorem ext_verified_A20250037029_0 : checkExtParaRefsTo DkLaw.D.A20250037029.law extRefs_A20250037029_0 = expectedExtFaults_A20250037029_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250105929", "1", 0⟩, ⟨"§ 3, stk. 1", "A20250105929", "2", 0⟩, ⟨"§ 3, stk. 1", "A20250105929", "5", 0⟩, ⟨"§ 3, stk. 1", "A20250105929", "24", 0⟩, ⟨"§ 3, stk. 1", "A20250105929", "44", 0⟩, ⟨"§ 3, stk. 1", "A20250105929", "46", 0⟩, ⟨"§ 3, stk. 1", "A20250105929", "4", 0⟩, ⟨"§ 3, stk. 1", "A20250105929", "37", 0⟩, ⟨"§ 3, stk. 1", "A20250105929", "25", 1⟩, ⟨"§ 3, stk. 1", "A20250105929", "6", 0⟩, ⟨"§ 3, stk. 1", "A20250105929", "33", 0⟩, ⟨"§ 3, stk. 1", "A20250105929", "7", 0⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250122129", "32", 4⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 7 a, stk. 2", "A20260043229", "43", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260068029", "12 a", 5⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260097629", "17 s", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.A20250105429
