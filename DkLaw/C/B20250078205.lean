import DkLaw.Basic
import DkLaw.D.A20250105429
import DkLaw.D.A20260079329
import DkLaw.D.A20260097629

namespace DkLaw.C.B20250078205
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250105429", "3", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1", "A20260079329", "17", 0⟩, ⟨"§ 1", "A20260079329", "20", 0⟩, ⟨"§ 1", "A20260079329", "27 a", 0⟩, ⟨"§ 1", "A20260079329", "68", 0⟩, ⟨"§ 1", "A20260079329", "69 j", 0⟩, ⟨"§ 1", "A20260079329", "71", 1⟩, ⟨"§ 1", "A20260079329", "71", 2⟩, ⟨"§ 1", "A20260079329", "71", 3⟩, ⟨"§ 1", "A20260079329", "71", 4⟩, ⟨"§ 1", "A20260079329", "74 a", 2⟩, ⟨"§ 1", "A20260079329", "74 a", 3⟩, ⟨"§ 2, stk. 1", "A20260079329", "80 c", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "26", 2⟩, ⟨"§ 2, stk. 1", "A20260079329", "30", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "33", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "36", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "40 a", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "42", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "43", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "68 a", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "69 b", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "69 f", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "69 j", 5⟩, ⟨"§ 2, stk. 1", "A20260079329", "69 j", 9⟩, ⟨"§ 2, stk. 1", "A20260079329", "69 m", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "69 q", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "73 f", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "73 g", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "74 d", 2⟩, ⟨"§ 2, stk. 1", "A20260079329", "74 d", 3⟩, ⟨"§ 2, stk. 1", "A20260079329", "76", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "77 b", 0⟩, ⟨"§ 2, stk. 2", "A20260079329", "93", 0⟩, ⟨"§ 4, stk. 1", "A20260079329", "16", 1⟩, ⟨"§ 6, stk. 3", "A20260079329", "80 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "80 d", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 1", "A20260079329 § 68", "missing_para"⟩, ⟨"§ 1", "A20260079329 § 71", "missing_para"⟩, ⟨"§ 1", "A20260079329 § 71", "missing_para"⟩, ⟨"§ 1", "A20260079329 § 71", "missing_para"⟩, ⟨"§ 1", "A20260079329 § 71", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20260079329 § 68 a", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20260079329 § 69 b", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20260079329 § 69 f", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20260079329 § 73 f", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20260079329 § 73 g", "missing_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1", "A20260097629", "17 s", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20250078205
