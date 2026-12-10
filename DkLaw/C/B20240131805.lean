import DkLaw.Basic
import DkLaw.D.A20240006229
import DkLaw.D.B20150149705

namespace DkLaw.C.B20240131805
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "4 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "61 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66", 3⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66", 4⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66", 5⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 c", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_B20150149705_0 : List ExtParaRef := [⟨"§ 85, stk. 2", "B20150149705", "2", 0⟩]
def expectedExtFaults_B20150149705_0 : List ParaFault := []
theorem ext_verified_B20150149705_0 : checkExtParaRefsTo DkLaw.D.B20150149705.law extRefs_B20150149705_0 = expectedExtFaults_B20150149705_0 := by decide +kernel

end DkLaw.C.B20240131805
