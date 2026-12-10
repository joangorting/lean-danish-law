import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20260079329
import DkLaw.D.A20260097629

namespace DkLaw.C.B20250076105
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 9, stk. 4", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079329", "16", 1⟩, ⟨"§ 1, stk. 1", "A20260079329", "68", 0⟩, ⟨"§ 1, stk. 1", "A20260079329", "69 j", 0⟩, ⟨"§ 1, stk. 1", "A20260079329", "71", 1⟩, ⟨"§ 1, stk. 1", "A20260079329", "74 a", 2⟩, ⟨"§ 1, stk. 1", "A20260079329", "74 a", 3⟩, ⟨"§ 2, stk. 1", "A20260079329", "16", 1⟩, ⟨"§ 2, stk. 4", "A20260079329", "68", 0⟩, ⟨"§ 2, stk. 4", "A20260079329", "69 j", 0⟩, ⟨"§ 2, stk. 4", "A20260079329", "71", 1⟩, ⟨"§ 2, stk. 4", "A20260079329", "74 a", 2⟩, ⟨"§ 2, stk. 4", "A20260079329", "74 a", 3⟩, ⟨"§ 2, stk. 4", "A20260079329", "109", 2⟩, ⟨"§ 2, stk. 4", "A20260079329", "109", 4⟩, ⟨"§ 2, stk. 6", "A20260079329", "93", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "80", 2⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260079329 § 68", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20260079329 § 71", "missing_para"⟩, ⟨"§ 2, stk. 4", "A20260079329 § 68", "missing_para"⟩, ⟨"§ 2, stk. 4", "A20260079329 § 71", "missing_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260097629", "15", 1⟩, ⟨"§ 5, stk. 3", "A20260097629", "15", 1⟩, ⟨"Indledning (hjemmel)", "A20260097629", "2 c", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20250076105
