import DkLaw.Basic
import DkLaw.D.A20260066729
import DkLaw.D.A20260079429

namespace DkLaw.C.B20150119605
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260066729", "7", 1⟩, ⟨"§ 2, stk. 1", "A20260066729", "48", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079429", "3", 1⟩, ⟨"§ 1, stk. 2", "A20260079429", "3", 1⟩, ⟨"§ 2, stk. 2", "A20260079429", "3", 1⟩, ⟨"§ 7", "A20260079429", "52 b", 1⟩, ⟨"§ 12, stk. 2", "A20260079429", "71", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20260079429", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "52", 1⟩, ⟨"Indledning (hjemmel)", "A20260079429", "52 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "69 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260079429", "69 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260079429", "72", 1⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260079429 § 3, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20150119605
