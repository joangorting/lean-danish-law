import DkLaw.Basic
import DkLaw.D.A20240103129

namespace DkLaw.C.B20210130105
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20240103129", "45 a", 7⟩, ⟨"§ 9, stk. 1", "A20240103129", "45 a", 4⟩, ⟨"§ 11, stk. 1", "A20240103129", "45 a", 0⟩, ⟨"§ 13", "A20240103129", "45 a", 2⟩, ⟨"§ 13", "A20240103129", "45 a", 3⟩, ⟨"§ 19, stk. 3", "A20240103129", "45 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "50", 5⟩, ⟨"Indledning (hjemmel)", "A20240103129", "50", 6⟩, ⟨"Indledning (hjemmel)", "A20240103129", "56 c", 2⟩, ⟨"Indledning (hjemmel)", "A20240103129", "57", 1⟩, ⟨"Indledning (hjemmel)", "A20240103129", "68", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "73", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

end DkLaw.C.B20210130105
