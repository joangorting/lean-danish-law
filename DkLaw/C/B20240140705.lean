import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260054429
import DkLaw.D.B20260089105

namespace DkLaw.C.B20240140705
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20250129429", "262 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260054429", "72 a", 6⟩, ⟨"§ 1, stk. 3", "A20260054429", "72 d", 4⟩, ⟨"§ 1, stk. 3", "A20260054429", "72 d", 5⟩, ⟨"§ 7", "A20260054429", "72 a", 6⟩, ⟨"§ 7", "A20260054429", "72 d", 4⟩, ⟨"§ 7", "A20260054429", "72 d", 5⟩, ⟨"§ 23", "A20260054429", "85 d", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "45 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_B20260089105_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "B20260089105", "32", 1⟩, ⟨"§ 1, stk. 2", "B20260089105", "32", 4⟩, ⟨"§ 14, stk. 1", "B20260089105", "32", 2⟩, ⟨"§ 14, stk. 1", "B20260089105", "32", 3⟩, ⟨"§ 14, stk. 1", "B20260089105", "32", 4⟩]
def expectedExtFaults_B20260089105_0 : List ParaFault := []
theorem ext_verified_B20260089105_0 : checkExtParaRefsTo DkLaw.D.B20260089105.law extRefs_B20260089105_0 = expectedExtFaults_B20260089105_0 := by decide +kernel

end DkLaw.C.B20240140705
