import DkLaw.Basic
import DkLaw.D.A20250069630
import DkLaw.D.A20250129829

namespace DkLaw.C.B20250078905
open DkLaw

def extRefs_A20250069630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250069630", "17", 4⟩, ⟨"Indledning (hjemmel)", "A20250069630", "17", 5⟩, ⟨"Indledning (hjemmel)", "A20250069630", "17", 6⟩, ⟨"Indledning (hjemmel)", "A20250069630", "18", 3⟩, ⟨"Indledning (hjemmel)", "A20250069630", "18", 4⟩, ⟨"Indledning (hjemmel)", "A20250069630", "18", 5⟩, ⟨"Indledning (hjemmel)", "A20250069630", "19", 3⟩, ⟨"Indledning (hjemmel)", "A20250069630", "19", 4⟩, ⟨"Indledning (hjemmel)", "A20250069630", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20250069630", "21", 4⟩]
def expectedExtFaults_A20250069630_0 : List ParaFault := []
theorem ext_verified_A20250069630_0 : checkExtParaRefsTo DkLaw.D.A20250069630.law extRefs_A20250069630_0 = expectedExtFaults_A20250069630_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250129829", "513", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20250078905
