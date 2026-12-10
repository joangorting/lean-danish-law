import DkLaw.Basic
import DkLaw.D.A20200135029
import DkLaw.D.A20250129429

namespace DkLaw.C.B20200115805
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 2", "A20200135029", "51 a", 2⟩, ⟨"§ 19, stk. 2", "A20200135029", "51 c", 2⟩, ⟨"§ 19, stk. 3", "A20200135029", "51 c", 3⟩, ⟨"§ 20, stk. 2", "A20200135029", "93", 3⟩, ⟨"Indledning (hjemmel)", "A20200135029", "51 a", 5⟩, ⟨"Indledning (hjemmel)", "A20200135029", "51 b", 2⟩, ⟨"Indledning (hjemmel)", "A20200135029", "51 b", 3⟩, ⟨"Indledning (hjemmel)", "A20200135029", "51 b", 4⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20250129429", "114", 1⟩, ⟨"§ 11, stk. 3", "A20250129429", "235", 1⟩, ⟨"§ 11, stk. 3", "A20250129429", "266 b", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20200115805
