import DkLaw.Basic
import DkLaw.D.A20260036429
import DkLaw.D.A20260038329

namespace DkLaw.C.B20150095705
open DkLaw

def extRefs_A20260036429_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20260036429", "10 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260036429", "10 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260036429", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20260036429", "18 a", 0⟩]
def expectedExtFaults_A20260036429_0 : List ParaFault := []
theorem ext_verified_A20260036429_0 : checkExtParaRefsTo DkLaw.D.A20260036429.law extRefs_A20260036429_0 = expectedExtFaults_A20260036429_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260038329", "2", 1⟩, ⟨"§ 5, stk. 2", "A20260038329", "2", 1⟩, ⟨"§ 7, stk. 1", "A20260038329", "8", 4⟩, ⟨"§ 7, stk. 1", "A20260038329", "8", 6⟩, ⟨"§ 19, stk. 1", "A20260038329", "6", 2⟩, ⟨"§ 19, stk. 1", "A20260038329", "2", 4⟩, ⟨"§ 19, stk. 2", "A20260038329", "6", 2⟩, ⟨"§ 19, stk. 2", "A20260038329", "8", 3⟩, ⟨"§ 19, stk. 2", "A20260038329", "8", 5⟩, ⟨"§ 19, stk. 3", "A20260038329", "3", 6⟩, ⟨"§ 19, stk. 5", "A20260038329", "6", 2⟩, ⟨"§ 19, stk. 5", "A20260038329", "8", 3⟩, ⟨"§ 19, stk. 6", "A20260038329", "6", 2⟩, ⟨"§ 20, stk. 1", "A20260038329", "8", 1⟩, ⟨"§ 21, stk. 1", "A20260038329", "6", 0⟩, ⟨"§ 21, stk. 1", "A20260038329", "6", 2⟩, ⟨"§ 21, stk. 1", "A20260038329", "8", 3⟩, ⟨"§ 21, stk. 5", "A20260038329", "6", 9⟩, ⟨"§ 21, stk. 6", "A20260038329", "6", 3⟩, ⟨"§ 21, stk. 6", "A20260038329", "8", 1⟩, ⟨"§ 23, stk. 2", "A20260038329", "8 a", 2⟩, ⟨"§ 23, stk. 4", "A20260038329", "8 a", 0⟩, ⟨"§ 23, stk. 4", "A20260038329", "10 a", 0⟩, ⟨"§ 23, stk. 4", "A20260038329", "10 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 8⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 9⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 10⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260038329", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20260038329", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20260038329", "3 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260038329", "6", 7⟩, ⟨"Indledning (hjemmel)", "A20260038329", "6", 10⟩, ⟨"Indledning (hjemmel)", "A20260038329", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20260038329", "18", 2⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

end DkLaw.C.B20150095705
