import DkLaw.Basic
import DkLaw.D.A20230105029
import DkLaw.D.B20250055105

namespace DkLaw.C.B20260102705
open DkLaw

def extRefs_A20230105029_0 : List ExtParaRef := [⟨"§ 61", "A20230105029", "24", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230105029", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20230105029", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20230105029", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20230105029", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "19", 2⟩, ⟨"Indledning (hjemmel)", "A20230105029", "19", 3⟩, ⟨"Indledning (hjemmel)", "A20230105029", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20230105029", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "24", 2⟩, ⟨"Indledning (hjemmel)", "A20230105029", "24", 3⟩, ⟨"Indledning (hjemmel)", "A20230105029", "25", 1⟩]
def expectedExtFaults_A20230105029_0 : List ParaFault := []
theorem ext_verified_A20230105029_0 : checkExtParaRefsTo DkLaw.D.A20230105029.law extRefs_A20230105029_0 = expectedExtFaults_A20230105029_0 := by decide +kernel

def extRefs_B20250055105_0 : List ExtParaRef := [⟨"§ 8", "B20250055105", "4", 0⟩, ⟨"§ 10", "B20250055105", "4", 0⟩]
def expectedExtFaults_B20250055105_0 : List ParaFault := []
theorem ext_verified_B20250055105_0 : checkExtParaRefsTo DkLaw.D.B20250055105.law extRefs_B20250055105_0 = expectedExtFaults_B20250055105_0 := by decide +kernel

end DkLaw.C.B20260102705
