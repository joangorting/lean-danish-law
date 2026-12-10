import DkLaw.Basic
import DkLaw.D.A20230042429
import DkLaw.D.A20260067629

namespace DkLaw.C.B20230043505
open DkLaw

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230042429", "7", 6⟩, ⟨"Indledning (hjemmel)", "A20230042429", "7 a", 5⟩, ⟨"Indledning (hjemmel)", "A20230042429", "7 a", 6⟩, ⟨"Indledning (hjemmel)", "A20230042429", "17 f", 0⟩, ⟨"Indledning (hjemmel)", "A20230042429", "17 g", 2⟩, ⟨"Indledning (hjemmel)", "A20230042429", "17 h", 4⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

def extRefs_A20260067629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260067629", "22", 0⟩]
def expectedExtFaults_A20260067629_0 : List ParaFault := []
theorem ext_verified_A20260067629_0 : checkExtParaRefsTo DkLaw.D.A20260067629.law extRefs_A20260067629_0 = expectedExtFaults_A20260067629_0 := by decide +kernel

end DkLaw.C.B20230043505
