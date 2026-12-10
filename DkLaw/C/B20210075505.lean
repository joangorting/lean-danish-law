import DkLaw.Basic
import DkLaw.D.A20220002929

namespace DkLaw.C.B20210075505
open DkLaw

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220002929", "64", 0⟩, ⟨"Indledning (hjemmel)", "A20220002929", "65", 1⟩, ⟨"Indledning (hjemmel)", "A20220002929", "65", 2⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

end DkLaw.C.B20210075505
