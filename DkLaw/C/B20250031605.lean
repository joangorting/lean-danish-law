import DkLaw.Basic
import DkLaw.D.A20260062429
import DkLaw.D.B20170049705

namespace DkLaw.C.B20250031605
open DkLaw

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260062429", "43", 0⟩, ⟨"§ 1, stk. 2", "A20260062429", "41", 0⟩, ⟨"§ 1, stk. 2", "A20260062429", "45", 3⟩, ⟨"§ 1, stk. 2", "A20260062429", "65", 0⟩, ⟨"§ 3", "A20260062429", "60", 0⟩, ⟨"§ 6, stk. 1", "A20260062429", "43", 3⟩, ⟨"§ 6, stk. 1", "A20260062429", "45", 2⟩, ⟨"§ 12, stk. 1", "A20260062429", "44", 1⟩, ⟨"§ 12, stk. 2", "A20260062429", "44", 1⟩, ⟨"§ 12, stk. 2", "A20260062429", "21", 3⟩, ⟨"§ 12, stk. 3", "A20260062429", "2", 1⟩, ⟨"§ 12, stk. 3", "A20260062429", "2", 3⟩, ⟨"§ 12, stk. 3", "A20260062429", "61", 0⟩, ⟨"§ 12, stk. 3", "A20260062429", "63", 0⟩, ⟨"§ 13, stk. 1", "A20260062429", "72", 0⟩, ⟨"Indledning (hjemmel)", "A20260062429", "43", 3⟩, ⟨"Indledning (hjemmel)", "A20260062429", "44", 2⟩, ⟨"Indledning (hjemmel)", "A20260062429", "72", 2⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

def extRefs_B20170049705_0 : List ExtParaRef := [⟨"§ 3", "B20170049705", "51", 2⟩]
def expectedExtFaults_B20170049705_0 : List ParaFault := []
theorem ext_verified_B20170049705_0 : checkExtParaRefsTo DkLaw.D.B20170049705.law extRefs_B20170049705_0 = expectedExtFaults_B20170049705_0 := by decide +kernel

end DkLaw.C.B20250031605
