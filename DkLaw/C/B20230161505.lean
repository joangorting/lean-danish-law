import DkLaw.Basic
import DkLaw.D.A20260054429
import DkLaw.D.B20260089105

namespace DkLaw.C.B20230161505
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260054429", "20 a", 1⟩, ⟨"§ 6, stk. 1", "A20260054429", "20 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "20 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 7⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92 b", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_B20260089105_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "B20260089105", "3", 0⟩, ⟨"§ 8, stk. 3", "B20260089105", "3", 0⟩]
def expectedExtFaults_B20260089105_0 : List ParaFault := []
theorem ext_verified_B20260089105_0 : checkExtParaRefsTo DkLaw.D.B20260089105.law extRefs_B20260089105_0 = expectedExtFaults_B20260089105_0 := by decide +kernel

end DkLaw.C.B20230161505
