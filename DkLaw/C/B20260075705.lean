import DkLaw.Basic
import DkLaw.D.A20260036429
import DkLaw.D.A20260038329

namespace DkLaw.C.B20260075705
open DkLaw

def extRefs_A20260036429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260036429", "13 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260036429", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20260036429", "13 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260036429", "16", 7⟩, ⟨"Indledning (hjemmel)", "A20260036429", "18 a", 0⟩]
def expectedExtFaults_A20260036429_0 : List ParaFault := []
theorem ext_verified_A20260036429_0 : checkExtParaRefsTo DkLaw.D.A20260036429.law extRefs_A20260036429_0 = expectedExtFaults_A20260036429_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038329", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260038329", "6", 7⟩, ⟨"Indledning (hjemmel)", "A20260038329", "8", 5⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

end DkLaw.C.B20260075705
