import DkLaw.Basic
import DkLaw.D.A20240006029
import DkLaw.D.A20240006229
import DkLaw.D.A20250003229

namespace DkLaw.C.B20230061105
open DkLaw

def extRefs_A20240006029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006029", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20240006029", "1 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006029", "1 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006029", "6", 2⟩]
def expectedExtFaults_A20240006029_0 : List ParaFault := []
theorem ext_verified_A20240006029_0 : checkExtParaRefsTo DkLaw.D.A20240006029.law extRefs_A20240006029_0 = expectedExtFaults_A20240006029_0 := by decide +kernel

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "58", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20230061105
