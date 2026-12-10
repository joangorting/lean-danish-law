import DkLaw.Basic
import DkLaw.D.A20240006229
import DkLaw.D.A20240006429

namespace DkLaw.C.B20210099105
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34 a", 3⟩, ⟨"Indledning (hjemmel)", "A20240006229", "61", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20240006429_0 : List ExtParaRef := [⟨"§ 2", "A20240006429", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20240006429", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20240006429", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20240006429", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20240006429", "38", 4⟩]
def expectedExtFaults_A20240006429_0 : List ParaFault := []
theorem ext_verified_A20240006429_0 : checkExtParaRefsTo DkLaw.D.A20240006429.law extRefs_A20240006429_0 = expectedExtFaults_A20240006429_0 := by decide +kernel

end DkLaw.C.B20210099105
