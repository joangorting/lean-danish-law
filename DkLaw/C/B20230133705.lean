import DkLaw.Basic
import DkLaw.D.A20240006029
import DkLaw.D.A20240006229
import DkLaw.D.A20250003229

namespace DkLaw.C.B20230133705
open DkLaw

def extRefs_A20240006029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006029", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20240006029", "6", 2⟩]
def expectedExtFaults_A20240006029_0 : List ParaFault := []
theorem ext_verified_A20240006029_0 : checkExtParaRefsTo DkLaw.D.A20240006029.law extRefs_A20240006029_0 = expectedExtFaults_A20240006029_0 := by decide +kernel

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "40", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "40", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20230133705
