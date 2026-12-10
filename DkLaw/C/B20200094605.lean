import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20200094605
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20200135029", "2", 1⟩, ⟨"§ 3, stk. 1", "A20200135029", "10", 0⟩, ⟨"§ 3, stk. 1", "A20200135029", "12", 1⟩, ⟨"§ 3, stk. 2", "A20200135029", "12", 2⟩, ⟨"§ 3, stk. 3", "A20200135029", "12", 3⟩, ⟨"§ 4", "A20200135029", "13", 0⟩, ⟨"§ 31, stk. 1", "A20200135029", "15", 2⟩, ⟨"§ 31, stk. 1", "A20200135029", "15", 3⟩, ⟨"§ 31, stk. 1", "A20200135029", "15", 4⟩, ⟨"§ 31, stk. 1", "A20200135029", "15", 5⟩, ⟨"§ 31, stk. 1", "A20200135029", "15", 6⟩, ⟨"Indledning (hjemmel)", "A20200135029", "15", 9⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20200094605
