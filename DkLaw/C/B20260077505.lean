import DkLaw.Basic
import DkLaw.D.A20250105429
import DkLaw.D.A20250122129
import DkLaw.D.A20260064229
import DkLaw.D.A20260097629

namespace DkLaw.C.B20260077505
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 23", "A20250105429", "3", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 18, stk. 3", "A20250122129", "50", 1⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260064229", "86", 2⟩, ⟨"§ 4, stk. 2", "A20260064229", "86", 2⟩, ⟨"§ 5, stk. 1", "A20260064229", "86", 2⟩, ⟨"§ 5, stk. 2", "A20260064229", "86", 2⟩, ⟨"§ 5, stk. 3", "A20260064229", "86", 2⟩, ⟨"§ 7", "A20260064229", "86", 0⟩, ⟨"§ 8, stk. 2", "A20260064229", "46", 0⟩, ⟨"§ 8, stk. 2", "A20260064229", "47", 0⟩, ⟨"§ 9", "A20260064229", "87", 3⟩, ⟨"§ 11, stk. 1", "A20260064229", "87", 3⟩, ⟨"§ 11, stk. 2", "A20260064229", "87", 3⟩, ⟨"§ 11, stk. 2", "A20260064229", "87", 0⟩, ⟨"Indledning (hjemmel)", "A20260064229", "86", 4⟩, ⟨"Indledning (hjemmel)", "A20260064229", "87", 4⟩, ⟨"Indledning (hjemmel)", "A20260064229", "88", 6⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 19, stk. 2", "A20260097629", "15", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20260077505
