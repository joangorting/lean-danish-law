import DkLaw.Basic
import DkLaw.D.A20260038329
import DkLaw.D.A20260095329

namespace DkLaw.C.B20230182305
open DkLaw

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20260038329", "2", 1⟩, ⟨"§ 12, stk. 1", "A20260038329", "2", 4⟩, ⟨"§ 12, stk. 2", "A20260038329", "6", 10⟩, ⟨"§ 12, stk. 3", "A20260038329", "3", 6⟩, ⟨"§ 13, stk. 1", "A20260038329", "8", 2⟩, ⟨"§ 14, stk. 1", "A20260038329", "6", 0⟩, ⟨"§ 14, stk. 7", "A20260038329", "6", 10⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 9⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 10⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 12⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260038329", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20260038329", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20260038329", "3 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260038329", "6", 7⟩, ⟨"Indledning (hjemmel)", "A20260038329", "6", 10⟩, ⟨"Indledning (hjemmel)", "A20260038329", "6", 12⟩, ⟨"Indledning (hjemmel)", "A20260038329", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20260038329", "8", 7⟩, ⟨"Indledning (hjemmel)", "A20260038329", "18", 2⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 16, stk. 1", "A20260095329", "8", 1⟩, ⟨"§ 16, stk. 1", "A20260095329", "8", 2⟩, ⟨"§ 16, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 16, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 16, stk. 1", "A20260095329", "9 m", 0⟩, ⟨"§ 16, stk. 1", "A20260095329", "9 a", 0⟩, ⟨"§ 16, stk. 3", "A20260095329", "9 a", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20230182305
