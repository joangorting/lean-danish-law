import DkLaw.Basic
import DkLaw.D.A20240006229
import DkLaw.D.A20250003229
import DkLaw.D.B20240124605

namespace DkLaw.C.B20250077705
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240006229", "27", 1⟩, ⟨"§ 3, stk. 2", "A20240006229", "28", 1⟩, ⟨"§ 23, stk. 1", "A20240006229", "34 d", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "27", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "30", 3⟩, ⟨"Indledning (hjemmel)", "A20240006229", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34 d", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34 d", 3⟩, ⟨"Indledning (hjemmel)", "A20240006229", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "58", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "61", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "62", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "36", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "40", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "51", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "54", 5⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

def extRefs_B20240124605_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "B20240124605", "4", 0⟩]
def expectedExtFaults_B20240124605_0 : List ParaFault := []
theorem ext_verified_B20240124605_0 : checkExtParaRefsTo DkLaw.D.B20240124605.law extRefs_B20240124605_0 = expectedExtFaults_B20240124605_0 := by decide +kernel

end DkLaw.C.B20250077705
