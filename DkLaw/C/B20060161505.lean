import DkLaw.Basic
import DkLaw.D.A20240046029
import DkLaw.D.A20240104029
import DkLaw.D.A20250105429
import DkLaw.D.A20260097629

namespace DkLaw.C.B20060161505
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 5", "A20240046029", "56", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240104029", "2", 4⟩, ⟨"§ 3, stk. 1", "A20240104029", "2", 5⟩, ⟨"§ 3, stk. 1", "A20240104029", "2", 2⟩, ⟨"§ 3, stk. 1", "A20240104029", "2", 3⟩, ⟨"§ 4", "A20240104029", "2", 6⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 4", "A20250105429", "3", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260097629", "17 f", 1⟩, ⟨"§ 3, stk. 1", "A20260097629", "17 f", 3⟩, ⟨"§ 4", "A20260097629", "17 f", 1⟩, ⟨"§ 4", "A20260097629", "17 f", 3⟩, ⟨"§ 9, stk. 1", "A20260097629", "17 f", 1⟩, ⟨"§ 9, stk. 1", "A20260097629", "17 f", 3⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := [⟨"§ 3, stk. 1", "A20260097629 § 17 f", "repealed_para"⟩, ⟨"§ 3, stk. 1", "A20260097629 § 17 f", "repealed_para"⟩, ⟨"§ 4", "A20260097629 § 17 f", "repealed_para"⟩, ⟨"§ 4", "A20260097629 § 17 f", "repealed_para"⟩, ⟨"§ 9, stk. 1", "A20260097629 § 17 f", "repealed_para"⟩, ⟨"§ 9, stk. 1", "A20260097629 § 17 f", "repealed_para"⟩]
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20060161505
