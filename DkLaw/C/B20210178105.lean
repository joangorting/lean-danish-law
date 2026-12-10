import DkLaw.Basic
import DkLaw.D.A20220001029
import DkLaw.D.A20240006229

namespace DkLaw.C.B20210178105
open DkLaw

def extRefs_A20220001029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220001029", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20220001029", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20220001029", "10 c", 1⟩, ⟨"Indledning (hjemmel)", "A20220001029", "10 c", 2⟩, ⟨"Indledning (hjemmel)", "A20220001029", "10 d", 2⟩]
def expectedExtFaults_A20220001029_0 : List ParaFault := []
theorem ext_verified_A20220001029_0 : checkExtParaRefsTo DkLaw.D.A20220001029.law extRefs_A20220001029_0 = expectedExtFaults_A20220001029_0 := by decide +kernel

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20240006229", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "56", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "56", 3⟩, ⟨"Indledning (hjemmel)", "A20240006229", "56 a", 0⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

end DkLaw.C.B20210178105
