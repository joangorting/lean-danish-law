import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20200115505
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20200135029", "1", 0⟩, ⟨"§ 1, stk. 1", "A20200135029", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20200135029", "77", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "85", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "85 a", 4⟩, ⟨"Indledning (hjemmel)", "A20200135029", "93", 2⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20200115505
