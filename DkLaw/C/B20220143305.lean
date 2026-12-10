import DkLaw.Basic
import DkLaw.D.A20240006229
import DkLaw.D.A20250003229
import DkLaw.D.B20150171405

namespace DkLaw.C.B20220143305
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "40", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "40", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

def extRefs_B20150171405_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "B20150171405", "3", 0⟩, ⟨"§ 6, stk. 3", "B20150171405", "4", 0⟩]
def expectedExtFaults_B20150171405_0 : List ParaFault := []
theorem ext_verified_B20150171405_0 : checkExtParaRefsTo DkLaw.D.B20150171405.law extRefs_B20150171405_0 = expectedExtFaults_B20150171405_0 := by decide +kernel

end DkLaw.C.B20220143305
