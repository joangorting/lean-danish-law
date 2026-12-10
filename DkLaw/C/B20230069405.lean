import DkLaw.Basic
import DkLaw.D.A20240006229

namespace DkLaw.C.B20230069405
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20240006229", "26", 0⟩, ⟨"§ 12, stk. 2", "A20240006229", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "56", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "56", 3⟩, ⟨"Indledning (hjemmel)", "A20240006229", "56", 5⟩, ⟨"Indledning (hjemmel)", "A20240006229", "67", 0⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

end DkLaw.C.B20230069405
