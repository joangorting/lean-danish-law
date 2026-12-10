import DkLaw.Basic
import DkLaw.D.A20000041930

namespace DkLaw.C.B20140034905
open DkLaw

def extRefs_A20000041930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20000041930", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20000041930", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20000041930", "3", 6⟩, ⟨"Indledning (hjemmel)", "A20000041930", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20000041930", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20000041930", "9", 0⟩]
def expectedExtFaults_A20000041930_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20000041930 § 3, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20000041930_0 : checkExtParaRefsTo DkLaw.D.A20000041930.law extRefs_A20000041930_0 = expectedExtFaults_A20000041930_0 := by decide +kernel

end DkLaw.C.B20140034905
