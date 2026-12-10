import DkLaw.Basic
import DkLaw.D.A20230101029
import DkLaw.D.A20260102429

namespace DkLaw.C.B20210269305
open DkLaw

def extRefs_A20230101029_0 : List ExtParaRef := [⟨"§ 4, stk. 5", "A20230101029", "3", 7⟩]
def expectedExtFaults_A20230101029_0 : List ParaFault := []
theorem ext_verified_A20230101029_0 : checkExtParaRefsTo DkLaw.D.A20230101029.law extRefs_A20230101029_0 = expectedExtFaults_A20230101029_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260102429", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20260102429", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20260102429", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20260102429", "1", 5⟩, ⟨"Indledning (hjemmel)", "A20260102429", "1", 6⟩, ⟨"Indledning (hjemmel)", "A20260102429", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260102429", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20260102429", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20260102429", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20260102429", "7", 0⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

end DkLaw.C.B20210269305
